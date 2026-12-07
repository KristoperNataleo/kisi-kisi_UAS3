mixin Promo {
  int? _persenpromo = 0;

  double hitungPotongan(int persen, double subtotal) {
    var potongan = subtotal * persen / 100;
    return potongan;
  }

  get getpersenpromo => _persenpromo;
  set setpersenpromo(persenpromo) => _persenpromo = persenpromo;
}
