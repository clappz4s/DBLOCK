import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBulLw6IROUpZoz9cmvbwvO9xOcbERXAPs",
            authDomain: "jachegou-a9846.firebaseapp.com",
            projectId: "jachegou-a9846",
            storageBucket: "jachegou-a9846.firebasestorage.app",
            messagingSenderId: "290153297533",
            appId: "1:290153297533:web:172c83c1a2dea1406de314",
            measurementId: "G-SB2318G5M8"));
  } else {
    await Firebase.initializeApp();
  }
}
