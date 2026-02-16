import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDC37WDUh2l_MQ3SjTwbx0WLNmhNmhbvgA",
            authDomain: "ajithtest-cc5b2.firebaseapp.com",
            projectId: "ajithtest-cc5b2",
            storageBucket: "ajithtest-cc5b2.firebasestorage.app",
            messagingSenderId: "670163958512",
            appId: "1:670163958512:android:5d8e11c755f17d9778e035"));
  } else {
    await Firebase.initializeApp();
  }
}
