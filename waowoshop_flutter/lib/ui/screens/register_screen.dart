import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:waowoshop/viewmodels/auth_viewmodel.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthViewModel>(context);
    return Scaffold(
      appBar: AppBar(title: Text("S'inscrire")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: _name, decoration: InputDecoration(labelText: 'Nom')),
          SizedBox(height: 8),
          TextField(controller: _email, decoration: InputDecoration(labelText: 'Email')),
          SizedBox(height: 8),
          TextField(controller: _password, decoration: InputDecoration(labelText: 'Mot de passe'), obscureText: true),
          SizedBox(height: 16),
          ElevatedButton(
              onPressed: () async {
                final ok = await auth.register(_name.text.trim(), _email.text.trim(), _password.text.trim());
                if (ok) Navigator.pushReplacementNamed(context, '/home');
                else ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Échec inscription')));
              },
              child: Text("Créer un compte")),
        ]),
      ),
    );
  }
}
