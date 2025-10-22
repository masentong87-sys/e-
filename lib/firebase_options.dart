// ignore_for_file: constant_identifier_names, avoid_classes_with_only_static_members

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
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        return linux;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions belum di-set untuk platform ini',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "WEB_API_KEY",
    appId: "WEB_APP_ID",
    messagingSenderId: "WEB_MESSAGING_SENDER_ID",
    projectId: "WEB_PROJECT_ID",
    authDomain: "WEB_PROJECT.firebaseapp.com",
    storageBucket: "WEB_PROJECT.appspot.com",
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: "ANDROID_API_KEY",
    appId: "ANDROID_APP_ID",
    messagingSenderId: "ANDROID_MESSAGING_SENDER_ID",
    projectId: "ANDROID_PROJECT_ID",
    storageBucket: "ANDROID_PROJECT.appspot.com",
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: "IOS_API_KEY",
    appId: "IOS_APP_ID",
    messagingSenderId: "IOS_MESSAGING_SENDER_ID",
    projectId: "IOS_PROJECT_ID",
    storageBucket: "IOS_PROJECT.appspot.com",
    iosBundleId: "com.example.ios",
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: "MACOS_API_KEY",
    appId: "MACOS_APP_ID",
    messagingSenderId: "MACOS_MESSAGING_SENDER_ID",
    projectId: "MACOS_PROJECT_ID",
    storageBucket: "MACOS_PROJECT.appspot.com",
    iosBundleId: "com.example.macos",
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: "WINDOWS_API_KEY",
    appId: "WINDOWS_APP_ID",
    messagingSenderId: "WINDOWS_MESSAGING_SENDER_ID",
    projectId: "WINDOWS_PROJECT_ID",
    storageBucket: "WINDOWS_PROJECT.appspot.com",
  );

  static const FirebaseOptions linux = FirebaseOptions(
    apiKey: "LINUX_API_KEY",
    appId: "LINUX_APP_ID",
    messagingSenderId: "LINUX_MESSAGING_SENDER_ID",
    projectId: "LINUX_PROJECT_ID",
    storageBucket: "LINUX_PROJECT.appspot.com",
  );
}
