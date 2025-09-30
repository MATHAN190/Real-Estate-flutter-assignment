import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:real_estate_app/models/data_models.dart';

final FirebaseAuth _auth = FirebaseAuth.instance;

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // 1. Get ALL Properties
  Stream<List<Property>> getProperties() {
    return _db
        .collection('properties')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Property.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  //  Get All Professionals 
  Stream<List<Professional>> getProfessionals() {
    return _db
        .collection('professionals')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Professional.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  // Get All Services 
  Stream<List<Service>> getServices() {
    return _db
        .collection('services')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Service.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  Stream<List<Property>> getPropertiesWithWishlistStatus() {
    final user = _auth.currentUser;
    if (user == null) {
      return getProperties();
    }

    return _db.collection('properties').snapshots().asyncMap((
      propertiesSnapshot,
    ) async {
      final wishlistDoc = await _db.collection('wishlists').doc(user.uid).get();
      final List<String> wishlistedIds =
          (wishlistDoc.data()?['propertyIds'] as List?)?.cast<String>() ?? [];

      return propertiesSnapshot.docs.map((doc) {
        final property = Property.fromMap(doc.data(), doc.id);

        return Property(
          id: property.id,
          name: property.name,
          location: property.location,
          price: property.price,
          rating: property.rating,
          imageUrl: property.imageUrl,

          isWishlisted: wishlistedIds.contains(property.id),
        );
      }).toList();
    });
  }

  Future<void> toggleWishlistStatus(
    Property property,
    bool currentStatus,
  ) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final wishlistRef = _db.collection('wishlists').doc(user.uid);
    final propertyId = property.id;

    if (currentStatus) {
      await wishlistRef.update({
        'propertyIds': FieldValue.arrayRemove([propertyId]),
      });
    } else {
      await wishlistRef.set({
        'propertyIds': FieldValue.arrayUnion([propertyId]),
      }, SetOptions(merge: true));
    }
  }

  Stream<List<Property>> getWishlistedProperties() {
    final user = _auth.currentUser;
    if (user == null) {
      return Stream.value([]);
    }

    return _db.collection('wishlists').doc(user.uid).snapshots().asyncMap((
      docSnapshot,
    ) async {
      if (!docSnapshot.exists || docSnapshot.data() == null) {
        return [];
      }

      final data = docSnapshot.data()!;
      final propertyIds = (data['propertyIds'] as List?)?.cast<String>() ?? [];

      if (propertyIds.isEmpty) {
        return [];
      }

      final propertiesSnapshot = await _db
          .collection('properties')
          .where(FieldPath.documentId, whereIn: propertyIds)
          .get();

      return propertiesSnapshot.docs.map((doc) {
        final property = Property.fromMap(doc.data(), doc.id);

        return Property(
          id: property.id,
          name: property.name,
          location: property.location,
          price: property.price,
          rating: property.rating,
          imageUrl: property.imageUrl,
          isWishlisted: true,
        );
      }).toList();
    });
  }

  Future<void> addReserve({
    required Property property,
    required int adults,
    required int children,
    required double totalAmount,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _db.collection('reservations').add({
      'userId': user.uid,
      'propertyId': property.id,
      'propertyName': property.name,
      'location': property.location,
      'adults': adults,
      'children': children,
      'totalAmount': totalAmount,
      'timestamp': FieldValue.serverTimestamp(),
      'imageUrl': property.imageUrl,
    });
  }

  //Function to stream
  Stream<List<Map<String, dynamic>>> getMyTrips() {
    final user = _auth.currentUser;
    if (user == null) {
      return Stream.value([]);
    }

    //filter current user
    return _db
        .collection('reservations')
        .where('userId', isEqualTo: user.uid)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) {
            final data = doc.data();
            data['id'] = doc.id;
            return data;
          }).toList(),
        );
  }

  Future<List<Map<String, dynamic>>> fetchallSearchData() async {
    final properties = await _db.collection('properties').get();
    final professionals = await _db.collection('professionals').get();
    final services = await _db.collection('services').get();

    List<Map<String, dynamic>> allData = [];

    //map
    for (var doc in properties.docs) {
      final data = doc.data();
      data['type'] = 'property';
      data['id'] = doc.id;
      allData.add(data);
    }
     // Map Professionals
    for (var doc in professionals.docs) {
      final data = doc.data();
      data['type'] = 'professional';
      data['id'] = doc.id;
      allData.add(data);
    }
    
    // Map Services
    for (var doc in services.docs) {
      final data = doc.data();
      data['type'] = 'service';
      data['id'] = doc.id;
      allData.add(data);
    }

    return allData;
  }
}
