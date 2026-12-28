import 'package:firebase_core/firebase_core.dart';

// datos del proyecto de firebase
// no es una contraseña, los datos los protegen las reglas
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform => web;

  static const web = FirebaseOptions(
    apiKey: 'AIzaSyCAkt1fAylt14SQYXyoKzoNNHE_fn8T0zo',
    appId: '1:1074398912110:web:ee891927664cdbef3d107f',
    messagingSenderId: '1074398912110',
    projectId: 'veu-dam',
    authDomain: 'veu-dam.firebaseapp.com',
    storageBucket: 'veu-dam.firebasestorage.app',
  );
}
