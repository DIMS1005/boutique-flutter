import 'product.dart';

class LignePanier {
  final Product produit;
  int quantite;

  LignePanier({
    required this.produit,
    this.quantite = 1,
  });

  double get sousTotal => produit.price * quantite;

  void ajouterQuantite() {
    quantite++;
  }

  void retirerQuantite() {
    if (quantite > 1) {
      quantite--;
    }
  }
}