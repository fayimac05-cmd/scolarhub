import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';

class NotesTab extends StatelessWidget {
  const NotesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> modules = [
      {'name': 'Algorithmique', 'cc': 14.5, 'exam': 16.0, 'coef': 3},
      {'name': 'Mathématiques Discrètes', 'cc': 12.0, 'exam': 11.5, 'coef': 2},
      {'name': 'Développement Web', 'cc': 15.0, 'exam': 17.5, 'coef': 4},
      {'name': 'Anglais', 'cc': 16.0, 'exam': 14.0, 'coef': 1},
    ];

    double sumCoef = 0;
    double sumNotes = 0;

    for (var mod in modules) {
      double moyModule = ((mod['cc'] as double) * 0.4) + ((mod['exam'] as double) * 0.6);
      int coef = mod['coef'] as int;
      sumNotes += moyModule * coef;
      sumCoef += coef;
    }

    double moyenneGenerale = sumCoef > 0 ? sumNotes / sumCoef : 0.0;

    return Column(
      children: [
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Moyenne Générale',
                style: TextStyle(color: AppColors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                moyenneGenerale.toStringAsFixed(2),
                style: const TextStyle(color: AppColors.accent, fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: modules.length,
            itemBuilder: (context, index) {
              final mod = modules[index];
              double moyModule = ((mod['cc'] as double) * 0.4) + ((mod['exam'] as double) * 0.6);

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(mod['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Chip(
                            label: Text('Moy: ${moyModule.toStringAsFixed(2)}'),
                            backgroundColor: AppColors.accent.withOpacity(0.2),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('CC: ${mod['cc']}'),
                          Text('Examen: ${mod['exam']}'),
                          Text('Coef: ${mod['coef']}'),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
