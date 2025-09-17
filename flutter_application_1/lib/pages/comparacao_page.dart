import 'package:flutter/material.dart';
import 'resultado_page.dart'; // Página de resultado
import 'package:image_picker/image_picker.dart'; // <-- import para câmera
import 'dart:io';

class ComparacaoPage extends StatefulWidget {
  const ComparacaoPage({super.key});

  @override
  State<ComparacaoPage> createState() => _ComparacaoPageState();
}

class _ComparacaoPageState extends State<ComparacaoPage> {
  File? _imagem;

  Future<void> _abrirCamera() async {
    final ImagePicker picker = ImagePicker();
    final XFile? foto = await picker.pickImage(source: ImageSource.camera);

    if (foto != null) {
      setState(() {
        _imagem = File(foto.path);
      });

      debugPrint('Imagem capturada: ${foto.path}');

      // Opcional: após tirar a foto, navegar para a página de resultado
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ResultadoPage(),
        ),
      );
    } else {
      debugPrint('Nenhuma imagem capturada');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Topo roxo
          Container(
            width: double.infinity,
            height: 211.1,
            color: const Color(0xFF9B9DFC),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'SEGUNDA, 16 DE MAIO',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.chevron_left, color: Colors.white),
                      SizedBox(width: 8),
                      Text(
                        'Comparação',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 34,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Título com margem esquerda de 25
          Padding(
            padding: const EdgeInsets.only(left: 25, top: 22, bottom: 1),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Faça uma',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 0),
                  Text(
                    'comparação inteligente',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16), // Pequeno espaçamento após o título

          // Botões principais
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => debugPrint('Gabarito pressed'),
                      icon: const Icon(Icons.folder_outlined,
                          size: 28, color: Colors.white),
                      label: const Text(
                        'Gabarito',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 160),
                        backgroundColor: const Color(0xFF4842A8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: _abrirCamera, // <-- agora chama a câmera
                      icon: const Icon(Icons.camera_alt_outlined,
                          size: 28, color: Colors.white),
                      label: const Text(
                        'Escanear gabarito',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 160),
                        backgroundColor: const Color(0xFF7671FE),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ResultadoPage(),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xFFE8F4F8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                        minimumSize: const Size(180, 60),
                      ),
                      child: const Text(
                        'Analisar',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Barra inferior (footer fixo)
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/inicial');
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
