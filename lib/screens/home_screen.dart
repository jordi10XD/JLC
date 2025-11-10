import 'dart:async'; // Necesario para el Timer del slider
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // --- Lógica del Slider ---
  late PageController _pageController;
  Timer? _sliderTimer;
  int _currentPage = 0;
  final int _numPages = 2;

  final List<Map<String, String>> _slideData = [
    {
      "image": "assets/images/soporte.png",
      "title": "JLC\nSoporte Técnico",
      "subtitle": "Precisión y tecnología en cada reparación.",
    },
    {
      "image": "assets/images/logo.png",
      "title": "JLC Tech",
      "subtitle": "Innovación y calidad a tu alcance.",
    },
  ];

  // --- Datos de Reseñas ---
  final List<Map<String, String?>> _reviews = [
    {
      "title": "A12 No prendía",
      "name": "Jordi Touriz",
      "review":
          "Realizado el cambio de display, correspondiente limpieza y mantenimiento de regalo ❤️.",
      "avatarPath": null,
      "reviewImagePath": "assets/images/client1.png",
    },
    {
      "title": "Redmi9 Muerto",
      "name": "Carla Jiménez",
      "review":
          "Tuve un problema con mi Redmi9 y el soporte técnico me ayudó de maravilla.",
      "avatarPath": null,
      "reviewImagePath": "assets/images/client2.png",
    },
    {
      "title": "A30",
      "name": "Miguel Duque",
      "review":
          "Me ayudaron a que mi mujer no encuentre mis cosas 😎 (Restablecimientoo de fabrica + FRP porque no recordé la cuenta).",
      "avatarPath": null,
      "reviewImagePath": "assets/images/client3.png",
    },
  ];

  // --- Datos de Productos (Re-añadidos) ---
  final List<Map<String, String>> _products = [
    {
      "name": "COMBO KARAOKE JLC",
      "price": "50.00",
      "image": "assets/images/combo_karaoke.png", // Debes añadir esta imagen
    },
    {
      "name": "COMBO JUEGOS",
      "price": "60",
      "image": "assets/images/combo_juegos.png", // Debes añadir esta imagen
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startTimer();
    });
  }

  @override
  void dispose() {
    _sliderTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startTimer() {
    _sliderTimer?.cancel();
    _sliderTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      int nextPage;
      if (_currentPage < _numPages - 1) {
        nextPage = _currentPage + 1;
      } else {
        nextPage = 0;
      }
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void _stopTimer() {
    _sliderTimer?.cancel();
  }

  // --- Fin de la Lógica del Slider ---

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // Padding para que las secciones no toquen los bordes
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Hero Slider
          _buildHeroSlider(),

          // 2. Sección de Reseñas
          _buildSectionHeader('Últimas Reseñas'),
          _buildReviewsSection(),

          // 3. Sección de Productos Destacados (Re-añadida)
          _buildSectionHeader('COMBOOOOOOS'),
          _buildProductSection(),
          
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  // --- WIDGETS DE CONSTRUCCIÓN DE SECCIONES ---

  /// Construye un encabezado de sección estandarizado
  Widget _buildSectionHeader(String title) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 16.0),
      child: Text(
        title,
        style: theme.textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.bold,
          // USA EL COLOR DEL TEMA: Se adapta a claro/oscuro
          color: theme.colorScheme.onBackground,
        ),
      ),
    );
  }

  /// Widget que construye el carrusel de imágenes (MODERNIZADO)
  Widget _buildHeroSlider() {
    final theme = Theme.of(context);
    return Padding(
      // Añadimos padding horizontal para el look de "tarjeta"
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      // ClipRRect para bordes redondeados
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.0),
        child: Container(
          height: 350, // Reducido de 450 para mejor balance
          // USA EL COLOR DEL TEMA: Color de fondo sutil
          color: theme.colorScheme.surfaceVariant.withOpacity(0.5),
          child: Stack(
            children: [
              NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  if (notification is ScrollStartNotification) {
                    _stopTimer();
                  } else if (notification is ScrollEndNotification) {
                    _startTimer();
                  }
                  return true;
                },
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _numPages,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return _buildSlideItem(_slideData[index]);
                  },
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon:
                      const Icon(Icons.arrow_back_ios_new, color: Colors.white70),
                  onPressed: () {
                    _stopTimer();
                    _pageController.previousPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                    _startTimer();
                  },
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  icon: const Icon(Icons.arrow_forward_ios,
                      color: Colors.white70),
                  onPressed: () {
                    _stopTimer();
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                    _startTimer();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Widget para cada item individual del slider (ADAPTADO A TEMA)
  Widget _buildSlideItem(Map<String, String> data) {
    final theme = Theme.of(context);
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          data['image']!,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              // USA EL COLOR DEL TEMA
              color: theme.colorScheme.surfaceVariant,
              child: Center(
                child: Icon(Icons.image_not_supported,
                    // USA EL COLOR DEL TEMA
                    color: theme.colorScheme.onSurfaceVariant),
              ),
            );
          },
        ),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [Colors.black.withOpacity(0.8), Colors.transparent],
              stops: const [0.0, 0.5],
            ),
          ),
        ),
        Positioned(
          bottom: 30, // Más padding
          left: 30,
          right: 30,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data['title']!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 32, // Más grande
                  fontWeight: FontWeight.w800, // Más grueso
                  fontFamily: 'Bitter',
                  shadows: [Shadow(blurRadius: 5.0, color: Colors.black54)],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                data['subtitle']!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18, // Más grande
                  fontFamily: 'Bitter',
                  shadows: [Shadow(blurRadius: 3.0, color: Colors.black54)],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Construye la lista de reseñas
  Widget _buildReviewsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: _reviews.map((reviewData) {
          return _buildReviewTile(
            title: reviewData['title']!,
            name: reviewData['name']!,
            review: reviewData['review']!,
            avatarPath: reviewData['avatarPath'],
            reviewImagePath: reviewData['reviewImagePath'],
          );
        }).toList(),
      ),
    );
  }

  /// WIDGET: Tile de Reseña (ADAPTADO A TEMA)
  Widget _buildReviewTile({
    required String title,
    required String name,
    required String review,
    String? avatarPath,
    String? reviewImagePath,
  }) {
    final theme = Theme.of(context);
    final bool hasImage = reviewImagePath != null && reviewImagePath.isNotEmpty;

    Widget buildTextContent() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            name,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.primary,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 8),
          Text(review, style: theme.textTheme.bodyMedium),
        ],
      );
    }

    Widget buildReviewImage(bool isNarrow) {
      if (!hasImage) return const SizedBox.shrink();
      
      // USA EL COLOR DEL TEMA
      final errorContainer = Container(
        height: isNarrow ? 120 : 100,
        width: isNarrow ? double.infinity : 100,
        color: theme.colorScheme.surfaceVariant,
        child: Icon(Icons.broken_image, color: theme.colorScheme.onSurfaceVariant),
      );

      if (isNarrow) {
        return Padding(
          padding: const EdgeInsets.only(top: 12.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              reviewImagePath!,
              width: double.infinity,
              height: 120,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => errorContainer,
            ),
          ),
        );
      } else {
        return Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              reviewImagePath!,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => errorContainer,
            ),
          ),
        );
      }
    }

    // La Card ya usa el CardTheme del app_theme.dart,
    // lo cual es perfecto para el tema oscuro.
    return Card(
      elevation: 2, // Sombra sutil
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 12.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: theme.colorScheme.surfaceVariant,
              child: avatarPath != null && avatarPath.isNotEmpty
                  ? ClipOval(
                      child: Image.asset(
                        avatarPath,
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(Icons.person,
                              size: 30,
                              color: theme.colorScheme.onSurfaceVariant);
                        },
                      ),
                    )
                  : Icon(
                      Icons.person,
                      size: 30,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final bool isNarrow = constraints.maxWidth < 350;
                  if (isNarrow || !hasImage) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildTextContent(),
                        buildReviewImage(true),
                      ],
                    );
                  } else {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: buildTextContent()),
                        buildReviewImage(false),
                      ],
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGETS RE-AÑADIDOS ---

  /// Construye la lista de productos destacados
  Widget _buildProductSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: _products.map((product) {
          return _buildProductCard(
            title: product['name']!,
            price: product['price']!,
            imagePath: product['image']!,
          );
        }).toList(),
      ),
    );
  }

  /// WIDGET: Tarjeta de Producto (MODERNIZADO)
  Widget _buildProductCard({
    required String title,
    required String price,
    required String imagePath,
  }) {
    final theme = Theme.of(context);
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12.0),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Imagen del Producto
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                imagePath,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 100,
                    height: 100,
                    color: theme.colorScheme.surfaceVariant,
                    child: Icon(Icons.devices,
                        color: theme.colorScheme.onSurfaceVariant),
                  );
                },
              ),
            ),
            const SizedBox(width: 16),
            // Información del Producto
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    price,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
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