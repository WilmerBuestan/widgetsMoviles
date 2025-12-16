import 'package:flutter/material.dart';
import 'package:home_widget/home_widget.dart'; // Librería clave
import '../models/match_model.dart';
import '../services/match_service.dart';

class MatchProvider with ChangeNotifier {
  final MatchService _service = MatchService();

  MatchModel? currentMatch;
  bool isLoading = false;

  // Método principal: Carga datos y actualiza el Widget
  Future<void> loadMatchData() async {
    isLoading = true;
    notifyListeners(); // Avisamos a la app que estamos cargando

    try {
      // 1. Obtenemos el partido (de la simulación)
      currentMatch = await _service.getUpcomingMatch();

      if (currentMatch != null) {
        // 2. ENVIAR DATOS AL WIDGET DE ANDROID
        // Guardamos el título (Equipos)
        await HomeWidget.saveWidgetData<String>(
            'title_text',
            '${currentMatch!.homeTeam} vs ${currentMatch!.awayTeam}'
        );

        // Guardamos el contenido (Cuotas)
        await HomeWidget.saveWidgetData<String>(
            'content_text',
            'Gana Local: ${currentMatch!.homeOdds} | Visita: ${currentMatch!.awayOdds}'
        );

        // 3. Forzamos la actualización del Widget en la pantalla de inicio
        await HomeWidget.updateWidget(
          name: 'MatchWidgetProvider', // Este nombre debe coincidir con el archivo Kotlin que haremos luego
        );
      }

    } catch (e) {
      print("Error cargando partido: $e");
    } finally {
      isLoading = false;
      notifyListeners(); // Avisamos que terminamos
    }
  }
}