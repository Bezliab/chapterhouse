import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:bookstore/extension/color_extension.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';

// Import your pages
import 'package:bookstore/view/login/sign_in.dart';
import 'package:bookstore/view/login/sign_up.dart';
import 'package:bookstore/view/home/home_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chapter House',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primaryColor: TColor.primary, fontFamily: 'SF Pro Text'),
      initialRoute: '/', // starting route
      routes: {
        '/': (context) => const AuthGate(),
        '/login': (context) => const SignInPage(),
        '/signup': (context) => const SignUpView(),
        '/home': (context) => const HomeView(),
      },
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasData) {
          return const HomeView(); // Logged in → go home
        }
        return const SignInPage(); // Not logged in → go sign in
      },
    );
  }
}

//
//
// You can only login as an admin right now.

// Email: admin@chapterhouse.com
// Password: admin123
