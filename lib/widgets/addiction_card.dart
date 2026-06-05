import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/addiction.dart';
import '../providers/user_provider.dart';

class AddictionCard extends StatelessWidget {
  final Addiction addiction;

  const AddictionCard({
    super.key,
    required this.addiction,
  });

  String getSobrietyTime() {
    final now = DateTime.now();

    int totalDays =
        now.difference(addiction.sobrietyStartDate).inDays;

    int years = totalDays ~/ 365;

    totalDays %= 365;

    int months = totalDays ~/ 30;

    totalDays %= 30;

    if (years > 0) {
      return "$years años $months meses";
    }

    if (months > 0) {
      return "$months meses $totalDays días";
    }

    return "$totalDays días";
  }

  int getCurrentDays() {
    return DateTime.now()
        .difference(
          addiction.sobrietyStartDate,
        )
        .inDays;
  }

  Future<void> showResetDialog(
    BuildContext context,
  ) async {
    final confirmed =
        await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Recaída registrada',
          ),
          content: Text(
            '¿Deseas reiniciar la racha de "${addiction.name}"?\n\n'
            'La racha actual se guardará en tu historial.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  false,
                );
              },
              child: const Text(
                'Cancelar',
              ),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  true,
                );
              },
              child: const Text(
                'Confirmar',
              ),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      await Provider.of<UserProvider>(
        context,
        listen: false,
      ).resetSobriety(
        addiction.name,
      );
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final provider =
        Provider.of<UserProvider>(
      context,
    );

    final bestRecord =
        provider.getBestRecord(
      addiction,
    );

    final relapseCount =
        provider.getRelapseCount(
      addiction,
    );

    return Card(
      margin:
          const EdgeInsets.symmetric(
        vertical: 8,
      ),
      child: Padding(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              addiction.name,
              style:
                  const TextStyle(
                fontSize: 20,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 12,
            ),

            Text(
              "Tiempo actual: ${getSobrietyTime()}",
            ),

            Text(
              "Récord: $bestRecord días",
            ),

            Text(
              "Recaídas: $relapseCount",
            ),

            const SizedBox(
              height: 16,
            ),

            SizedBox(
              width:
                  double.infinity,
              child:
                  OutlinedButton.icon(
                icon: const Icon(
                  Icons.restart_alt,
                ),
                label: const Text(
                  'Reiniciar racha',
                ),
                onPressed: () =>
                    showResetDialog(
                  context,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}