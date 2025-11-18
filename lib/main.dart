import 'package:flutter/material.dart';
import 'package:teste_do_pages/pages/recovery_page.dart';
import 'pages/login_page.dart';
import 'pages/pesagem_page.dart';
import 'pages/register_page.dart';

void main() => runApp(const WWApp());

class WWApp extends StatelessWidget {
  const WWApp({super.key});

  static const navy = Color(0xFF1E2E45);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Teste de Pages',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: navy, primary: navy),
        scaffoldBackgroundColor: Colors.white,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF5F7FA),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: navy, width: 1.4),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 16,
          ),
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(fontWeight: FontWeight.w800, color: navy),
          bodyMedium: TextStyle(color: Color(0xFF334155)),
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginPage(),
        '/register': (_) => const RegisterPage(),
        '/pesagem': (_) => const PesagemPage(),
        '/recovery' : (_) => const RecoveryPage()
      },
    );
  }
}
