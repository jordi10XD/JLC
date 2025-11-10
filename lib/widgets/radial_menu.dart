// Contenido para: lib/widgets/radial_menu.dart

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';

class RadialMenu extends StatefulWidget {
  const RadialMenu({super.key});

  @override
  State<RadialMenu> createState() => _RadialMenuState();
}

class _RadialMenuState extends State<RadialMenu>
    with SingleTickerProviderStateMixin {
  
  bool _isMenuOpen = false;
  late AnimationController _controller;
  
  // --- CORRECCIÓN 1: 'logo_discord' no existe en este paquete ---
  final List<IconData> icons = const [
    Ionicons.logo_facebook,
    Ionicons.logo_instagram,
    Ionicons.logo_twitter,
    Ionicons.logo_linkedin,
    Ionicons.logo_youtube,
    
    Ionicons.logo_github,
    Ionicons.logo_codepen,
  ];

  // --- CORRECCIÓN 2: Animación para el botón de cerrar ---
  late Animation<double> _closeButtonOpacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    // --- CORRECCIÓN 2: Definimos la animación de opacidad aquí ---
    // Queremos que aparezca después de 800ms
    _closeButtonOpacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        // Inicia en el 66% de la animación (800ms / 1200ms)
        curve: const Interval(800.0 / 1200.0, 1.0, curve: Curves.easeOut),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleMenu() {
    setState(() {
      _isMenuOpen = !_isMenuOpen;
      if (_isMenuOpen) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      height: 250,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ...icons.asMap().entries.map((entry) {
            int index = entry.key;
            IconData icon = entry.value;
            return _buildIconButton(icon, index);
          }).toList(),
          _buildCentralButton(),
        ],
      ),
    );
  }

  Widget _buildCentralButton() {
   return Stack(
      alignment: Alignment.center,
      children: [
        // Botón de ABRIR (Tu lógica para el "tap target" transparente)
        GestureDetector(
          onTap: _isMenuOpen ? null : _toggleMenu,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            width: _isMenuOpen ? 0 : 40,
            height: _isMenuOpen ? 0 : 40,
            decoration: const BoxDecoration(
              color: Colors.transparent,
              shape: BoxShape.circle,
            ),
          ),
        ),

        // --- CORRECCIÓN 2: Reemplazamos AnimatedOpacity por FadeTransition ---
        // Botón de CERRAR
        GestureDetector(
          onTap: _isMenuOpen ? _toggleMenu : null,
          child: FadeTransition(
            opacity: _closeButtonOpacityAnimation, // Usamos la animación del controller
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Ionicons.close_outline,
                color: Color(0xFF161a23),
                size: 30,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIconButton(IconData icon, int index) {
    // ... (Esta función no tenía errores y se mantiene igual)
    final double totalIcons = icons.length.toDouble();
    
    final double start = (index * 100) / _controller.duration!.inMilliseconds;
    final double end = (index * 100 + 500) / _controller.duration!.inMilliseconds;

    final Animation<double> intervalAnimation = CurvedAnimation(
      parent: _controller,
      curve: Interval(start, end.clamp(0.0, 1.0), curve: Curves.easeOut),
    );

    return AnimatedBuilder(
      animation: intervalAnimation,
      builder: (context, child) {
        final double radius =
            Tween<double>(begin: 15.0, end: 85.0).evaluate(intervalAnimation);
        final double size =
            Tween<double>(begin: 7.0, end: 40.0).evaluate(intervalAnimation);
        final double iconOpacity =
            Tween<double>(begin: 0.0, end: 1.0).evaluate(intervalAnimation);

        final double angle = (index / totalIcons) * 2 * math.pi;
        final double x = math.cos(angle) * radius;
        final double y = math.sin(angle) * radius;

        return Transform.translate(
          offset: Offset(x, y),
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: _isMenuOpen ? const Color(0xFFf2f5f6) : Colors.white,
              shape: BoxShape.circle,
            ),
            child: Opacity(
              opacity: iconOpacity,
              child: Icon(
                icon,
                color: const Color(0xFF2dfc52),
                size: 24,
              ),
            ),
          ),
        );
      },
    );
  }
}