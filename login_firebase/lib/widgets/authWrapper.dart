import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:login_firebase/screens/loginScreen.dart';
import 'package:login_firebase/screens/dashboard_screen.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        // Jika terdapat data user (sudah login), tampilkan halaman info
        if (snapshot.hasData) {
          // [Materi 9] Dashboard baru yang terhubung ke backend API
          return DashboardScreen(
            key: ValueKey(snapshot.data!.uid), // ganti akun → layar baru
            user: snapshot.data!,
          );
        }
        return const LoginScreen();
      },
    );
  }
}