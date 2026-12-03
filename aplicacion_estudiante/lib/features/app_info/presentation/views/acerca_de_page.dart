import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AcercaDePage extends StatefulWidget {
  const AcercaDePage({super.key});

  @override
  State<AcercaDePage> createState() => _AcercaDePageState();
}

class _AcercaDePageState extends State<AcercaDePage> {
  late final Future<PackageInfo> _packageInfo = PackageInfo.fromPlatform();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acerca de')),
      body: FutureBuilder<PackageInfo>(
        future: _packageInfo,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Text('No se pudo leer la versión de la aplicación.'),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final info = snapshot.data!;
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.all(24),
                children: [
                  const Icon(Icons.verified_outlined, size: 72),
                  const SizedBox(height: 16),
                  Text(
                    'Ingreso UPT',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 24),
                  ListTile(
                    leading: const Icon(Icons.sell_outlined),
                    title: const Text('Versión'),
                    subtitle: Text(info.version),
                  ),
                  ListTile(
                    leading: const Icon(Icons.numbers),
                    title: const Text('Número de compilación'),
                    subtitle: Text(info.buildNumber),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
