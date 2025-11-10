import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
// --- IMPORTS PARA FLUTTER MAP ---
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as latLng; // Usamos un alias

// --- AÑADE ESTE IMPORT ---
import 'package:flutter_map_cancellable_tile_provider/flutter_map_cancellable_tile_provider.dart';

// --- WIDGET DE TARJETA DE CONTACTO (Sin cambios) ---
class ContactInfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color iconColor;
  final VoidCallback? onTap;

  const ContactInfoCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.iconColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // --- ADAPTADO: Colores del Tema ---
    final theme = Theme.of(context);
    final Color shadowColor = theme.shadowColor.withOpacity(0.05);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Card(
        elevation: 4, // Un poco menos de elevación
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          // --- ADAPTADO: Borde usa color 'outline' del tema ---
          side: BorderSide(color: theme.colorScheme.outline.withOpacity(0.5), width: 1),
        ),
        shadowColor: shadowColor,
        // Card automáticamente usa el color de superficie correcto (claro/oscuro)
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(icon, size: 28, color: iconColor),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 17,
                          // --- ADAPTADO: Color de texto principal ---
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        value,
                        style: TextStyle(
                          fontSize: 16,
                          // --- ADAPTADO: Color de texto secundario ---
                          color: theme.colorScheme.onSurfaceVariant,
                          fontWeight: label == "Horario de Atención:" ? FontWeight.w600 : FontWeight.normal,
                        ),
                        // overflow: TextOverflow.ellipsis, // No es necesario si el texto puede hacer wrap
                      ),
                    ],
                  ),
                ),
                if (onTap != null)
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    // --- ADAPTADO: Color de icono sutil ---
                    color: theme.colorScheme.onSurfaceVariant.withOpacity(0.7),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --- PANTALLA "ABOUT US" (Sin cambios hasta el mapa) ---
