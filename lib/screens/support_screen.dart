import 'package:flutter/material.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color secondaryColor = Theme.of(context).colorScheme.secondary;

    // Se elimina el Scaffold y el AppBar. Se retorna solo el body.
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '¿Necesitas Ayuda?',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 10),
          Text(
            'Estamos aquí para asistirte con cualquier duda sobre tus productos o pedidos.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const Divider(height: 30),

          _buildSupportOption(
            context,
            icon: Icons.chat,
            title: 'Chat en Vivo',
            subtitle: 'Respuesta inmediata. Horario: 9am - 6pm (GMT-5).',
            color: secondaryColor,
            onTap: () {
              // Lógica para abrir un chat
            },
          ),
          _buildSupportOption(
            context,
            icon: Icons.email,
            title: 'Enviar un Email',
            subtitle: 'Te responderemos en menos de 24 horas.',
            color: Theme.of(context).colorScheme.primary,
            onTap: () {
              // Lógica para enviar un email
            },
          ),
          _buildSupportOption(
            context,
            icon: Icons.help_outline,
            title: 'Preguntas Frecuentes (FAQ)',
            subtitle: 'Encuentra soluciones a problemas comunes.',
            color: Colors.grey.shade600,
            onTap: () {
              // Lógica para ir a la sección de FAQ
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSupportOption(BuildContext context, {required IconData icon, required String title, required String subtitle, required Color color, required VoidCallback onTap}) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        leading: Icon(icon, size: 30, color: color),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}