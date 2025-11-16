import 'dart:io';

void main() {
  stdout.write("Entrer votre age : ");

  try {
    String input = stdin.readLineSync()!;
    int age = int.parse(input);

    print("Votre age : $age");
  } on FormatException {

    print("Format invalide");
  }
}
