import 'package:flutter/material.dart';
 
class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF161F2A),
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
      child: Column(
        children: [
          // Logo prime video
          Image.network(
            'https://m.media-amazon.com/images/G/01/digital/video/web/logo-min-remaster.png',
            height: 32,
            errorBuilder: (_, __, ___) => _buildLogoFallback(),
          ),
          const SizedBox(height: 20),
          // Links
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 24,
            runSpacing: 8,
            children: [
              _buildLink('Términos y Aviso de privacidad'),
              _buildLink('Envíanos tus comentarios'),
              _buildLink('Ayuda'),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            '© 1996-2026, Amazon.com, Inc. o sus filiales',
            style: TextStyle(color: Colors.white38, fontSize: 12),
          ),
        ],
      ),
    );
  }
 
  Widget _buildLogoFallback() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'prime video',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 4),
        Container(height: 2, width: 90, color: const Color(0xFFFF9900)),
      ],
    );
  }
 
  Widget _buildLink(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: Color(0xFF00A8E1),
        fontSize: 13,
        decoration: TextDecoration.underline,
        decorationColor: Color(0xFF00A8E1),
      ),
    );
  }
}
 