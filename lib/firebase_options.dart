
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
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
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyATuMqaZXO0dXyUzUUz5lTKRFtA4U3x6A8',
    appId: '1:622954644971:web:e9c14b047dd32d62b0c5ae',
    messagingSenderId: '622954644971',
    projectId: 'flutterintern-59327',
    authDomain: 'flutterintern-59327.firebaseapp.com',
    storageBucket: 'flutterintern-59327.firebasestorage.app',
    measurementId: 'G-1E80DCY8N9',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCVPQi4ueuWxkG8EmJvGzp7VTRB5PiUc20',
    appId: '1:622954644971:android:1cd74b313f520998b0c5ae',
    messagingSenderId: '622954644971',
    projectId: 'flutterintern-59327',
    storageBucket: 'flutterintern-59327.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBwJPk3xtHL_1Wbqb9TzAjsDnBTn7GO9W4',
    appId: '1:622954644971:ios:49dbdc3651f7ef6eb0c5ae',
    messagingSenderId: '622954644971',
    projectId: 'flutterintern-59327',
    storageBucket: 'flutterintern-59327.firebasestorage.app',
    iosBundleId: 'com.example.flutterintern',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBwJPk3xtHL_1Wbqb9TzAjsDnBTn7GO9W4',
    appId: '1:622954644971:ios:49dbdc3651f7ef6eb0c5ae',
    messagingSenderId: '622954644971',
    projectId: 'flutterintern-59327',
    storageBucket: 'flutterintern-59327.firebasestorage.app',
    iosBundleId: 'com.example.flutterintern',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyATuMqaZXO0dXyUzUUz5lTKRFtA4U3x6A8',
    appId: '1:622954644971:web:fe6ca2920533dd4bb0c5ae',
    messagingSenderId: '622954644971',
    projectId: 'flutterintern-59327',
    authDomain: 'flutterintern-59327.firebaseapp.com',
    storageBucket: 'flutterintern-59327.firebasestorage.app',
    measurementId: 'G-HHH6Q9TSEL',
  );
}
