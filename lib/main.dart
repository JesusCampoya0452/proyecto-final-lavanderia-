import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'pantallas/login.dart';
import 'pantallas/inicio.dart';
import 'pantallas/crud_clientes.dart';
import 'pantallas/crud_servicios.dart';

import 'package:flutter/foundation.dart'; // For kIsWeb

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyA389YNjAJ1pqFtzwNWiPKXTHn19BP83L8",
        appId: "1:531701240500:web:e60bdddaf839d53a57bde1",
        messagingSenderId: "531701240500",
        projectId: "dbcrudlavanderia",
        storageBucket: "dbcrudlavanderia.firebasestorage.app",
      ),
    );
  } else {
    await Firebase.initializeApp(); // Usa google-services.json en Android
  }
  runApp(const LavanderiaApp());
}

class LavanderiaApp extends StatelessWidget {
  const LavanderiaApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lavandería App',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/inicio': (context) => const InicioScreen(),
        '/clientes': (context) => const ClientesScreen(),
        '/servicios': (context) => const ServiciosScreen(),
      },
    );
  }
}