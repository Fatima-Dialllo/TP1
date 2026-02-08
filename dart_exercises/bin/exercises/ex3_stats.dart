/// Exercice 3 - Tableau de statistiques dynamiques
void run() {
  // Ensemble de nombres stockés dans une List<int>
  final List<int> nombres = [15, -8, 23, 42, -17, 0, 9, 31, -5, 64];
  
  // Variables bien typées pour les calculs
  final int nombreElements = nombres.length;
  int somme = 0;
  int minimum = nombres[0];
  int maximum = nombres[0];
  bool contientNegatifs = false;
  
  // Calculs avec opérateurs arithmétiques et relationnels
  for (int nombre in nombres) {
    somme += nombre;
    
    if (nombre < minimum) {
      minimum = nombre;
    }
    
    if (nombre > maximum) {
      maximum = nombre;
    }
    
    if (nombre < 0) {
      contientNegatifs = true;
    }
  }
  
  double moyenne = somme / nombreElements;
  
  // Affichage du rapport formaté
  print("=== Tableau de statistiques ===");
  print("Nombres analysés : $nombres");
  print("Nombre d'éléments : $nombreElements");
  print("Somme : $somme");
  print("Moyenne : ${moyenne.toStringAsFixed(2)}");
  print("Minimum : $minimum");
  print("Maximum : $maximum");
  
  // Message d'alerte si nombres négatifs détectés (Bonus)
  if (contientNegatifs) {
    print("[ALERTE] La liste contient des nombres négatifs !");
  }
}