import 'package:flutter/material.dart';
import 'package:theme/core/theme/theme_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ThemeControllerProvider.of(context);
    final isDark = controller.mode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SwitchListTile(
              title: const Text('Modo oscuro'),
              value: isDark,
              onChanged: (v) => controller.toggle(v),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pushNamed('/login'),
              child: const Text('Ir a Login'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pushNamed('/register'),
              child: const Text('Ir a Registro'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pushNamed('/config'),
              child: const Text('Ir a Configuración (tema local)'),
            ),
          ],
        ),
      ),
    );
  }
}
