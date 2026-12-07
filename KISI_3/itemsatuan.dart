import 'item.dart';
import 'promo.dart';

class ItemSatuan extends Item with Promo {
  int? _stok;

  ItemSatuan({super.id, super.nama, super.harga, stok}) {
    _stok = stok;
  }

  get getstok => _stok;
  set setstok(stok) => _stok = stok;
}
