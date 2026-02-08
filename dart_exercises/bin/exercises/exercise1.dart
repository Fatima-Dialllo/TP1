import 'dart:io';

/// Exercice 1 — Convertisseur de devises intelligent
void exercise1() {
  print('\n=== Exercice 1 — Convertisseur de devises intelligent ===');
  
  // Variables typées pour stocker les taux de change
  final double usdToEur = 0.85;
  final double usdToGnf = 8700.0;
  final double eurToGnf = 10235.0;
  
  // Simulation du choix utilisateur via variables
  String deviseSource = 'USD';
  String deviseCible = 'GNF';
  double montant = 100.0;
  
  // Calcul du montant converti
  double montantConverti = 0.0;
  double tauxUtilise = 0.0;
  bool conversionValide = true;
  
  if (deviseSource == 'USD' && deviseCible == 'EUR') {
    montantConverti = montant * usdToEur;
    tauxUtilise = usdToEur;
  } else if (deviseSource == 'USD' && deviseCible == 'GNF') {
    montantConverti = montant * usdToGnf;
    tauxUtilise = usdToGnf;
  } else if (deviseSource == 'EUR' && deviseCible == 'USD') {
    montantConverti = montant / usdToEur;
    tauxUtilise = 1 / usdToEur;
  } else if (deviseSource == 'EUR' && deviseCible == 'GNF') {
    montantConverti = montant * eurToGnf;
    tauxUtilise = eurToGnf;
  } else if (deviseSource == 'GNF' && deviseCible == 'USD') {
    montantConverti = montant / usdToGnf;
    tauxUtilise = 1 / usdToGnf;
  } else if (deviseSource == 'GNF' && deviseCible == 'EUR') {
    montantConverti = montant / eurToGnf;
    tauxUtilise = 1 / eurToGnf;
  } else {
    conversionValide = false;
  }
  
  // Affichage du résultat
  if (conversionValide) {
    // Bonus : arrondir à deux décimales
    montantConverti = double.parse(montantConverti.toStringAsFixed(2));
    print('${montant.toInt()} $deviseSource = ${montantConverti.toInt().toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')} $deviseCible (taux : $tauxUtilise)');
  } else {
    print('Conversion non prise en charge');
  }
}

void main() {
  exercise1();
}
