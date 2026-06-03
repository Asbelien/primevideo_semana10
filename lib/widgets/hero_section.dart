import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  static const List<Map<String, dynamic>> _shows = [
    {
      'title': 'SIN PIEDAD',
      'imageUrl': 'https://pics.filmaffinity.com/Sin_piedad-532134858-large.jpg',
      'color': Color(0xFF1A1A2E),
    },
    {
      'title': 'THE BOYS',
      'imageUrl': 'https://m.media-amazon.com/images/M/MV5BZjU4OWNiYzQtMzc1NS00NjZlLTgyYTctZWY4ZmEzMTkxYjA4XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
      'color': Color(0xFF16213E),
    },
    {
      'title': 'OFF CAMPUS',
      'imageUrl': 'https://m.media-amazon.com/images/M/MV5BMDA0NzAzNDktYjBiOS00ZjFjLThhZTYtNzlkMDMzOTgxZTk5XkEyXkFqcGc@._V1_.jpg',
      'color': Color(0xFF0F3460),
    },
    {
      'title': 'CAMINOS DEL CRIMEN',
      'imageUrl': 'https://m.media-amazon.com/images/M/MV5BN2JlOTY0OTktZTg3Ni00YTFhLTg4ZDAtMDNmOGExMmFlZDZhXkEyXkFqcGc@._V1_.jpg',
      'color': Color(0xFF533483),
    },
    {
      'title': 'BOLAS ARRIBA',
      'imageUrl': 'https://m.media-amazon.com/images/S/pv-target-images/9fdfea37ba48d5d07b8222aac58dffd08d0525f3f7500d525b570289b1897e0f.jpg',
      'color': Color(0xFF2E8B57),
    },
    {
      'title': 'CITADEL',
      'imageUrl': 'https://m.media-amazon.com/images/S/pv-target-images/830d8bb707f1461e700568a501ad23defef1dba40c697a0a29846edfb8a61f3d.png',
      'color': Color(0xFF8B0000),
    },
    {
      'title': 'INVENCIBLE',
      'imageUrl': 'https://imagenes.elpais.com/resizer/v2/WMOY5X6NIBHHFBMX7XLE6UW63A.png?auth=2e76b195882f80d87520d0e59394a4539a9443fcb11b8f6054bb01a20a68e86f&width=414',
      'color': Color(0xFFFF6B35),
    },
    {
      'title': 'CASA DE LOS ESPÍRITUS',
      'imageUrl': 'https://m.media-amazon.com/images/M/MV5BODUwMjI2MzItZTczNi00NTkzLThiOGEtNjg4Y2E4NDA2MmYzXkEyXkFqcGc@._V1_.jpg',
      'color': Color(0xFF4A0E8F),
    },
    {
      'title': 'MI VILLANO FAVORITO 4',
      'imageUrl': 'https://m.media-amazon.com/images/M/MV5BYjUwODkxNmEtMWVhNS00ZGVkLTkyZDMtNmM1OTQ3NjcxZDc0XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
      'color': Color(0xFFFFD700),
    },
    {
      'title': 'EL JOVEN SHERLOCK',
      'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTorhrOre1Q5nj4nxd2GVH6hwgrW0VTF2QNXg&s',
      'color': Color(0xFF2F4F4F),
    },
    {
      'title': 'HAITÍ SUPREMO',
      'imageUrl': 'https://m.media-amazon.com/images/S/pv-target-images/310cd42e5b898d89123351e464d9c8e2c9a039740951c23fe3ac5fb0f8c18c31.jpg',
      'color': Color(0xFF8B4513),
    },
    {
      'title': 'JACK RYAN',
      'imageUrl': 'https://upload.wikimedia.org/wikipedia/en/1/12/Jack_Ryan.png',
      'color': Color(0xFF191970),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Container(
      color: const Color(0xFF0F171E),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: isMobile ? _buildMobileLayout() : _buildDesktopLayout(),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(flex: 4, child: _buildTextContent()),
        const SizedBox(width: 40),
        Expanded(flex: 6, child: _buildGridWithBanner()),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildGridWithBanner(),
        const SizedBox(height: 32),
        _buildTextContent(),
      ],
    );
  }

  Widget _buildTextContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Te damos la bienvenida a Prime Video',
          style: TextStyle(
            color: Colors.white,
            fontSize: 36,
            fontWeight: FontWeight.bold,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 20),
        RichText(
          text: const TextSpan(
            style: TextStyle(color: Colors.white70, fontSize: 15, height: 1.5),
            children: [
              TextSpan(
                text: 'Disfruta de títulos Amazon Original exclusivos, además de películas y series populares por ',
              ),
              TextSpan(
                text: '25,90 PEN/mes.',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              TextSpan(
                text: ' Disfruta ahora, cancela cuando quieras.',
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        _buildButton('¿Eres cliente de Prime Video? Identifícate'),
        const SizedBox(height: 16),
        _buildDividerO(),
        const SizedBox(height: 16),
        _buildButton('Comienza tu periodo de prueba gratis*'),
        const SizedBox(height: 12),
        const Text(
          '*Cancela la prueba gratis en cualquier momento.',
          style: TextStyle(color: Colors.white54, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildButton(String text) {
    return SizedBox(
      width: 320,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.black,
          backgroundColor: Colors.white,
          side: const BorderSide(color: Colors.white),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildDividerO() {
    return SizedBox(
      width: 320,
      child: Row(
        children: [
          Expanded(child: Container(height: 1, color: Colors.white30)),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text('o', style: TextStyle(color: Colors.white54, fontSize: 14)),
          ),
          Expanded(child: Container(height: 1, color: Colors.white30)),
        ],
      ),
    );
  }

  Widget _buildGridWithBanner() {
    // IntrinsicHeight obliga al Banner a medir exactamente lo mismo que mida el GridView
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 3,
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 6,
                mainAxisSpacing: 6,
                childAspectRatio: 1.6,
              ),
              itemCount: _shows.length,
              itemBuilder: (context, index) => _buildThumbnail(_shows[index]),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            flex: 2,
            child: _buildSpiderNoirBanner(),
          ),
        ],
      ),
    );
  }

  Widget _buildThumbnail(Map<String, dynamic> show) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Container(color: show['color'] as Color),
          Image.network(
            show['imageUrl'] as String,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              color: show['color'] as Color,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Text(
                    show['title'] as String,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Color(0xAA000000)],
              ),
            ),
          ),
          Positioned(
            bottom: 4,
            left: 4,
            right: 4,
            child: Text(
              show['title'] as String,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 8,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpiderNoirBanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A0A2E), Color(0xFF0D0D1A)],
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Destello radial de fondo
            Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topRight,
                  radius: 1.2,
                  colors: [Color(0xFF3D1A6E), Color(0xFF0D0D1A)],
                ),
              ),
            ),
            // Imagen de Nicolas Cage alineada a la derecha
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              width: 100, // Ancho controlado
              child: Image.network(
                'https://m.media-amazon.com/images/M/MV5BYjU3NjEwNTItMzc1Mi00Y2QyLTljNDItOTQ4YjU4NjZjN2EyXkEyXkFqcGc@._V1_.jpg',
                fit: BoxFit.cover,
                alignment: Alignment.center,
                errorBuilder: (_, __, ___) => const Center(
                  child: Icon(
                    Icons.person,
                    color: Color(0x22FFFFFF),
                    size: 40,
                  ),
                ),
              ),
            ),
            // Difuminado sobre la imagen para que se mezcle con el fondo
            Positioned(
              right: 80,
              top: 0,
              bottom: 0,
              width: 30,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                    colors: [Colors.transparent, Color(0xFF0D0D1A)],
                  ),
                ),
              ),
            ),
            // Textos del Banner al frente
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'prime original',
                    style: TextStyle(color: Colors.white70, fontSize: 10, letterSpacing: 0.5),
                  ),
                  const SizedBox(height: 4),
                  Container(height: 2, width: 40, color: const Color(0xFFFF9900)),
                  const Spacer(),
                  const Text(
                    'NICOLAS CAGE ES',
                    style: TextStyle(color: Colors.white70, fontSize: 9, letterSpacing: 1),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '"SPIDER\nNOIR"',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      height: 1.1,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'DISPONIBLE EN DOS FORMATOS',
                    style: TextStyle(color: Colors.white54, fontSize: 7, letterSpacing: 0.5),
                  ),
                  const SizedBox(height: 2),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(fontSize: 7, letterSpacing: 0.2),
                      children: [
                        TextSpan(
                          text: 'AUTÉNTICO BLANCO Y NEGRO\n',
                          style: TextStyle(color: Colors.white70),
                        ),
                        TextSpan(
                          text: 'Y TONOS REALES A TODO COLOR',
                          style: TextStyle(color: Color(0xFFFF6B35), fontWeight: FontWeight.bold),
                        ),
                      ],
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