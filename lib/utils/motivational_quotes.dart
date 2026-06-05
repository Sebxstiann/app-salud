import 'dart:math';

class MotivationalQuotes {

  static final List<String> quotes = [

    "Cada día limpio es una victoria.",

    "Tu recuperación vale más que cualquier recaída.",

    "Hoy elegiste avanzar.",

    "La disciplina construye libertad.",

    "Tu futuro te agradecerá este esfuerzo.",

    "Un día a la vez.",

    "La fuerza está en seguir adelante.",

    "No se trata de ser perfecto, sino constante.",

    "La mejor inversión es tu salud.",

    "Hoy también elegiste cuidarte."
  ];

  static String getRandomQuote() {

    final random = Random();

    return quotes[random.nextInt(quotes.length)];
  }
}