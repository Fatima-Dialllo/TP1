import 'dart:math';

/// Exercice 4 - Générateur de code aléatoire sécurisé
void run() {
  // Constante pour définir la longueur du code (Bonus)
  const int CODE_LENGTH = 6;
  
  // Génération d'un code aléatoire de 6 caractères
  final String code = genererCode(CODE_LENGTH);
  
  // Stockage dans une variable final (car il ne doit pas changer)
  final String codeFinal = code;
  
  // Vérification si le code commence par une lettre ou un chiffre
  final bool commenceParLettre = RegExp(r'^[a-zA-Z]').hasMatch(codeFinal);
  
  // Affichage du code et de l'information sur son début
  print("Code généré : $codeFinal");
  print("Commence par une lettre : ${commenceParLettre ? 'Oui' : 'Non'}");
  
  // Génération d'un nouveau code à la demande (Bonus)
  print("\nNouveau code généré à la demande : ${genererCode(CODE_LENGTH)}");
}

/// Fonction pour générer un code aléatoire (Bonus)
String genererCode(int longueur) {
  const String caracteres = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
  final Random random = Random();
  String code = '';
  
  for (int i = 0; i < longueur; i++) {
    code += caracteres[random.nextInt(caracteres.length)];
  }
  
  return code;
}