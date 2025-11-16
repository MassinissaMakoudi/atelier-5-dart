import 'dart:io';

class NombreNegatifException implements Exception {
  @override
  String toString() => "Le nombre ne doit pas être négatif.";
}

void main() {
  try {
    print("Entrez un nombre :");          
    String? input = stdin.readLineSync();

    int nombre = int.parse(input!);      

    if (nombre < 0) {                    
      throw NombreNegatifException();
    }

    int carre = nombre * nombre;         
    print("Le carré de $nombre est $carre");

  } on NombreNegatifException catch (e) {   
    print("Erreur : $e");

  } catch (e) {                              
    print("Autre erreur : $e");

  } finally {                                
    print("Fin du programme");
  }
}
