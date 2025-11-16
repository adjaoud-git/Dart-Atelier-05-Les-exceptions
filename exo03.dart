void verifierMotdepasse(String mp) {
  if (mp.length < 6) {
    throw Exception("Mot de passe  court ");
  }
}

void main() {
  String motdepasse = "991"; 

  try {
    verifierMotdepasse(motdepasse);
    print("Mot de passe valide.");
  } catch (e) {
    // Étape 2 : gérer l’erreur
    print("Erreur : $e");
  }
}
