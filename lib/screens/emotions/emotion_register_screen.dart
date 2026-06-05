import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/emotion_record.dart';
import '../../providers/emotion_provider.dart';
import '../../utils/constants.dart';

class EmotionRegisterScreen
    extends StatefulWidget {

  const EmotionRegisterScreen({
    super.key,
  });

  @override
  State<EmotionRegisterScreen>
      createState() =>
          _EmotionRegisterScreenState();
}

class _EmotionRegisterScreenState
    extends State<
        EmotionRegisterScreen> {

  String? selectedEmotion;

  final noteController =
      TextEditingController();

  Future<void> saveEmotion() async {

    if (selectedEmotion == null) {

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        const SnackBar(
          content: Text(
            'Selecciona una emoción',
          ),
        ),
      );

      return;
    }

    final emotion =
        EmotionRecord(
      date: DateTime.now(),
      emotion:
          selectedEmotion!,
      note:
          noteController.text,
    );

    await Provider.of<
            EmotionProvider>(
      context,
      listen: false,
    ).addEmotion(
      emotion,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      const SnackBar(
        content: Text(
          'Emoción guardada correctamente',
        ),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    final provider =
        Provider.of<
            EmotionProvider>(
      context,
    );

    if (provider
        .hasEmotionToday()) {

      return Scaffold(
        appBar: AppBar(
          title: const Text(
            'Registro Emocional',
          ),
        ),
        body: const Center(
          child: Padding(
            padding:
                EdgeInsets.all(
              20,
            ),
            child: Text(
              'Ya registraste una emoción hoy.',
              textAlign:
                  TextAlign.center,
              style: TextStyle(
                fontSize: 18,
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Registro Emocional',
        ),
      ),

      body: SingleChildScrollView(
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
              '¿Cómo te sientes hoy?',
              style: TextStyle(
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children:
                  AppConstants
                      .emotions
                      .map(
                (emotion) {

                  return ChoiceChip(
                    label: Text(
                      emotion,
                    ),

                    selected:
                        selectedEmotion ==
                            emotion,

                    onSelected:
                        (_) {

                      setState(() {

                        selectedEmotion =
                            emotion;
                      });
                    },
                  );
                },
              ).toList(),
            ),

            const SizedBox(
              height: 30,
            ),

            TextField(
              controller:
                  noteController,
              maxLines: 5,

              decoration:
                  const InputDecoration(
                labelText:
                    'Nota opcional',

                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            SizedBox(
              width:
                  double.infinity,

              child:
                  FilledButton(
                onPressed:
                    saveEmotion,

                child:
                    const Text(
                  'Guardar',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}