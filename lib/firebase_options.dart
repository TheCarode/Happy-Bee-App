import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'Esta versión no soporta web. Configura Firebase para Android.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions no está configurado para esta plataforma.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAi27GFQ6DUOg1IBmzWw_JuZnQbsNNoEpI',
    appId: '1:308745418410:android:645d515158412c6abd02d3',
    messagingSenderId: '308745418410',
    projectId: 'happybee-6bf4f',
    storageBucket: 'happybee-6bf4f.firebasestorage.app',
  );
}
