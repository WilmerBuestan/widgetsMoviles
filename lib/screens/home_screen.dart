import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/match_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();
    // Cargar datos automáticamente al abrir la app
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<MatchProvider>(context, listen: false).loadMatchData();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Usamos 'Consumer' para escuchar cambios en el Provider
    return Consumer<MatchProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Mashibet V2 - Panel'),
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
          ),
          body: Center(
            child: provider.isLoading
                ? const CircularProgressIndicator() // Muestra rueda si carga
                : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Tarjeta con la información del partido
                Card(
                  margin: const EdgeInsets.all(20),
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Text(
                          provider.currentMatch?.homeTeam ?? "Esperando...",
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const Text("VS", style: TextStyle(color: Colors.red)),
                        Text(
                          provider.currentMatch?.awayTeam ?? "Esperando...",
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const Divider(),
                        Text("Cuotas: L ${provider.currentMatch?.homeOdds} - V ${provider.currentMatch?.awayOdds}"),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () {
                    // Al presionar, recargamos datos y actualizamos el widget
                    provider.loadMatchData();
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text("Actualizar Widget y Datos"),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}