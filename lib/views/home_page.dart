import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/emission_controller.dart';
import 'carte_emission.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<EmissionController>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Mes émissions')),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: controller.emissions.length,
        itemBuilder: (context, index) {
          final emission = controller.emissions[index];
          return CarteEmission(
            emission: emission,
            onTap: () {
              controller.selectionnerEmission(emission);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailPage(emission: emission)),
              );
            },
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
