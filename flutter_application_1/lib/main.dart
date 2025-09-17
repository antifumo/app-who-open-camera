import 'package:flutter/material.dart';
import 'pages/criar_conta_page.dart';
import 'pages/entrar_page.dart';
import 'pages/inicial_page.dart';
import 'pages/comparacao_page.dart';
import 'pages/resultado_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App Auth',
      theme: ThemeData(
        fontFamily: null, // usa fonte nativa (Roboto no Android, San Francisco no iOS)
        primarySwatch: Colors.deepPurple,
      ),
      initialRoute: '/criar',
      routes: {
        '/criar': (_) => const CriarContaPage(),
        '/entrar': (_) => const EntrarPage(),
        '/inicial': (_) => const InicialPage(),
        '/comparacao': (_) => const ComparacaoPage(), // 🚀 chama a page que fiz abaixo
        '/resultado': (_) => const ResultadoPage(),
      },
    );
  }
}
