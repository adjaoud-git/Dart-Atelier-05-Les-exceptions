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
    print("Fin ");
  }
}
