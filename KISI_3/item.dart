abstract class Item {
  int? _id;
  String? _nama;
  double? _harga;

  Item({id, nama, harga}) {
    _id = id;
    _nama = nama;
    _harga = harga;
  }

  get getid => _id;
  get getnama => _nama;
  get getharga => _harga;

  set setid(id) => _id = id;
  set setnama(nama) => _nama = nama;
  set setharga(harga) => _harga = harga;
}
