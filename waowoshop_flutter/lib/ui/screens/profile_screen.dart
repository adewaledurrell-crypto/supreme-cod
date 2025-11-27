import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:waowoshop/viewmodels/auth_viewmodel.dart';
import 'package:waowoshop/ui/widgets/bottom_nav.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthViewModel>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Profil')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: auth.user == null
            ? Column(children: [Text('Non connecté'), SizedBox(height: 8), ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/login'), child: Text('Se connecter'))])
            : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Nom: ${auth.user!.name}'),
                SizedBox(height: 8),
                Text('Email: ${auth.user!.email}'),
                SizedBox(height: 12),
                ElevatedButton(onPressed: () { auth.logout(); Navigator.pushReplacementNamed(context, '/home'); }, child: Text('Se déconnecter'))
              ]),
      ),
      bottomNavigationBar: BottomNav(currentIndex: 3),
    );
  }
}
