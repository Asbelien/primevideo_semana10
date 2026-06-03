import 'package:flutter/material.dart';
 
class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0F171E),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      child: Row(
        children: [
          // Logo Prime Video
          _buildLogo(),
 
          const SizedBox(width: 32),
 
          // Nav links
          _buildNavLink('Inicio'),
          const SizedBox(width: 24),
          _buildNavLink('Películas'),
          const SizedBox(width: 24),
          _buildNavLink('Series'),
 
          const Spacer(),
 
          // Iconos derecha
          const Icon(Icons.search, color: Colors.white, size: 22),
          const SizedBox(width: 16),
 
          // Selector idioma
          Row(
            children: const [
              Text('ES', style: TextStyle(color: Colors.white, fontSize: 14)),
              SizedBox(width: 2),
              Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 18),
            ],
          ),
 
          const SizedBox(width: 16),
 
          // Icono grid
          const Icon(Icons.apps, color: Colors.white, size: 22),
 
          const SizedBox(width: 16),
 
          // Avatar
          const CircleAvatar(
            radius: 14,
            backgroundColor: Color(0xFF48A3C8),
            child: Icon(Icons.person, color: Colors.white, size: 16),
          ),
 
          const SizedBox(width: 16),
 
          // Botón Suscribirse
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00A8E1),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: const Text(
              'Suscribirse a Prime',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
 
  Widget _buildLogo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'prime video',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),
        // Línea naranja de Amazon
        Container(
          height: 2,
          width: 80,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFF9900), Color(0xFFFF9900)],
            ),
          ),
        ),
      ],
    );
  }
 
  Widget _buildNavLink(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 15,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
 