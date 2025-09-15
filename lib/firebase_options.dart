import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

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
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web - '
        'you can reconfigure this by running the FlutterFire CLI again.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.fuchsia:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for fuchsia - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDXw8B8_O7KAI-QZ_xVtbH3nC4IsJtciL0',
    appId: '1:584043467602:android:ba6fffc7e1eb295533e08b',
    messagingSenderId: '584043467602',
    projectId: 'estate-beat-vr',
    databaseURL: 'https://estate-beat-vr-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'estate-beat-vr.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDejJ0K0ZZ4gYYsYWnpdAwzPeSL3ICBIW0',
    appId: '1:584043467602:ios:6087ed12b56b0b0733e08b',
    messagingSenderId: '584043467602',
    projectId: 'estate-beat-vr',
    databaseURL: 'https://estate-beat-vr-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'estate-beat-vr.firebasestorage.app',
    androidClientId: '584043467602-lua3bbrsclt53rsgog4908r1j90abfn0.apps.googleusercontent.com',
    iosClientId: '584043467602-fmgtrb47higiu3g5jifs2c0gti39p13f.apps.googleusercontent.com',
    iosBundleId: 'com.estatebeat.vr',
  );

}