import 'package:flutter/material.dart';

// Importa tus archivos del tema y las pantallas
import 'core/theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/gadgets_screen.dart';
import 'screens/support_screen.dart';
import 'screens/about_us_screen.dart';

void main() {
  runApp(const MyApp());
}

// MyApp (Sin cambios)
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JLC Tech',
      debugShowCheckedModeBanner: false,
      theme: ecommerceTheme,
      darkTheme: ecommerceDarkTheme,
      themeMode: _themeMode,
      home: MainNavigation(
        themeMode: _themeMode,
        onToggleTheme: _toggleTheme,
      ),
      routes: {
        '/gadgets': (context) => const GadgetsScreen(),
        '/support': (context) => const SupportScreen(),
        '/about': (context) => const AboutUsScreen(),
      },
    );
  }
}

// --- MODIFICACIÓN PRINCIPAL AQUÍ ---

class MainNavigation extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  const MainNavigation({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    GadgetsScreen(),
    SupportScreen(),
    AboutUsScreen(),
  ];

  // Función para cambiar de pantalla (usada por ambos menús)
  void _onNavigate(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // --- NUEVO: Función para navegar desde el Drawer ---
  // Cierra el drawer y luego navega
  void _onDrawerNavigate(int index, BuildContext context) {
    _onNavigate(index);
    Navigator.of(context).pop(); // Cierra el drawer
  }

  // --- Widget de Botón de Navegación Personalizado (para Desktop) ---
  Widget _buildNavButton(String label, int index) {
    final bool isSelected = _selectedIndex == index;
    final Color activeColor = Theme.of(context).colorScheme.primary;
    final Color inactiveColor = Theme.of(context).colorScheme.onSurfaceVariant;

    return TextButton(
      onPressed: () => _onNavigate(index),
      style: TextButton.styleFrom(
        foregroundColor: isSelected ? activeColor : inactiveColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  // --- NUEVO: Helper para el Switch de Tema ---
  // Lo creamos una vez para reusarlo en el AppBar (desktop) y el Drawer (mobile)
  Widget _buildThemeSwitch() {
    return Switch(
      value: widget.themeMode == ThemeMode.dark,
      onChanged: (isDark) {
        widget.onToggleTheme();
      },
      activeColor: Theme.of(context).colorScheme.primary,
      inactiveThumbColor: Theme.of(context).colorScheme.onSurfaceVariant,
      inactiveTrackColor: Theme.of(context).colorScheme.outline,
    );
  }

  @override
  Widget build(BuildContext context) {
    // --- LÓGICA RESPONSIVA ---
    // Usamos MediaQuery para obtener el ancho de la pantalla
    final double screenWidth = MediaQuery.of(context).size.width;
    // Definimos un "breakpoint": si es menor a 700px, es "angosto"
    const double breakpoint = 700.0;
    final bool isNarrow = screenWidth < breakpoint;

    return Scaffold(
      appBar: AppBar(
        // El logo y título no cambian
        title: Row(
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 32,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.store);
              },
            ),
            const SizedBox(width: 12),
            const Text('JLC Tech'),
          ],
        ),

        // --- ACCIONES CONDICIONALES ---
        actions: isNarrow
            ? [
                // 1. Si es angosto: Mostrar solo el ícono de hamburguesa
                Builder(
                  builder: (context) => IconButton(
                    icon: const Icon(Icons.menu),
                    onPressed: () {
                      Scaffold.of(context).openEndDrawer(); // Abre el drawer
                    },
                  ),
                ),
                const SizedBox(width: 8),
              ]
            : [
                // 2. Si es ancho: Mostrar los botones y el switch
                Row(
                  children: [
                    _buildNavButton('Inicio', 0),
                    _buildNavButton('Gadgets', 1),
                  
                    _buildNavButton('Nosotros', 3),
                  ],
                ),
                const VerticalDivider(width: 24, indent: 12, endIndent: 12),
                _buildThemeSwitch(), // Reusamos el helper del switch
                const SizedBox(width: 8),
              ],
      ),

      // --- NUEVO: DRAWER (Menú Hamburguesa) ---
      // Se define aquí, pero solo se podrá abrir si 'isNarrow' es true
      // (porque el botón para abrirlo solo existe en ese caso)
      endDrawer: isNarrow
          ? Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  DrawerHeader(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    child: Text(
                      'JLC Tech',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onPrimary,
                        fontSize: 24,
                      ),
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.home),
                    title: const Text('Inicio'),
                    selected: _selectedIndex == 0,
                    onTap: () => _onDrawerNavigate(0, context),
                  ),
                  ListTile(
                    leading: const Icon(Icons.devices_other),
                    title: const Text('Gadgets'),
                    selected: _selectedIndex == 1,
                    onTap: () => _onDrawerNavigate(1, context),
                  ),
                  ListTile(
                    leading: const Icon(Icons.support_agent),
                    title: const Text('Servicios'),
                    selected: _selectedIndex == 2,
                    onTap: () => _onDrawerNavigate(2, context),
                  ),
                  ListTile(
                    leading: const Icon(Icons.people),
                    title: const Text('Nosotros'),
                    selected: _selectedIndex == 3,
                    onTap: () => _onDrawerNavigate(3, context),
                  ),
                  const Divider(),
                  // Ponemos el Switch de Tema dentro del menú en móvil
                  ListTile(
                    leading: Icon(widget.themeMode == ThemeMode.dark
                        ? Icons.dark_mode
                        : Icons.light_mode),
                    title: const Text('Cambiar Tema'),
                    trailing: _buildThemeSwitch(), // Reusamos el helper
                    onTap: widget.onToggleTheme,
                  ),
                ],
              ),
            )
          : null, // No hay drawer si la pantalla es ancha

      // El body no cambia, sigue mostrando la pantalla seleccionada
      body: _widgetOptions.elementAt(_selectedIndex),
    );
  }
}