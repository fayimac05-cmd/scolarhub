import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _matriculeController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _selectedFiliere;
  String? _selectedNiveau;

  final List<String> _filieres = ['Informatique', 'Gestion', 'Réseaux et Télécoms', 'Comptabilité', 'Marketing'];
  final List<String> _niveaux = ['Licence 1', 'Licence 2', 'Licence 3', 'Master 1', 'Master 2'];

  void _signup() {
    if (_formKey.currentState!.validate()) {
      if (_selectedFiliere == null || _selectedNiveau == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Veuillez sélectionner une filière et un niveau'), backgroundColor: AppColors.error),
        );
        return;
      }
      // Logique d'inscription ici, puis redirection
       ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Inscription réussie !'), backgroundColor: AppColors.accent),
        );
      Navigator.pop(context); // Retour à Login
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inscription'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Créez votre compte',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 24),
              ),
              const SizedBox(height: 8),
              Text(
                'Sélectionnez votre rôle et complétez vos infos',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Nom & Prénom', prefixIcon: Icon(Icons.person)),
                validator: (value) => value!.isEmpty ? 'Requis' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _matriculeController,
                decoration: const InputDecoration(
                  labelText: 'Matricule', 
                  prefixIcon: Icon(Icons.badge),
                  helperText: 'Ex: ETU001, PROF001, ADM001'
                ),
                validator: (value) => value!.isEmpty ? 'Requis' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(labelText: 'Numéro de téléphone', prefixIcon: Icon(Icons.phone)),
                keyboardType: TextInputType.phone,
                validator: (value) => value!.isEmpty ? 'Requis' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedFiliere,
                decoration: const InputDecoration(labelText: 'Filière', prefixIcon: Icon(Icons.menu_book)),
                items: _filieres.map((filiere) => DropdownMenuItem(value: filiere, child: Text(filiere))).toList(),
                onChanged: (val) => setState(() => _selectedFiliere = val),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedNiveau,
                decoration: const InputDecoration(labelText: 'Niveau', prefixIcon: Icon(Icons.school)),
                items: _niveaux.map((niveau) => DropdownMenuItem(value: niveau, child: Text(niveau))).toList(),
                onChanged: (val) => setState(() => _selectedNiveau = val),
              ),
               const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Mot de passe', prefixIcon: Icon(Icons.lock)),
                validator: (value) => value!.isEmpty ? 'Requis' : null,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _signup,
                child: const Text('CRÉER UN COMPTE', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
