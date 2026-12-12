import 'dart:math';

class Emission {
  final String id;
  final String nom;
  final String chaine;
  final String imageUrl;

  Emission({
    required this.id,
    required this.nom,
    required this.chaine,
    required this.imageUrl,
  });

  // LOGIQUE MÉTIER (ICI, DANS LE MODÈLE !)
  List<Diffusion> genererDiffusionsAleatoires(int nombre) {
    final liste = <Diffusion>[];
    for (var i = 0; i < nombre; i++) {
      liste.add(Diffusion(
        date: DateTime.now().subtract(Duration(days: i)),
        titre: 'Rediffusion',
        duree: Duration(minutes: 30 + Random().nextInt(60)),
      ));
    }
    return liste;
  }
}

class Diffusion {
  final DateTime date;
  final String titre;
  final Duration duree;

  Diffusion({
    required this.date,
    required this.titre,
    required this.duree,
  });

  String get dateFormatee {
    return '${date.day}/${date.month}/${date.year}';
  }
}
