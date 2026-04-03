import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';

class ProgrammeTab extends StatelessWidget {
  const ProgrammeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> schedule = [
      {'day': 'Lundi', 'courses': ['08:00 - 10:00 | Algorithmique (Amphi A)', '10:15 - 12:15 | Mathématiques Discrètes (Salle 102)']},
      {'day': 'Mardi', 'courses': ['09:00 - 12:00 | Développement Web (Labo 1)']},
      {'day': 'Mercredi', 'courses': ['08:00 - 10:00 | Anglais (Salle 203)', '14:00 - 17:00 | Base de Données (Labo 2)']},
      {'day': 'Jeudi', 'courses': ['Libre']},
      {'day': 'Vendredi', 'courses': ['10:00 - 12:00 | Droit de l\'informatique (Amphi B)', '14:00 - 16:00 | Réseaux (Salle 105)']},
    ];

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          color: AppColors.primary.withOpacity(0.1),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Semaine du 05 au 11 Nov', style: TextStyle(fontWeight: FontWeight.bold)),
              Icon(Icons.calendar_month, color: AppColors.primary),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: schedule.length,
            itemBuilder: (context, index) {
              final daySchedule = schedule[index];
              final day = daySchedule['day'];
              final courses = daySchedule['courses'] as List<String>;

              return ExpansionTile(
                title: Text(day, style: const TextStyle(fontWeight: FontWeight.bold)),
                initiallyExpanded: index == 0,
                children: courses.map((course) => ListTile(
                  leading: const Icon(Icons.schedule, color: AppColors.secondary),
                  title: Text(course),
                )).toList(),
              );
            },
          ),
        ),
      ],
    );
  }
}
