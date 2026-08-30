import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';


class   DrawerPerso extends StatelessWidget {

const DrawerPerso({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text('Menu de navigation'),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Accueil'),
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/page-accueil',
                (route) => false,
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.shop),
            title: const Text('Boutique'),
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/page-boutique',
                (route) => false,
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Paramètres'),
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/page-parametres',
                (route) => false,
              );
            },
          ),
          
        ],
      ),
    );
  }




}