import 'dart:io';

void main() {
  stdout.write("Entrer votre age : ");

  try {
    String input = stdin.readLineSync()!;
    int age = int.parse(input);

    print("Votre âge est : $age");
  } on FormatException {
    print("Format invalide ");
  } finally {
    // Étape 4 : exécuté dans tous les cas
    print("Fin ");
  }
}
