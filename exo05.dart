import 'dart:io';

class NombreNegatifException implements Exception {
  final String message;
  NombreNegatifException(this.message);

  @override
  String toString() => "NombreNegatifExcpt: $message";
}

void main() {
  stdout.write("Entrez un nombre : ");

  try {
    String input = stdin.readLineSync()!;
    int nombre = int.parse(input);
    if (nombre < 0) {
      throw NombreNegatifException("Le nombre ne peut pas être négatif");
    }

    print("Le carree est : ${nombre * nombre}");
  } on NombreNegatifException catch (e) {
    print("Erreur : $e");
  } on FormatException {
    print("Format invalide ");
  } finally {
    print("Fin ");
  }
}
