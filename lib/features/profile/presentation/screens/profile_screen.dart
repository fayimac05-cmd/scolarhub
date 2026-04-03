import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Profil'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.primary,
              child: Icon(Icons.person, size: 50, color: AppColors.white),
            ),
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text(
              'Ouedraogo Ali',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          const Center(
            child: Text(
              'Matricule: ETU001',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          const Center(
            child: Text(
              'Filière: Informatique - Licence 2',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          const SizedBox(height: 32),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.phone, color: AppColors.secondary),
            title: const Text('Numéro de téléphone'),
            subtitle: const Text('+226 70 00 00 00'),
            trailing: const Icon(Icons.edit, size: 20),
            onTap: () {
              // Edit phone
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings, color: AppColors.secondary),
            title: const Text('Paramètres'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.help, color: AppColors.secondary),
            title: const Text('Aide et Support'),
            onTap: () {},
          ),
          const Divider(),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.white,
              foregroundColor: AppColors.error,
              side: const BorderSide(color: AppColors.error),
            ),
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
            },
            icon: const Icon(Icons.logout),
            label: const Text('SE DÉCONNECTER'),
          ),
        ],
      ),
    );
  }
}
