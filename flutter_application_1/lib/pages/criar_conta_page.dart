import 'package:flutter/material.dart';

class CriarContaPage extends StatelessWidget {
  final double imageHeight; // altura da imagem
  final double imageWidth;  // largura da imagem

  const CriarContaPage({
    super.key,
    this.imageHeight = 300,
    this.imageWidth = 300,
  });

  OutlineInputBorder _inputBorder() => OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE9EAF6), width: 1.2),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 255, 255),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header com gradiente e imagem livre
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF7B5FFF), Color.fromARGB(255, 255, 255, 255)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Image.asset(
                'assets/robot.png',
                height: imageHeight,
                width: imageWidth,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 18),

            const Text(
              'Criar conta',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 8),

            GestureDetector(
              onTap: () {
                Navigator.pushReplacementNamed(context, '/entrar');
              },
              child: const Text(
                'Já tem uma conta? Entrar',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF8D8FFD),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 28),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  TextField(
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'RM',
                      labelStyle: TextStyle(color: Colors.grey[600]),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 16),
                      suffixIcon: Icon(Icons.visibility_off_outlined,
                          color: Colors.grey[500]),
                      enabledBorder: _inputBorder(),
                      focusedBorder: _inputBorder().copyWith(
                        borderSide: const BorderSide(
                            color: Color(0xFF8D8FFD), width: 1.6),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Senha',
                      labelStyle: TextStyle(color: Colors.grey[600]),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 16),
                      suffixIcon: Icon(Icons.visibility_off_outlined,
                          color: Colors.grey[500]),
                      enabledBorder: _inputBorder(),
                      focusedBorder: _inputBorder().copyWith(
                        borderSide: const BorderSide(
                            color: Color(0xFF8D8FFD), width: 1.6),
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF8D8FFD),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, '/entrar');
                      },
                      child: const Text(
                        'Criar',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
