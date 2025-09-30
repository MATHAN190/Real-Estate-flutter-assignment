import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:real_estate_app/Auth/auth_service.dart';
import 'package:real_estate_app/pages/MainPages/HomePage.dart';
import 'package:real_estate_app/pages/SplashScreen.dart';
import './pages/LoginPages/LoginScreen.dart';
import 'firebase_options.dart';
import 'package:provider/provider.dart';
// import './data/Data.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //  await addDummyData();

  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => AuthService())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vonto Real Estate',
      theme: ThemeData(primarySwatch: Colors.blue),
      builder: (context, child) {
        final mediaQueryData = MediaQuery.of(context);
        final scaleFactor = mediaQueryData.textScaleFactor.clamp(1.0, 1.0);

        return MediaQuery(
          data: mediaQueryData.copyWith(textScaleFactor: scaleFactor),
          child: child!,
        );
      },

      home: const Splashscreen(),
    );
  }
}

class AuthCheck extends StatelessWidget {
  const AuthCheck({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    return StreamBuilder<User?>(
      stream: authService.user,
      builder: (_, AsyncSnapshot<User?> snapshot) {
        if (snapshot.connectionState == ConnectionState.active) {
          final User? user = snapshot.data;
          if (user == null) {
            //not login
            return const LoginScreen();
          } else {
            //user login la iruntha go to home page
            return const Homepage();
          }
        } else {
          //if not active account other wise loading
          return Scaffold(
            body: Center(
              //  CircularProgressIndicator(),
              child: Image.asset('assets/gif/loader.gif'),
            ),
          );
        }
      },
    );
  }
}
