import 'package:app_gestion_detenus/views_models/auth_view_model.dart';
import 'package:flutter/material.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final AuthViewModel _authViewModel = AuthViewModel();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Authentification'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Connexion'),
            Tab(text: 'Inscription'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildSignInTab(),
          _buildSignUpTab(),
        ],
      ),
    );
  }

  Widget _buildSignInTab() {
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            controller: emailController,
            decoration: const InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: passwordController,
            decoration: const InputDecoration(
              labelText: 'Mot de passe',
              border: OutlineInputBorder(),
            ),
            obscureText: true,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () async {
              final success = await _authViewModel.signInWithEmailAndPassword(
                emailController.text,
                passwordController.text,
              );
              if (success && mounted) {
                // AuthWrapper gérera la navigation automatiquement
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Connexion réussie')),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(_authViewModel.error ?? 'Erreur de connexion')),
                );
              }
            },
            child: const Text('Se connecter'),
          ),
          const SizedBox(height: 16),
          const Text('Ou se connecter avec:'),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: () async {
                  final success = await _authViewModel.signInWithGoogle();
                  if (success && mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Connexion Google réussie')),
                    );
                  } else if (_authViewModel.error != null && mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(_authViewModel.error!)),
                    );
                  }
                },
                icon: const Icon(Icons.g_mobiledata),
                label: const Text('Google'),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  // TODO: Implémenter connexion Apple
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Connexion Apple non implémentée')),
                  );
                },
                icon: const Icon(Icons.apple),
                label: const Text('Apple'),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  // TODO: Implémenter connexion téléphone
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Connexion téléphone non implémentée')),
                  );
                },
                icon: const Icon(Icons.phone),
                label: const Text('Téléphone'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSignUpTab() {
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final TextEditingController confirmPasswordController = TextEditingController();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            controller: emailController,
            decoration: const InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: passwordController,
            decoration: const InputDecoration(
              labelText: 'Mot de passe',
              border: OutlineInputBorder(),
            ),
            obscureText: true,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: confirmPasswordController,
            decoration: const InputDecoration(
              labelText: 'Confirmer le mot de passe',
              border: OutlineInputBorder(),
            ),
            obscureText: true,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () async {
              if (passwordController.text != confirmPasswordController.text) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Les mots de passe ne correspondent pas')),
                );
                return;
              }
              final success = await _authViewModel.createUserWithEmailAndPassword(
                emailController.text,
                passwordController.text,
              );
              if (success && mounted) {
                // AuthWrapper gérera la navigation automatiquement
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Inscription réussie')),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(_authViewModel.error ?? 'Erreur d\'inscription')),
                );
              }
            },
            child: const Text('S\'inscrire'),
          ),
        ],
      ),
    );
  }
}