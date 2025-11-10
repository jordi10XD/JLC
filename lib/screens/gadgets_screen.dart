import 'package:flutter/material.dart';

class GadgetsScreen extends StatelessWidget {
  const GadgetsScreen({super.key});

  // --- DATOS DE EJEMPLO (Sin cambios) ---
  final List<Map<String, String>> _gadgets = const [
    {
      "name": "Audífonos Gamer Pro",
      "price": "\$45.99",
      "image": "assets/images/audifonos_1.png",
    },
    {
      "name": "Audífonos Bluetooth Blancos",
      "price": "\$29.99",
      "image": "assets/images/audifonos_2.png",
    },
    {
      "name": "Combo Gamer Teclado + Mouse",
      "price": "\$79.50",
      "image": "assets/images/combo_juegos.png",
    },
    {
      "name": "Micrófono Karaoke Bluetooth",
      "price": "\$35.00",
      "image": "assets/images/combo_karaoke.png",
    },
    {
      "name": "Control Remoto Smart TV",
      "price": "\$19.99",
      "image": "assets/images/control_tv.png",
    },
    {
      "name": "Audífonos On-Ear",
      "price": "\$22.00",
      "image": "assets/images/audifonos_3.png",
    },
    {
      "name": "Audífonos In-Ear",
      "price": "\$18.99",
      "image": "assets/images/audifonos_4.png",
    },
    {
      "name": "Headset Pro (Negro)",
      "price": "\$55.00",
      "image": "assets/images/audifonos_5.png",
    },
    {
      "name": "Audífonos Blancos (Modelo 2)",
      "price": "\$32.00",
      "image": "assets/images/audifonos_6.png",
    },
    {
      "name": "Audífonos (Modelo 7)",
      "price": "\$42.50",
      "image": "assets/images/audifonos_7.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: _gadgets.length,
      // --- CAMBIO 1: GridView RESPONSIVO ---
      // En lugar de 2 columnas fijas, definimos el ancho MÁXIMO de cada tarjeta.
      // Flutter calculará cuántas columnas caben.
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220, // Ancho máx. de cada tarjeta
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        // --- CAMBIO 2: Tarjetas MENOS LARGAS ---
        childAspectRatio: 0.80, // Más cercano a un cuadrado (antes 0.68)
      ),
      itemBuilder: (context, index) {
        final gadget = _gadgets[index];
        return _buildGadgetCard(context, theme, gadget);
      },
    );
  }

  /// Widget auxiliar para construir cada tarjeta de gadget
  Widget _buildGadgetCard(
      BuildContext context, ThemeData theme, Map<String, String> gadget) {
    
    final Color primaryColor = theme.colorScheme.primary;

    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- CAMBIO 3: Imagen Flexible ---
          // Usamos Expanded para que la imagen ocupe el espacio
          // restante, en lugar de una altura fija.
          Expanded(
            child: Container(
              width: double.infinity,
              color: theme.colorScheme.surfaceVariant.withOpacity(0.5),
              child: Padding(
                // Añadimos padding para que la imagen no toque los bordes
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(
                  gadget['image']!,
                  // --- CAMBIO 4: IMAGEN COMPLETA ---
                  // 'contain' muestra la imagen completa sin recortar.
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.devices_other,
                      size: 40,
                      color: theme.colorScheme.onSurfaceVariant,
                    );
                  },
                ),
              ),
            ),
          ),

          // --- Nombre del Gadget ---
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: Text(
              gadget['name']!,
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          // --- Precio del Gadget ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Text(
              gadget['price']!,
              style: theme.textTheme.titleMedium?.copyWith(
                color: primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // --- Botón de Añadir al Carrito ---
          // Ya no necesita Expanded porque la imagen de arriba lo tiene
          Align(
            alignment: Alignment.bottomRight,
            child: IconButton(
              icon: Icon(Icons.add_shopping_cart, color: primaryColor),
              onPressed: () {
                // Lógica para añadir al carrito
              },
            ),
          ),
        ],
      ),
    );
  }
}