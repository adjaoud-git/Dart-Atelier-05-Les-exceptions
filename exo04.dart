class MotdepasseCourtException implements Exception {
  final String message;
  MotdepasseCourtException(this.message);

  @override
  String toString() => "MotdepasseCourtexeptt: $message";
}
void verifierMotdepasse(String mp) {
  if (mp.length < 6) {
    throw MotdepasseCourtException("Le mot de passe au moins 6 caractères !");
  }
}

void main() {
  String mp = "991";

  try {
    verifierMotdepasse(mp);
    print("Mot de passe valide.");
  } catch (e) {
    // Étape 3 : gérer l’exception personnalisée
    print("Erreur  : $e");
  }
}
