import '../models/match_model.dart';

class MatchService {

  // Función para obtener el partido destacado
  Future<MatchModel> getUpcomingMatch() async {
    // 1. Simulación de "espera de internet" (1 segundo)
    await Future.delayed(const Duration(seconds: 1));

    // 2. Retornamos datos de prueba (EMULACIÓN)
    // Aquí es donde en el futuro pondremos el código 'http.get(...)'
    return MatchModel(
      id: '101',
      homeTeam: 'LDU Quito',
      awayTeam: 'Barcelona SC',
      homeOdds: 2.15, // Paga 2.15 si gana LDU
      awayOdds: 3.40, // Paga 3.40 si gana Barcelona
      date: DateTime.now().add(const Duration(hours: 5)), // El partido es en 5 horas
    );
  }
}