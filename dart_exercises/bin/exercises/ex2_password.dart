/// Exercice 2 - Vérificateur de mot de passe
void run() {
  // Le mot de passe est stocké dans une variable String password
  final String password = "MyP@ssw0rd123";
  
  // Vérification des critères avec opérateurs relationnels et logiques
  final bool longueurValide = password.length >= 8;
  final bool contientChiffre = password.contains(RegExp(r'[0-9]'));
  final bool contientMajuscule = password.contains(RegExp(r'[A-Z]'));
  final bool contientCaractereSpecial = password.contains(RegExp(r'[^a-zA-Z0-9]'));
  
  // Calcul du score de sécurité sur 10
  int score = 0;
  if (longueurValide) score += 2;
  if (contientChiffre) score += 3;
  if (contientMajuscule) score += 3;
  if (contientCaractereSpecial) score += 2;
  
  // Détermination de la mention
  String mention;
  if (score >= 8) {
    mention = "[VERT] fort";
  } else if (score >= 5) {
    mention = "[JAUNE] moyen";
  } else {
    mention = "[ROUGE] faible";
  }
  
  // Affichage des résultats
  print("Mot de passe : $password");
  print("Longueur ≥ 8 caractères : ${longueurValide ? 'Oui' : 'Non'}");
  print("Contient au moins un chiffre : ${contientChiffre ? 'Oui' : 'Non'}");
  print("Contient au moins une majuscule : ${contientMajuscule ? 'Oui' : 'Non'}");
  print("Contient un caractère spécial : ${contientCaractereSpecial ? 'Oui' : 'Non'}");
  print("Score de sécurité : $score/10");
  print("Niveau de sécurité : $mention");
}