import 'package:flutter/material.dart';
 
class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});
 
  static const List<Map<String, dynamic>> _features = [
    {
      'icon': Icons.devices,
      'bgColor': Color(0xFF1A6EA8),
      'title': 'Ver en cualquier parte',
      'description':
          'Disfruta desde la web o con la aplicación de Prime Video en tu teléfono, tablet o ciertos Smart TV en hasta 3 dispositivos al mismo tiempo.',
    },
    {
      'icon': Icons.download_rounded,
      'bgColor': Color(0xFF1A2A3A),
      'title': 'Descarga y disfruta',
      'description':
          'Disfruta de contenido sin conexión con la aplicación Prime Video cuando descargues títulos en tu iPhone, iPad, tablet o dispositivo Android.',
    },
    {
      'icon': Icons.wifi,
      'bgColor': Color(0xFF1A2A3A),
      'title': 'Ahorro de datos',
      'description':
          'Controla el uso de datos mientras descargas y ves videos en ciertos teléfonos y tablets.',
    },
  ];
 
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;
 
    return Container(
      color: const Color(0xFF0F171E),
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
      child: isMobile
          ? Column(
              children: _features
                  .map((f) => Padding(
                        padding: const EdgeInsets.only(bottom: 40),
                        child: _buildFeatureCard(f),
                      ))
                  .toList(),
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _features
                  .map(
                    (f) => Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: _buildFeatureCard(f),
                      ),
                    ),
                  )
                  .toList(),
            ),
    );
  }
 
  Widget _buildFeatureCard(Map<String, dynamic> feature) {
    return Column(
      children: [
        // Imagen circular
        Container(
          width: 220,
          height: 220,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: feature['bgColor'] as Color,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Icon(
            feature['icon'] as IconData,
            color: Colors.white,
            size: 80,
          ),
        ),
 
        const SizedBox(height: 28),
 
        // Título
        Text(
          feature['title'] as String,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
 
        const SizedBox(height: 16),
 
        // Descripción
        Text(
          feature['description'] as String,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}