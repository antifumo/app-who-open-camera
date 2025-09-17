import 'package:flutter/material.dart';

class EntrarPage extends StatelessWidget {
  const EntrarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        child: Stack(
          children: [
            // Fundo superior com gradiente
            Container(
              width: double.infinity,
              height: 280,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF7B5FFF), Color(0xFF8D8FFD)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Logo Improve
                    Row(
                      children: [
                        Container(
                          height: 24,
                          width: 24,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          "Improve",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Text(
                      "Entre na\nsua conta",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // Robô centralizado
            Positioned(
              top: 125,
              left: 0,
              right: 0,
              child: Center(
                child: Image.asset(
                  "assets/robot.png",
                  height: 540,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // Formulário com margin top maior
Padding(
  padding: const EdgeInsets.fromLTRB(20, 480, 20, 0), // alterei o top de 320 para 360
  child: Column(
    children: [
      // Campo RM
      TextField(
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          hintText: "RM",
          filled: true,
          fillColor: Colors.white,
          suffixIcon: const Icon(Icons.person_outline),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
      const SizedBox(height: 16),

      // Campo Senha
      TextField(
        obscureText: true,
        decoration: InputDecoration(
          hintText: "Senha",
          filled: true,
          fillColor: Colors.white,
          suffixIcon: const Icon(Icons.visibility_off_outlined),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
      const SizedBox(height: 12),

// Link "Esqueceu a senha?" com margem à direita
Padding(
  padding: const EdgeInsets.only(left: 12), // aumenta esse valor para mover mais à direita
  child: Align(
    alignment: Alignment.centerLeft,
    child: TextButton(
      onPressed: () {},
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: const Size(0, 0),
      ),
      child: const Text(
        "Esqueceu a senha?",
        style: TextStyle(
          color: Color(0xFF8D8FFD),
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
  ),
),
const SizedBox(height: 20),


      // Botão Entrar
      SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF8D8FFD),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 6,
            shadowColor: Colors.black26,
          ),
          onPressed: () {
            Navigator.pushReplacementNamed(context, "/inicial");
          },
          child: const Text(
            "Entrar",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ),
      const SizedBox(height: 30),
    ],
  ),
),


            // Barrinha inferior
            Positioned(
              bottom: 10,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  height: 4,
                  width: 100,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4B3EFF).withOpacity(0.6),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
