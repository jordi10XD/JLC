import 'package:flutter/material.dart';

// Definición de la paleta de colores clara (basada en tu CSS :root)
const _lightColorScheme = ColorScheme(
  brightness: Brightness.light,
  
  primary: Color(0xFF007BFF),           // --color-primary
  onPrimary: Colors.white,
  
  // Usaremos el mismo azul para 'secondary' como en 'primary'.
  // En tu main.dart lo usas para el ítem seleccionado.
  secondary: Color(0xFF007BFF),         // --color-primary
  onSecondary: Colors.white,

  secondaryContainer: Color(0xFFE3F2FD), // --color-hero-bg (buen candidato)
  onSecondaryContainer: Color(0xFF333333),
  
  background: Color(0xFFF7F7F7),         // --color-background
  onBackground: Color(0xFF333333),     // --color-text-primary
  
  surface: Color(0xFFFFFFFF),           // --color-surface (para Cards, AppBars)
  onSurface: Color(0xFF333333),         // --color-text-primary
  
  // Color para texto secundario/silenciado
  onSurfaceVariant: Color(0xFF555555), // --color-text-secondary
  
  outline: Color(0xFFE0E0E0),            // --color-border
  
  error: Colors.red,
  onError: Colors.white,
);

// Definición de la paleta de colores oscura (basada en tu CSS body.dark-mode)
const _darkColorScheme = ColorScheme(
  brightness: Brightness.dark,
  
  primary: Color(0xFF007BFF),           // --color-primary
  onPrimary: Colors.white,
  
  secondary: Color(0xFF007BFF),         // --color-primary
  onSecondary: Colors.white,
  
  secondaryContainer: Color(0xFF0A2D4D), // --color-hero-bg (dark)
  onSecondaryContainer: Color(0xFFE0E0E0),
  
  background: Color(0xFF121212),         // --color-background
  onBackground: Color(0xFFE0E0E0),     // --color-text-primary
  
  surface: Color(0xFF1E1E1E),           // --color-surface
  onSurface: Color(0xFFE0E0E0),         // --color-text-primary
  
  // Color para texto secundario/silenciado
  onSurfaceVariant: Color(0xFFBDBDBD), // --color-text-secondary
  
  outline: Color(0xFF444444),            // --color-border
  
  error: Colors.redAccent,
  onError: Colors.black,
);

// --- TEMA CLARO ---
// Esta es la variable 'ecommerceTheme' que tu main.dart ya está usando.
final ThemeData ecommerceTheme = ThemeData(
  useMaterial3: true,
  colorScheme: _lightColorScheme,
  scaffoldBackgroundColor: _lightColorScheme.background,
  
  appBarTheme: AppBarTheme(
    backgroundColor: _lightColorScheme.surface,
    foregroundColor: _lightColorScheme.onSurface,
    elevation: 0,
    iconTheme: IconThemeData(color: _lightColorScheme.primary),
  ),
  

  dividerColor: _lightColorScheme.outline,
);

// --- TEMA OSCURO ---
// También he creado el tema oscuro.
final ThemeData ecommerceDarkTheme = ThemeData(
  useMaterial3: true,
  colorScheme: _darkColorScheme,
  scaffoldBackgroundColor: _darkColorScheme.background,
  
  appBarTheme: AppBarTheme(
    backgroundColor: _darkColorScheme.surface,
    foregroundColor: _darkColorScheme.onSurface,
    elevation: 0,
  )
)
;