class MatchModel {
  final String id;
  final String homeTeam;    // Equipo Local (Ej: LDU)
  final String awayTeam;    // Equipo Visitante (Ej: Barcelona SC)
  final double homeOdds;    // Cuota si gana Local (Ej: 2.50)
  final double awayOdds;    // Cuota si gana Visitante
  final DateTime date;      // Fecha y hora del partido

  MatchModel({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeOdds,
    required this.awayOdds,
    required this.date,
  });

  // Factory para convertir el JSON que viene de internet en un objeto Dart
  factory MatchModel.fromJson(Map<String, dynamic> json) {
    return MatchModel(
      id: json['id'] ?? '0',
      homeTeam: json['home_team'] ?? 'Equipo A',
      awayTeam: json['away_team'] ?? 'Equipo B',
      // Nos aseguramos de que sea un double, incluso si la API manda un int
      homeOdds: (json['home_odds'] ?? 1.0).toDouble(),
      awayOdds: (json['away_odds'] ?? 1.0).toDouble(),
      date: DateTime.parse(json['commence_time'] ?? DateTime.now().toString()),
    );
  }

  // Método para convertir nuestro objeto a texto (útil para guardarlo en el Widget después)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'home_team': homeTeam,
      'away_team': awayTeam,
      'home_odds': homeOdds,
      'away_odds': awayOdds,
      'commence_time': date.toIso8601String(),
    };
  }
}