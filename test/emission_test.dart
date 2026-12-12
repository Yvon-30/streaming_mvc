import 'package:test/test.dart';
import 'package:streaming_mvc/models/emission.dart';

void main() {
  group("Test de la classe Emission", () {
    test("génère le bon nombre de diffusions", () {
      final emission = Emission(
        id: "1",
        nom: "Test",
        chaine: "Radio Test",
        imageUrl: "test.jpg",
      );

      final diffusions = emission.genererDiffusionsAleatoires(5);
      expect(diffusions.length, equals(5));
    });
  });
}
