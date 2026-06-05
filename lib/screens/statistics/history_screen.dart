import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/user_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({
    super.key,
  });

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

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Historial de Recuperación',
        ),
      ),

      body: ListView.builder(
        padding:
            const EdgeInsets.all(
          16,
        ),

        itemCount:
            profile.addictions.length,

        itemBuilder:
            (context, index) {

          final addiction =
              profile.addictions[index];

          int bestRecord = 0;

          if (addiction.history
              .isNotEmpty) {

            bestRecord =
                addiction.history
                    .map(
                      (e) =>
                          e.totalDays,
                    )
                    .reduce(
                      (a, b) =>
                          a > b
                              ? a
                              : b,
                    );
          }

          return Card(
            margin:
                const EdgeInsets.only(
              bottom: 16,
            ),

            child: ExpansionTile(
              title: Text(
                addiction.name,
              ),

              subtitle: Text(
                'Recaídas: ${addiction.history.length}',
              ),

              children: [

                Padding(
                  padding:
                      const EdgeInsets.all(
                    16,
                  ),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      Text(
                        'Récord: $bestRecord días',
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      const Text(
                        'Historial:',
                        style:
                            TextStyle(
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 8,
                      ),

                      if (addiction
                          .history
                          .isEmpty)

                        const Text(
                          'Sin recaídas registradas.',
                        )

                      else

                        ...addiction
                            .history
                            .reversed
                            .map(
                              (record) =>
                                  ListTile(
                                leading:
                                    const Icon(
                                  Icons.history,
                                ),

                                title: Text(
                                  '${record.totalDays} días',
                                ),

                                subtitle:
                                    Text(
                                  '${record.startDate.day}/${record.startDate.month}/${record.startDate.year}'
                                  ' → '
                                  '${record.endDate.day}/${record.endDate.month}/${record.endDate.year}',
                                ),
                              ),
                            ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}