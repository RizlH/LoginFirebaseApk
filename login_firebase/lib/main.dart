import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:login_firebase/firebase_options.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:login_firebase/notification_service.dart';
import 'package:login_firebase/screens/dashboard_screen.dart';
import 'package:login_firebase/widgets/authWrapper.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
   // Daftarkan handler untuk pesan saat aplikasi background / mati   // BARU
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  // Inisialisasi notifikasi (izin, token, listener)                  // BARU
  await NotificationService.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Firebase Simple Auth',
      navigatorKey: navigatorKey, // agar bisa navigasi dari notifikasi
      theme: ThemeData(primarySwatch: Colors.purple),
      debugShowCheckedModeBanner: false,
      home: const AuthWrapper(),
    );
  }
}