import 'package:flutter/material.dart';
import '../../../../../core/presentation/widgets/campus_info_slider.dart';
import '../../../../../core/theme/app_colors.dart';

class FluxTab extends StatelessWidget {
  const FluxTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> messages = [
      {
        'sender': 'Administration',
        'title': 'Fermeture du campus',
        'content': 'Le campus sera fermé ce vendredi pour maintenance.',
        'time': 'Il y a 2h',
        'type': 'alert'
      },
      {
        'sender': 'Prof. Dubois',
        'title': 'Rappel de cours',
        'content': 'N\'oubliez pas le contrôle continu de demain en Mathématiques.',
        'time': 'Hier',
        'type': 'info'
      },
      {
        'sender': 'Administration',
        'title': 'Inscriptions ouvertes',
        'content': 'Les inscriptions pour le prochain semestre sont ouvertes sur le portail.',
        'time': 'Lun, 10:00',
        'type': 'info'
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: messages.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CampusInfoSlider(),
              SizedBox(height: 24),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Text('Actualités', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              SizedBox(height: 16),
            ],
          );
        }
        
        final msg = messages[index - 1];
        final isAlert = msg['type'] == 'alert';
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          isAlert ? Icons.warning_amber_rounded : Icons.info_outline,
                          color: isAlert ? AppColors.error : AppColors.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          msg['sender']!,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Text(
                      msg['time']!,
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  msg['title']!,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text(msg['content']!),
              ],
            ),
          ),
        ),
        );
      },
    );
  }
}
