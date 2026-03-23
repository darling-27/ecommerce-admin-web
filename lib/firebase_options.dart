// Default Firebase configuration for web
// In a real app, you would get this from Firebase Console
import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return const FirebaseOptions(
      apiKey: "YOUR_API_KEY",
      appId: "YOUR_APP_ID",
      messagingSenderId: "YOUR_MESSAGING_SENDER_ID",
      projectId: "your-project-id",
      authDomain: "your-project-id.firebaseapp.com",
      storageBucket: "your-project-id.appspot.com",
      measurementId: "YOUR_MEASUREMENT_ID",
    );
  }
}