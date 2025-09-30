

class Property {
  final String id;
  final String name;
  final String location;
  final double price;
  final double rating;
  final String imageUrl;
  final bool isWishlisted;

  Property({
    required this.id,
    required this.name,
    required this.location,
    required this.price,
    required this.rating,
    required this.imageUrl,
    this.isWishlisted = false,
  });

  
  factory Property.fromMap(Map<String, dynamic> map, String id) { 
    return Property(
      id: id, 
      name: map['name'] ?? '',
      location: map['location'] ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0, 
      rating: (map['rating'] as num?)?.toDouble() ?? 0.0,
      imageUrl: map['imageUrl'] ?? '',
      isWishlisted: map['isWishlisted'] ?? false, 
    );
  }
}

class Professional {
  final String name;
  final String role;
  final double rating;
  final String imageUrl;
  final String id; 

  Professional({
    required this.name,
    required this.role,
    required this.rating,
    required this.imageUrl,
    required this.id,
  });

  
  factory Professional.fromMap(Map<String, dynamic> map, String id) { 
    return Professional(
      name: map['name'] ?? '',
      role: map['role'] ?? '',
      rating: (map['rating'] as num?)?.toDouble() ?? 0.0,
      imageUrl: map['imageUrl'] ?? '',
      id: id, 
    );
  }
}

class Service {
  final String name;
  final String provider;
  final double price;
  final String imageUrl;
  final String id; 

  Service({
    required this.name,
    required this.provider,
    required this.price,
    required this.imageUrl,
    required this.id,
  });

  
  factory Service.fromMap(Map<String, dynamic> map, String id) {
    return Service(
      name: map['name'] ?? '',
      provider: map['provider'] ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: map['imageUrl'] ?? '',
      id: id, 
    );
  }
}