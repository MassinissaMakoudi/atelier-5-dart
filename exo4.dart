class MotdepasseCourtException implements Exception {
  @override
  String toString() => "Le mot de passe est trop court.";
}

void verifierMotdepasse(String mp) {
  if (mp.length < 6) {
    throw MotdepasseCourtException();
  }
}

void main() {
  try {
    verifierMotdepasse("1234"); 
    print("Mot de passe accepté.");
  } on MotdepasseCourtException catch (e) {
    print("Erreur : $e");
  }
}
