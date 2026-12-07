// ============================================================
// KUNCI JAWABAN - Soal Latihan 3: "Warung Serba Hitung"
// File: main.dart (dengan penjelasan)
//
// Konsep: abstract class (Item), inheritance (ItemKiloan & ItemSatuan),
// mixin (Promo), polymorphism (List<Item>), operator "is",
// getter & setter, pencarian by id, DAN banyak perhitungan.
// ============================================================

import 'dart:io'; // stdin (input) & stdout (cetak tanpa pindah baris)
import 'item.dart'; // tipe Item dipakai sebagai tipe List
import 'itemkiloan.dart';
import 'itemsatuan.dart'; // promo.dart ikut terbawa lewat itemsatuan.dart

// List bertipe INDUK menampung ItemKiloan & ItemSatuan = POLYMORPHISM.
List<Item> gudang = [];

// Penghitung ID otomatis.
int nomorbarang = 1;

void main() {
  while (true) {
    tampilmenu();
    stdout.write('Pilih menu: ');
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        tambahbarang();
        break;
      case '2':
        lihatbarang();
        break;
      case '3':
        kasir();
        break;
      case '4':
        laporan();
        break;
      case '5':
        hapusbarang();
        break;
      default:
        print('Pilihan tidak valid');
    }
  }
}

void tampilmenu() {
  print('\n==Warung Serba Hitung==');
  print('1. Tambah Barang');
  print('2. Lihat Barang');
  print('3. Kasir');
  print('4. Laporan');
  print('5. Hapus Barang');
}

// ------------------------------------------------------------
// MENU 1: Tambah Barang
// ------------------------------------------------------------
void tambahbarang() {
  print('\n1. Barang Kiloan');
  print('2. Barang Satuan');
  stdout.write('Pilih jenis: ');
  String? jenis = stdin.readLineSync();

  if (jenis == '1') {
    // ===== Barang kiloan: stok dalam kg (bisa desimal -> double) =====
    stdout.write('Nama barang: ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Harga per kg: ');
    double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

    stdout.write('Stok (kg): ');
    double stok = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

    ItemKiloan kiloan = ItemKiloan(
      id: nomorbarang,
      nama: nama,
      harga: harga,
      stok: stok,
    );
    gudang.add(kiloan);
  } else if (jenis == '2') {
    // ===== Barang satuan: stok dalam pcs (bilangan bulat -> int) =====
    stdout.write('Nama barang: ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Harga per pcs: ');
    double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

    stdout.write('Stok (pcs): ');
    int stok = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    stdout.write('Ada promo? (y/n): ');
    String? adaPromo = stdin.readLineSync();
    int persen = 0; // 0 = tanpa promo
    if (adaPromo == 'y') {
      stdout.write('Persentase promo: ');
      persen = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    }

    ItemSatuan satuan = ItemSatuan(
      id: nomorbarang,
      nama: nama,
      harga: harga,
      stok: stok,
    );

    // Persen promo cukup DISIMPAN lewat setter dari mixin Promo.
    // (Perhitungan potongan baru dilakukan saat kasir.)
    if (persen > 0) {
      satuan.setpersenpromo = persen;
    }

    gudang.add(satuan);
  } else {
    print('Jenis tidak valid');
    return; // nomorbarang++ di bawah dilewati
  }

  nomorbarang++;
  print('Barang berhasil ditambahkan');
}

// ------------------------------------------------------------
// MENU 2: Lihat Barang
// ------------------------------------------------------------
void lihatbarang() {
  if (gudang.isEmpty) {
    print('Gudang kosong');
    return;
  }

  for (int i = 0; i < gudang.length; i++) {
    var element = gudang[i];
    int no = i + 1;

    // "is" memilih format sesuai tipe asli objek.
    if (element is ItemKiloan) {
      print('$no. id ${element.getid} | ${element.getnama} | '
          '${element.getharga}/kg | stok ${element.getstok} kg');
    } else if (element is ItemSatuan) {
      var promo = element.getpersenpromo > 0
          ? 'Promo ${element.getpersenpromo}%'
          : 'Tanpa Promo';
      print('$no. id ${element.getid} | ${element.getnama} | '
          '${element.getharga}/pcs | stok ${element.getstok} pcs | $promo');
    }
  }
}

// Fungsi bantu: cari indeks berdasarkan getid (-1 jika tidak ada).
int caribarang(int? id) {
  for (int i = 0; i < gudang.length; i++) {
    if (gudang[i].getid == id) {
      return i;
    }
  }
  return -1;
}

