import 'dart:math';

/// Exercice 1 - Convertisseur de devises intelligent
void run() {
  // Variables typées pour stocker les taux de change
  final double usdToEur = 0.85;
  final double usdToGnf = 8700.0;
  final double eurToGnf = 10235.0;
  
  // Simulation du choix utilisateur via variables
  final String deviseSource = "USD"; // Peut être "USD", "EUR", ou "GNF"
  final String deviseCible = "GNF";  // Peut être "USD", "EUR", ou "GNF"
  final double montant = 100.0;
  
  // Vérification de la validité du choix de l'utilisateur avec opérateurs logiques
  final bool choixValide = (deviseSource == "USD" || deviseSource == "EUR" || deviseSource == "GNF") &&
                          (deviseCible == "USD" || deviseCible == "EUR" || deviseCible == "GNF") &&
                          deviseSource != deviseCible;
  
  if (!choixValide) {
    print("Erreur : Choix de devises invalides ou identiques.");
    return;
  }
  
  // Calcul du montant converti avec opérateurs arithmétiques
  double taux = 0.0;
  double montantConverti = 0.0;
  
  if (deviseSource == "USD" && deviseCible == "EUR") {
    taux = usdToEur;
    montantConverti = montant * taux;
  } else if (deviseSource == "USD" && deviseCible == "GNF") {
    taux = usdToGnf;
    montantConverti = montant * taux;
  } else if (deviseSource == "EUR" && deviseCible == "USD") {
    taux = 1 / usdToEur;
    montantConverti = montant * taux;
  } else if (deviseSource == "EUR" && deviseCible == "GNF") {
    taux = eurToGnf;
    montantConverti = montant * taux;
  } else if (deviseSource == "GNF" && deviseCible == "USD") {
    taux = 1 / usdToGnf;
    montantConverti = montant * taux;
  } else if (deviseSource == "GNF" && deviseCible == "EUR") {
    taux = 1 / eurToGnf;
    montantConverti = montant * taux;
  }
  
  // Arrondi à deux décimales (Bonus)
  montantConverti = double.parse(montantConverti.toStringAsFixed(2));
  
  // Affichage du résumé
  print("$montant $deviseSource = $montantConverti $deviseCible (taux : $taux)");
}