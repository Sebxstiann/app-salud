import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../providers/emotion_provider.dart';

class EmotionCalendarScreen
    extends StatefulWidget {

  const EmotionCalendarScreen({
    super.key,
  });

  @override
  State<EmotionCalendarScreen>
      createState() =>
          _EmotionCalendarScreenState();
}

class _EmotionCalendarScreenState
    extends State<EmotionCalendarScreen> {

  DateTime focusedDay =
      DateTime.now();

  DateTime selectedDay =
      DateTime.now();

  @override
  Widget build(BuildContext context) {

    final provider =
        Provider.of<EmotionProvider>(
      context,
    );

    final emotion =
        provider.getEmotionForDay(
      selectedDay,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Calendario Emocional',
        ),
      ),
      body: Column(
        children: [

          TableCalendar(
            firstDay:
                DateTime(2020),
            lastDay:
                DateTime(2050),
            focusedDay:
                focusedDay,

            selectedDayPredicate:
                (day) =>
                    isSameDay(
              selectedDay,
              day,
            ),

            onDaySelected:
                (
              selected,
              focused,
            ) {

              setState(() {

                selectedDay =
                    selected;

                focusedDay =
                    focused;
              });
            },
          ),

          const SizedBox(height: 20),

          if (emotion != null)
            Padding(
              padding:
                  const EdgeInsets
                      .all(16),
              child: Card(
                child: Padding(
                  padding:
                      const EdgeInsets
                          .all(16),
                  child: Column(
                    children: [

                      Text(
                        emotion
                            .emotion,
                        style:
                            const TextStyle(
                          fontSize:
                              24,
                        ),
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      Text(
                        emotion.note
                                .isEmpty
                            ? 'Sin nota'
                            : emotion.note,
                      ),
                    ],
                  ),
                ),
              ),
            )
          else
            const Padding(
              padding:
                  EdgeInsets.all(
                16,
              ),
              child: Text(
                'No existe registro para este día',
              ),
            ),
        ],
      ),
    );
  }
}