// ------------------------------------------------------------
// MENU 3: Kasir (inti perhitungan)
// ------------------------------------------------------------
void kasir() {
  lihatbarang();
  if (gudang.isEmpty) return;

  // Variabel penampung (akumulator). Semua dimulai dari 0.
  double total = 0; // jumlah belanja SETELAH potongan, sebelum PPN
  double totalpotongan = 0; // jumlah semua potongan promo
  int jumlahitem = 0; // berapa barang yang berhasil dimasukkan

  // Perulangan: user boleh memasukkan banyak barang dalam satu transaksi.
  while (true) {
    stdout.write('Masukkan id barang: ');
    int? id = int.tryParse(stdin.readLineSync() ?? '');
    int index = caribarang(id);

    if (index == -1) {
      print('Barang tidak ditemukan');
    } else {
      var barang = gudang[index];

      if (barang is ItemKiloan) {
        stdout.write('Berat (kg): ');
        double berat = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

        // Tolak jika <= 0 atau melebihi stok.
        if (berat <= 0 || berat > barang.getstok) {
          print('Jumlah tidak valid atau stok kurang');
        } else {
          // Subtotal = harga per kg x berat. Contoh: 14000.0 x 2.5 = 35000.0
          double subtotal = barang.getharga * berat;
          total += subtotal; // sama dengan total = total + subtotal
          // Kurangi stok lewat setter.
          barang.setstok = barang.getstok - berat;
          jumlahitem++;
          print('${barang.getnama} $berat kg = $subtotal');
        }
      } else if (barang is ItemSatuan) {
        stdout.write('Jumlah (pcs): ');
        int jumlah = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

        if (jumlah <= 0 || jumlah > barang.getstok) {
          print('Jumlah tidak valid atau stok kurang');
        } else {
          // Subtotal = harga per pcs x jumlah. Contoh: 3000.0 x 5 = 15000.0
          double subtotal = barang.getharga * jumlah;

          // Promo berlaku HANYA jika persen > 0 DAN jumlah >= 3.
          // hitungPotongan() dari mixin Promo: subtotal x persen / 100.
          // Contoh: 15000.0 x 10 / 100 = 1500.0
          double potongan = 0;
          if (barang.getpersenpromo > 0 && jumlah >= 3) {
            potongan = barang.hitungPotongan(barang.getpersenpromo, subtotal);
          }

          total += subtotal - potongan; // yang dibayar = subtotal - potongan
          totalpotongan += potongan;
          barang.setstok = barang.getstok - jumlah;
          jumlahitem++;
          print('${barang.getnama} $jumlah pcs = ${subtotal - potongan}');
        }
      }
    }

    stdout.write('Tambah barang lagi? (y/n): ');
    // Selain 'y' = selesai -> keluar dari while.
    if (stdin.readLineSync() != 'y') break;
  }

  // Tidak ada yang berhasil dimasukkan -> tidak ada yang dibayar.
  if (jumlahitem == 0) {
    print('Tidak ada barang yang dibeli');
    return;
  }

  // PPN 10% dari total. Contoh: 61500.0 x 10 / 100 = 6150.0
  double ppn = total * 10 / 100;
  // Total akhir = total + PPN (DITAMBAH, bukan dikurangi).
  double totalbayar = total + ppn;

  print('\n--- STRUK ---');
  print('Total belanja : $total');
  print('Total potongan: $totalpotongan');
  print('PPN 10%       : $ppn');
  print('Total bayar   : $totalbayar');

  // Ulangi sampai uang yang dibayarkan cukup.
  double uang = 0;
  while (uang < totalbayar) {
    stdout.write('Uang bayar: ');
    uang = double.tryParse(stdin.readLineSync() ?? '') ?? 0;
    if (uang < totalbayar) {
      // Selisih kekurangan = total bayar - uang.
      print('Uang kurang ${totalbayar - uang}');
    }
  }

  // Kembalian = uang - total bayar.
  print('Kembalian     : ${uang - totalbayar}');
}

// ------------------------------------------------------------
// MENU 4: Laporan (statistik dari seluruh isi list)
// ------------------------------------------------------------
void laporan() {
  if (gudang.isEmpty) {
    print('Belum ada data');
    return;
  }

  double totalnilai = 0; // jumlah (harga x stok) semua barang
  double totalharga = 0; // jumlah semua harga (untuk rata-rata)
  int jumlahkiloan = 0;
  int jumlahsatuan = 0;
  double termahal = 0;
  String namatermahal = '';

  // for-in: ambil satu per satu elemen list tanpa indeks.
  for (var element in gudang) {
    // Nilai stok = harga x stok. Rumus sama, tapi tipe tiap jenis beda,
    // jadi hitung dan hitung-jenis dilakukan di dalam pengecekan "is".
    if (element is ItemKiloan) {
      totalnilai += element.getharga * element.getstok;
      jumlahkiloan++;
    } else if (element is ItemSatuan) {
      totalnilai += element.getharga * element.getstok;
      jumlahsatuan++;
    }

    totalharga += element.getharga;

    // Cari harga tertinggi: simpan jika lebih besar dari rekor sementara.
    if (element.getharga > termahal) {
      termahal = element.getharga;
      namatermahal = element.getnama;
    }
  }

  // Rata-rata = jumlah harga / banyak barang. gudang.length bertipe int,
  // tapi double / int hasilnya double. toStringAsFixed(2) = 2 angka desimal.
  double rata = totalharga / gudang.length;

  print('\n--- LAPORAN ---');
  print('Jumlah barang kiloan : $jumlahkiloan');
  print('Jumlah barang satuan : $jumlahsatuan');
  print('Total nilai stok     : $totalnilai');
  print('Rata-rata harga      : ${rata.toStringAsFixed(2)}');
  print('Barang termahal      : $namatermahal ($termahal)');
}

// ------------------------------------------------------------
// MENU 5: Hapus Barang
// ------------------------------------------------------------
void hapusbarang() {
  lihatbarang();
  if (gudang.isEmpty) return;

  stdout.write('Masukkan id barang yang dihapus: ');
  int? id = int.tryParse(stdin.readLineSync() ?? '');

  int index = caribarang(id);
  if (index == -1) {
    print('Barang tidak ditemukan');
    return;
  }

  stdout.write('Hapus ${gudang[index].getnama}? (y/n): ');
  String? konfirmasi = stdin.readLineSync();

  if (konfirmasi == 'y') {
    gudang.removeAt(index);
    print('Barang dihapus');
  } else {
    print('Penghapusan dibatalkan');
  }
}
