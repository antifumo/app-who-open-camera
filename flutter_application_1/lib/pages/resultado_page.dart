import 'package:flutter/material.dart';
import 'inicial_page.dart'; // Página inicial

class ResultadoPage extends StatelessWidget {
  const ResultadoPage({super.key});

  // Método auxiliar para criar boxes da divisão de acertos
  Widget _buildBox(String title, String value) {
    return Container(
      width: 180, // Largura maior
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(2, 2),
          )
        ],
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700, // negrito
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w700, // negrito
              color: Color(0xFF4A56E2),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD9EFF7), // cor de fundo ajustada
      // Footer fixo usando Column com MainAxisAlignment.spaceBetween
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Conteúdo principal rolável
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Topo roxo com data e tempo
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                    decoration: const BoxDecoration(
                      color: Color(0xFF9B8CE8),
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
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "< 1MIN",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 36,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Gráfico superior
                  const Icon(
                    Icons.bar_chart_outlined,
                    color: Color(0xFF6C63FF),
                    size: 70,
                  ),

                  const SizedBox(height: 20),

                  // Card Acertos com gradiente e barra linear
                  Container(
                    width: double.infinity,
                    height: 200,
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF4A56E2), Color(0xFF6E7CFF)],
                      ),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Acertos",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "53/80 - B",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 56,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: 0.66,
                          color: Colors.white,
                          backgroundColor: Colors.white24,
                          minHeight: 6,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Divisão de acertos
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: const Text(
                        "Divisão de acertos",
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Boxes de acertos
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildBox("Técnico", "30"),
                      _buildBox("Base comum", "23"),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

           // Barra inferior
          GestureDetector(
            onTap: () {
              // Navega para a página inicial
              Navigator.push(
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
