import 'package:flutter/material.dart';
import '../../../../core/presentation/widgets/campus_info_slider.dart';
import '../../../../core/theme/app_colors.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Espace Administrateur'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),
            const CampusInfoSlider(),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                children: [
            _buildAdminCard(
              context,
              icon: Icons.schedule_send,
              title: 'Envoyer un programme',
              onTap: () {
                // TODO: Navigate to empty page
                _showEmptyPageDialog(context, 'Envoyer un programme');
              },
            ),
            _buildAdminCard(
              context,
              icon: Icons.campaign,
              title: 'Envoyer une information',
              onTap: () {
                // TODO: Navigate to empty page
                _showEmptyPageDialog(context, 'Envoyer une information');
              },
            ),
            _buildAdminCard(
              context,
              icon: Icons.meeting_room,
              title: 'Salles de cours disponibles',
              onTap: () {
                // TODO: Navigate to empty page
                _showEmptyPageDialog(context, 'Salles de cours disponibles');
              },
            ),
            _buildAdminCard(
              context,
              icon: Icons.play_lesson,
              title: 'Cours actuels',
              onTap: () {
                // TODO: Navigate to empty page
                _showEmptyPageDialog(context, 'Cours actuels');
              },
            ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildAdminCard(BuildContext context, {required IconData icon, required String title, required VoidCallback onTap}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: AppColors.secondary,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 36, color: AppColors.primary),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEmptyPageDialog(BuildContext context, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title: Text(title)),
          body: Center(
            child: Text('Page : $title\n(Contenu à venir)', textAlign: TextAlign.center),
          ),
        ),
      ),
    );
  }
}
