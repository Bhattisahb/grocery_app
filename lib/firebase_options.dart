// Generated from android/app/google-services.json, ios GoogleService-Info.plist,
// and web config for project grocery-app-d518c. Re-run `flutterfire configure`
// after changing Firebase apps or keys.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDqyjpgbJ4XBuzYM7Q7RPToReZEChM2UmM',
    appId: '1:329442364241:web:bc1a610eb6f8c73098e170',
    messagingSenderId: '329442364241',
    projectId: 'grocery-app-d518c',
    authDomain: 'grocery-app-d518c.firebaseapp.com',
    databaseURL:
        'https://grocery-app-d518c-default-rtdb.europe-west1.firebasedatabase.app',
    storageBucket: 'grocery-app-d518c.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyD37CAZ8IDWcDPv4B77jMQii1NeZ1jLs5I',
    appId: '1:329442364241:android:b319bc8a43acd99998e170',
    messagingSenderId: '329442364241',
    projectId: 'grocery-app-d518c',
    storageBucket: 'grocery-app-d518c.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAPuP--y1KNuO5RcM1-c7UxknIpGnzo2ZY',
    appId: '1:329442364241:ios:b6b936bf4b0d98b698e170',
    messagingSenderId: '329442364241',
    projectId: 'grocery-app-d518c',
    storageBucket: 'grocery-app-d518c.firebasestorage.app',
    iosBundleId: 'com.example.groceryApp',
    databaseURL:
        'https://grocery-app-d518c-default-rtdb.europe-west1.firebasedatabase.app',
  );
}
