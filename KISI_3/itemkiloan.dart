import 'item.dart';

class ItemKiloan extends Item {
  double? _stok;

  ItemKiloan({super.id, super.nama, super.harga, stok}) {
    _stok = stok;
  }

  get getstok => _stok;
  set setstok(stok) => _stok = stok;
}