class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});
  
  // Coordenadas para flutter_map
  final latLng.LatLng _jlcLocation = const latLng.LatLng(-2.1673, -79.4646);
  final String locationUrl = "https://maps.app.goo.gl/TUwR6mE8gN1L1zH77"; 
  final String _slogan = "Tu centro tecnológico: reparamos tu presente, equipamos tu futuro. Soluciones que te mantienen siempre conectado.";


  Future<void> _launchUrl(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: No se pudo abrir el enlace $url.'),
            backgroundColor: Colors.red.shade700,
          ),
        );
    }
  }

  String _getGeneralSchedule() {
    const String regularHours = "8:00 AM - 7:00 PM";
    const String reducedHours = "8:00 AM - 5:00 PM";
    
    final StringBuffer scheduleBuffer = StringBuffer();
    
    scheduleBuffer.writeln("Lunes a Viernes: $regularHours");
    scheduleBuffer.writeln("Sábado: $regularHours");
    scheduleBuffer.write("Domingo: $reducedHours"); 
    
    return scheduleBuffer.toString();
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    // --- ADAPTADO: Color del tema ---
    final Color titleColor = Theme.of(context).colorScheme.primary;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 30, 20, 10),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w800,
          color: titleColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // --- ADAPTACIÓN ---
    // Se elimina el Scaffold y el AppBar.
    // Obtenemos los colores del tema aquí.
    final theme = Theme.of(context);
    final Color primaryColor = theme.colorScheme.primary;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _buildHeroSection(context, theme, primaryColor),
          
          _buildSectionHeader(context, 'Nuestro Propósito'),
          _buildMissionVisionTabs(context, theme, primaryColor),
          
          _buildSectionHeader(context, 'Centro de atención'),
          _buildContactInfo(context, theme, primaryColor),
          
          _buildSectionHeader(context, 'Nuestra Ubicación'),
          _buildLocationMap(context, theme, primaryColor), // <-- Pasa el tema
          const SizedBox(height: 50),
        ],
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context, ThemeData theme, Color primaryColor) {
    const String companyName = "JLC Tecnología";
    
    // --- ADAPTADO: Colores del Tema ---
    final Color heroBgColor = theme.colorScheme.secondaryContainer;
    final Color shadowColor = theme.shadowColor.withOpacity(0.1);
    final Color primaryDarkColor = theme.colorScheme.primary; // Usamos el primary del tema

    return Container(
      decoration: BoxDecoration(
        color: heroBgColor,
        gradient: LinearGradient(
          colors: [heroBgColor, heroBgColor.withOpacity(0.5)], 
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            blurRadius: 20, 
            offset: const Offset(0, 10),
          ),
        ],
      ),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 60.0, horizontal: 20.0),
      child: Center(
        child: SizedBox(
          width: 800, 
          child: Column(
            children: [
              Icon(Icons.devices_other, size: 85, color: primaryDarkColor),
              const SizedBox(height: 15),
              Text(
                companyName,
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.w900,
                  color: primaryDarkColor,
                  letterSpacing: 2.0, 
                  shadows: [
                    Shadow(color: shadowColor, blurRadius: 5, offset: const Offset(2, 2))
                  ]
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: 700,
                child: Text(
                  _slogan,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    color: primaryColor,
                    fontWeight: FontWeight.w600, 
                    fontStyle: FontStyle.italic,
                    height: 1.3,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              _buildCtaButton(context, theme, primaryDarkColor),
              const SizedBox(height: 30),
              SizedBox(
                width: 700, 
                child: Text(
                  "En JLC Tecnología somos tu socio de confianza en el mundo digital. Desde los últimos smartphones y accesorios, hasta soluciones tecnológicas prácticas, nuestra misión es acercar la innovación a tus manos.",
                  textAlign: TextAlign.center,
                  // --- ADAPTADO: Color del Tema ---
                  style: TextStyle(fontSize: 17, color: theme.colorScheme.onSurfaceVariant, height: 1.4),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCtaButton(BuildContext context, ThemeData theme, Color primaryDarkColor) {
    // --- ADAPTADO: Color del Tema ---
    final Color primaryLightColor = theme.colorScheme.primary.withOpacity(0.7);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          colors: [primaryDarkColor, primaryLightColor],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withOpacity(0.5),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: () {
          // Lógica futura: navegar a la pantalla de servicios
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Navegando a la sección de Servicios...')),
            
          );
        },
        icon: const Icon(Icons.arrow_forward_rounded, size: 24),
        label: const Text('Explora Nuestros Servicios'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent, 
          shadowColor: Colors.transparent,
          // --- ADAPTADO: Color del Tema ---
          foregroundColor: theme.colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildMissionVisionTabs(BuildContext context, ThemeData theme, Color primaryColor) {
    // --- ADAPTADO: Color del Tema ---
    final Color primaryDarkColor = theme.colorScheme.primary; // Reusamos primary

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Center(
        child: SizedBox(
          width: 800, 
          child: DefaultTabController(
            length: 2,
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    // --- ADAPTADO: Color del Tema ---
                    color: theme.colorScheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: TabBar(
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicator: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: primaryColor,
                    ),
                    // --- ADAPTADO: Color del Tema ---
                    labelColor: theme.colorScheme.onPrimary,
                    unselectedLabelColor: theme.colorScheme.onSurfaceVariant,
                    tabs: const [
                      Tab(text: 'Misión', icon: Icon(Icons.flag_circle)),
                      Tab(text: 'Visión', icon: Icon(Icons.remove_red_eye)),
                    ],
                  ),
                ),
                SizedBox(
                  height: 250, 
                  child: TabBarView(
                    children: [
                      _buildTabContent(context, theme,
                        "Ser la principal fuente de tecnología y accesorios de alta calidad en la región, ofreciendo productos innovadores y un servicio al cliente excepcional que supere las expectativas, fomentando la conectividad y la satisfacción.",
                      ),
                      _buildTabContent(context, theme,
                        "Expandir nuestra huella tecnológica, siendo reconocidos a nivel nacional como líderes en la distribución de soluciones móviles y digitales, adaptándonos continuamente a las tendencias del mercado para mantener a nuestros clientes a la vanguardia.",
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent(BuildContext context, ThemeData theme, String content) {
    return Padding(
      padding: const EdgeInsets.only(top: 20.0),
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        // La tarjeta ya se adapta al tema
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Center(
            child: Text(
              content,
              textAlign: TextAlign.center,
              // --- ADAPTADO: Color del Tema ---
              style: TextStyle(fontSize: 16, color: theme.colorScheme.onSurfaceVariant, height: 1.5),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContactInfo(BuildContext context, ThemeData theme, Color primaryColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Center(
        child: SizedBox(
          width: 800, 
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ContactInfoCard(
                icon: Icons.location_on, 
                label: "Dirección Física:", 
                value: "Naranjito, Av. 5 de octubre y Pichincha",
                iconColor: Colors.red.shade700,
                // Hacemos que la dirección también sea clickeable
                onTap: () => _launchUrl(context, locationUrl), 
              ),
              ContactInfoCard(
                icon: Icons.phone, 
                label: "Teléfono y WhatsApp:", 
                value: "+593 993 644 934", 
                iconColor: Colors.green.shade600,
                onTap: () => _launchUrl(context, 'tel:+593993644934'), 
              ),
              ContactInfoCard(
                icon: Icons.email, 
                label: "Correo Electrónico:", 
                value: "mofetahediondaxd@gmail.com",
                iconColor: primaryColor,
                onTap: () => _launchUrl(context, 'mailto:mofetahediondaxd@gmail.com'),
              ),
              ContactInfoCard(
                icon: Icons.schedule, 
                label: "Horario de Atención:", 
                value: _getGeneralSchedule(), 
                iconColor: Colors.orange.shade800,
                onTap: null, // No es clickeable
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGET DEL MAPA (CON FLUTTER MAP) ---
  Widget _buildLocationMap(BuildContext context, ThemeData theme, Color primaryColor) {
    final bool isDarkMode = theme.brightness == Brightness.dark;

    // --- LÓGICA CORREGIDA AQUÍ ---
    // Definimos la URL Y los subdominios correctos según el tema
    final String tileUrl;
    final List<String> subdomains;

    if (isDarkMode) {
      // El mapa oscuro de CARTO SÍ usa subdominios '{s}'
      tileUrl = 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';
      subdomains = [];
    } else {
      // El mapa claro de OSM NO usa subdominios '{s}'
      tileUrl = 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';
      subdomains = []; // Lista vacía
    }
    // --- FIN DE LA CORRECCIÓN ---

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Center(
        child: SizedBox(
          width: 800, 
          child: Card(
            elevation: 10,
            clipBehavior: Clip.antiAlias, // Para redondear el mapa
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Column(
              children: [
                SizedBox(
                  height: 300, // Altura del mapa
                  width: double.infinity,
                  child: FlutterMap(
                    options: MapOptions(
                      initialCenter: _jlcLocation, 
                      initialZoom: 16.0,
                      keepAlive: true,
                    ),
                    children: [
                      // Capa del mapa (claro u oscuro)
                      TileLayer(
                        urlTemplate: tileUrl, // URL correcta
                        // --- CORRECCIÓN ---
                        subdomains: subdomains, // Subdominios correctos
                        userAgentPackageName: 'com.jlctech.app',
                        tileProvider: CancellableNetworkTileProvider(),
                        retinaMode: RetinaMode.isHighDensity(context),
                      ),
                      // Capa del marcador
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: _jlcLocation,
                            width: 80.0,
                            height: 80.0,
                            child: Tooltip(
                              message: 'JLC Tecnología\nAv. 5 de octubre y Pichincha',
                              child: Icon(
                                Icons.location_pin,
                                color: Colors.red.shade700,
                                size: 45.0,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: ElevatedButton.icon(
                    onPressed: () => _launchUrl(context, locationUrl), 
                    icon: const Icon(Icons.pin_drop),
                    label: const Text('Ver Dirección en Google Maps'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: theme.colorScheme.onPrimary,
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}