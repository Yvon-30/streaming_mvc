import 'package:flutter/foundation.dart';
import '../models/emission.dart';

class EmissionController extends ChangeNotifier {
  List<Emission> _emissions = [];
  Emission? _emissionSelectionnee;

  List<Emission> get emissions => List.unmodifiable(_emissions);
  Emission? get emissionSelectionnee => _emissionSelectionnee;

  Future<void> chargerEmissions() async {
    await Future.delayed(const Duration(milliseconds: 300));

    _emissions = [
      Emission(
        id: '1',
        nom: 'Que des News',
        chaine: 'Radio 4',
        imageUrl: 'assets/news.jpg',
      ),
      Emission(
        id: '2',
        nom: 'Matin Info',
        chaine: 'Radio Nationale',
        imageUrl: 'assets/matin.jpg',
      ),
      Emission(
        id: '3',
        nom: 'Musique & Culture',
        chaine: 'FM 92',
        imageUrl: 'assets/musique.jpg',
      ),
    ];
    notifyListeners();
  }

  void selectionnerEmission(Emission emission) {
    _emissionSelectionnee = emission;
    notifyListeners();
  }
}
