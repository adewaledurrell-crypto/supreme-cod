import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:waowoshop/viewmodels/auth_viewmodel.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthViewModel>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Connexion')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: _email, decoration: InputDecoration(labelText: 'Email')),
          SizedBox(height: 8),
          TextField(controller: _password, decoration: InputDecoration(labelText: 'Mot de passe'), obscureText: true),
          SizedBox(height: 16),
          ElevatedButton(
              onPressed: () async {
                final ok = await auth.login(_email.text.trim(), _password.text.trim());
                if (ok) Navigator.pushReplacementNamed(context, '/home');
                else ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Email ou mot de passe invalide')));
              },
              child: Text('Se connecter')),
          TextButton(onPressed: () => Navigator.pushNamed(context, '/register'), child: Text("S'inscrire")),
        ]),
      ),
    );
  }
}
