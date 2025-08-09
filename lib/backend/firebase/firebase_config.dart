import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyANf8MTD5b9Zj-xck8RdBoYiv09UeElKDg",
            authDomain: "binbin-tqlzze.firebaseapp.com",
            projectId: "binbin-tqlzze",
            storageBucket: "binbin-tqlzze.firebasestorage.app",
            messagingSenderId: "306388693544",
            appId: "1:306388693544:web:1b5abddb55df7c6c977b1d"));
  } else {
    await Firebase.initializeApp();
  }
}
