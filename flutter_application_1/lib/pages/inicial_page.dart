import 'package:flutter/material.dart';
import 'comparacao_page.dart'; // Página de comparação

class InicialPage extends StatelessWidget {
  const InicialPage({super.key});

  static Widget _buildTurmaButton(
      BuildContext context, String label, Color color) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ComparacaoPage()),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        minimumSize: const Size(115, 110), // largura e altura dos botões
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD9EFF7), // cor de fundo ajustada

      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            decoration: const BoxDecoration(
              color: Color(0xFFE6F0F7),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "SEGUNDA, 16 DE MAIO",
                  style: TextStyle(color: Colors.black54, fontSize: 12),
                ),
                SizedBox(height: 8),
                Text(
                  "Olá, Thiago",
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 42,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          const SizedBox(height: 90),


              // Título das turmas
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: Align(
                  alignment: Alignment.centerLeft, // garante alinhamento à esquerda
                  child: Text(
                    "Escolha a turma",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

          const SizedBox(height: 20),

          // Container com todas as turmas visíveis sem scroll
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                    const SizedBox(height: 30), // menor espaçamento
                 Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
    _buildTurmaButton(context, "1MIN", const Color(0xFF8D8FFD)), // primeira row
    _buildTurmaButton(context, "2MIN", const Color(0xFF8D8FFD)),
    _buildTurmaButton(context, "3MIN", const Color(0xFF8D8FFD)),
  ],
),
const SizedBox(height: 20),
Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
    _buildTurmaButton(context, "1MAD", const Color(0xFF81B5E6)), // segunda row
    _buildTurmaButton(context, "2MAD", const Color(0xFF81B5E6)),
    _buildTurmaButton(context, "3MAD", const Color(0xFF81B5E6)),
  ],
),
const SizedBox(height: 20),
Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
    _buildTurmaButton(context, "1MAM", const Color(0xFF84D8BD)), // terceira row
    _buildTurmaButton(context, "2MAM", const Color(0xFF84D8BD)),
    _buildTurmaButton(context, "3MAM", const Color(0xFF84D8BD)),
  ],
),


                ],
              ),
            ),
          ),

          // Footer fixo
          GestureDetector(
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const InicialPage(),
                ),
              );
            },
            child: Container(
              width: double.infinity,
              height: 80,
              color: Colors.grey.shade100,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.home_rounded, color: Colors.deepPurple, size: 28),
                  SizedBox(height: 4),
                  Text(
                    'Inicial',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.deepPurple,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
