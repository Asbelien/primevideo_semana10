import 'package:flutter/material.dart';
import '../widgets/navbar_widget.dart';
import '../widgets/hero_section.dart';
import '../widgets/features_section.dart';
import '../widgets/footer_widget.dart';
 
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F171E),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            NavbarWidget(),
            HeroSection(),
            FeaturesSection(),
            FooterWidget(),
          ],
        ),
      ),
    );
  }
}
 