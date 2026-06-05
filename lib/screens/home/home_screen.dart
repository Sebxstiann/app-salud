import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/user_provider.dart';

import '../../widgets/addiction_card.dart';
import '../../widgets/quote_card.dart';

import '../../utils/motivational_quotes.dart';

import '../emotions/emotion_register_screen.dart';
import '../emotions/emotion_calendar_screen.dart';
import '../statistics/history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  late String randomQuote;

  @override
  void initState() {
    super.initState();

    randomQuote =
        MotivationalQuotes.getRandomQuote();
  }

  double calculateBMI(
    double weight,
    double heightCm,
  ) {
    final heightM =
        heightCm / 100;

    return weight /
        (heightM * heightM);
  }

  String getBMIStatus(
    double bmi,
  ) {

    if (bmi < 18.5) {
      return "Bajo peso";
    }

    if (bmi < 25) {
      return "Peso normal";
    }

    if (bmi < 30) {
      return "Sobrepeso";
    }

    return "Obesidad";
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    final profile =
        Provider.of<UserProvider>(
      context,
    ).profile;

    if (profile == null) {
      return const Scaffold(
        body: Center(
          child:
              CircularProgressIndicator(),
        ),
      );
    }

    final bmi =
        calculateBMI(
      profile.weight,
      profile.height,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mi Recuperación',
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Text(
              'Hola ${profile.fullName}',
              style:
                  const TextStyle(
                fontSize: 26,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(
                  16,
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    const Text(
                      'Información Personal',
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      'Edad: ${profile.age} años',
                    ),

                    Text(
                      'Peso: ${profile.weight} kg',
                    ),

                    Text(
                      'Estatura: ${profile.height} cm',
                    ),

                    const SizedBox(
                      height: 8,
                    ),

                    Text(
                      'IMC: ${bmi.toStringAsFixed(1)}',
                    ),

                    Text(
                      'Estado: ${getBMIStatus(bmi)}',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 12,
            ),

            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(
                  16,
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    const Text(
                      'Enfermedades',
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    if (profile
                        .diseases
                        .isEmpty)

                      const Text(
                        'No se registran enfermedades.',
                      )

                    else

                      ...profile
                          .diseases
                          .map(
                            (disease) =>
                                Padding(
                              padding:
                                  const EdgeInsets.only(
                                bottom: 4,
                              ),
                              child: Text(
                                '• $disease',
                              ),
                            ),
                          ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            const Text(
              'Tiempo sin consumir',
              style: TextStyle(
                fontSize: 20,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            ...profile.addictions.map(
              (addiction) =>
                  AddictionCard(
                addiction:
                    addiction,
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            SizedBox(
              width:
                  double.infinity,
              child:
                  FilledButton.icon(
                icon: const Icon(
                  Icons.mood,
                ),
                label: const Text(
                  'Registrar emoción',
                ),
                onPressed: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const EmotionRegisterScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            SizedBox(
              width:
                  double.infinity,
              child:
                  OutlinedButton.icon(
                icon: const Icon(
                  Icons.calendar_month,
                ),
                label: const Text(
                  'Calendario emocional',
                ),
                onPressed: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const EmotionCalendarScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            SizedBox(
              width:
                  double.infinity,
              child:
                  OutlinedButton.icon(
                icon: const Icon(
                  Icons.history,
                ),
                label: const Text(
                  'Historial de recuperación',
                ),
                onPressed: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const HistoryScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            SizedBox(
              width:
                  double.infinity,
              child:
                  OutlinedButton.icon(
                icon: const Icon(
                  Icons.settings,
                ),
                label: const Text(
                  'Configuración',
                ),
                onPressed: () {

                  Navigator.pushNamed(
                    context,
                    '/settings',
                  );
                },
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            QuoteCard(
              quote:
                  randomQuote,
            ),
          ],
        ),
      ),
    );
  }
}