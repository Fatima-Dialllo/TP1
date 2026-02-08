/// Exercice 5 - Analyseur de texte simplifié
void run() {
  // Stockage d'un paragraphe dans une variable String
  final String texte = "Ceci est un paragraphe d'exemple. Il contient plusieurs phrases. "
                      "Nous allons analyser ce texte pour compter les mots, les phrases et les caractères. "
                      "Attention, ce texte contient peut-être des mots interdits comme 'erreur' ou 'confidentiel'.";
  
  // Constante contenant les mots interdits
  const List<String> motsInterdits = ['erreur', 'interdit', 'confidentiel'];
  
  // Option final bool sensModeStrict (Bonus)
  final bool sensModeStrict = true;
  
  // Comptage des mots, phrases et caractères
  final List<String> phrases = texte.split('.');
  final int nombrePhrases = phrases.length;
  
  int nombreMots = 0;
  for (String phrase in phrases) {
    final List<String> mots = phrase.trim().split(RegExp(r'\s+')).where((mot) => mot.isNotEmpty).toList();
    nombreMots += mots.length;
  }
  
  final int nombreCaracteres = texte.length;
  
  // Vérification de la présence de mots interdits
  bool contientMotInterdit = false;
  for (String motInterdit in motsInterdits) {
    if (texte.toLowerCase().contains(motInterdit.toLowerCase())) {
      contientMotInterdit = true;
      break;
    }
  }
  
  // Blocage de l'exécution si mode strict et mot interdit présent (Bonus)
  if (sensModeStrict && contientMotInterdit) {
    print("[ERREUR] Mode strict activé : l'exécution est bloquée car un mot interdit a été détecté.");
    return;
  }
  
  // Affichage du rapport clair
  print("=== Rapport d'analyse de texte ===");
  print("Texte analysé : $texte");
  print("Nombre de phrases : $nombrePhrases");
  print("Nombre de mots : $nombreMots");
  print("Nombre de caractères : $nombreCaracteres");
  print("Contient des mots interdits : ${contientMotInterdit ? 'Oui' : 'Non'}");
  print("Mode strict activé : ${sensModeStrict ? 'Oui' : 'Non'}");
}