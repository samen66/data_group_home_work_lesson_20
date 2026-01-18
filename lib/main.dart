import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'presentation/sections/hero_section.dart';
import 'presentation/sections/about_section.dart';
import 'presentation/sections/products_section.dart';
import 'presentation/sections/why_choose_section.dart';
import 'presentation/sections/gallery_section.dart';
import 'presentation/sections/contact_section.dart';

void main() {
  runApp(const ParadiseApp());
}

class ParadiseApp extends StatelessWidget {
  const ParadiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Paradise - Мебельный магазин в Алматы',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  
  // Global keys for each section
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _productsKey = GlobalKey();
  final GlobalKey _whyChooseKey = GlobalKey();
  final GlobalKey _galleryKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main content
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                // Hero Section
                Container(
                  key: _heroKey,
                  child: HeroSection(
                    onViewCatalog: () => _scrollToSection(_productsKey),
                    onContact: () => _scrollToSection(_contactKey),
                  ),
                ),
                // About Section
                Container(
                  key: _aboutKey,
                  child: const AboutSection(),
                ),
                // Products Section
                Container(
                  key: _productsKey,
                  child: const ProductsSection(),
                ),
                // Why Choose Section
                Container(
                  key: _whyChooseKey,
                  child: const WhyChooseSection(),
                ),
                // Gallery Section
                Container(
                  key: _galleryKey,
                  child: const GallerySection(),
                ),
                // Contact Section
                Container(
                  key: _contactKey,
                  child: const ContactSection(),
                ),
              ],
            ),
          ),
          // Floating Navigation Bar (appears on scroll)
          _buildFloatingNav(),
        ],
      ),
    );
  }

  Widget _buildFloatingNav() {
    return AnimatedBuilder(
      animation: _scrollController,
      builder: (context, child) {
        final showNav = _scrollController.hasClients && 
                       _scrollController.offset > 400;
        
        return AnimatedPositioned(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          top: showNav ? 20 : -100,
          left: 0,
          right: 0,
          child: Center(
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(50),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 600),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(50),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _NavButton(
                      icon: Icons.home,
                      label: 'Главная',
                      onTap: () => _scrollToSection(_heroKey),
                    ),
                    _NavButton(
                      icon: Icons.info,
                      label: 'О нас',
                      onTap: () => _scrollToSection(_aboutKey),
                    ),
                    _NavButton(
                      icon: Icons.shopping_bag,
                      label: 'Каталог',
                      onTap: () => _scrollToSection(_productsKey),
                    ),
                    _NavButton(
                      icon: Icons.photo_library,
                      label: 'Галерея',
                      onTap: () => _scrollToSection(_galleryKey),
                    ),
                    _NavButton(
                      icon: Icons.contact_phone,
                      label: 'Контакты',
                      onTap: () => _scrollToSection(_contactKey),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _NavButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _NavButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Hide label on small screens
    final width = MediaQuery.of(context).size.width;
    final showLabel = width > 600;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20),
            if (showLabel) ...[
              const SizedBox(width: 4),
              Text(
                label,
                style: const TextStyle(fontSize: 13),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
