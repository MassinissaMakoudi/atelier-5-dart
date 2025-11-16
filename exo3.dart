void verifierMotdepasse(String mp) {
  if (mp.length < 6) {
    throw Exception("Mot de passe trop court");
  }
}

void main() {
  try {
    verifierMotdepasse("1234");    // test volontairement trop court
    print("Mot de passe accepté.");
  } catch (e) {
    print("Erreur : $e");
  }
}
