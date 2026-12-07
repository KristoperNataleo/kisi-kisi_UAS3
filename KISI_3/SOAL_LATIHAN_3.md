# SOAL LATIHAN 3 — Warung Serba Hitung (versi banyak hitungan)

Materi: Abstract Class, Inheritance, Mixin, Polymorphism, List, Getter & Setter, Operator `is` **+ perhitungan di Dart**
Isi file: **(1) Materi → (2) Soal Bagian A (hitungan & tebak output) → (3) Soal Bagian B (coding) → (4) Pembahasan lengkap**

Kerjakan soal dulu tanpa melihat pembahasan.

---

## 1. RINGKASAN MATERI

### a. Konsep OOP (sama seperti sebelumnya)

| Konsep | Intinya | Contoh di soal ini |
|---|---|---|
| Constructor | Dipanggil saat objek dibuat, parameter `{...}` dipanggil dengan nama | `ItemKiloan(id: 1, nama: 'Beras')` |
| Getter & Setter | `get` untuk membaca, `set` untuk mengubah data private | `x.getstok`, `x.setstok = 10` |
| Abstract class | Dasar, tidak boleh dibuat objek langsung | `Item` |
| Inheritance | `extends` mewarisi isi induk | `ItemKiloan extends Item` |
| Mixin | Kemampuan tambahan lewat `with` | `ItemSatuan extends Item with Promo` |
| Polymorphism | List bertipe induk menampung banyak bentuk anak | `List<Item> gudang` |
| Operator `is` | Cek tipe asli objek | `if (barang is ItemKiloan)` |

```
Item (abstract)  -> id, nama, harga
 ├── ItemKiloan              + stok (double, kg)
 └── ItemSatuan + Promo      + stok (int, pcs) + persen promo
```

### b. Perhitungan di Dart (bagian baru)

| Operator / fungsi | Arti | Contoh | Hasil |
|---|---|---|---|
| `+  -  *` | tambah, kurang, kali | `5000.0 * 4` | `20000.0` |
| `/` | bagi, **hasilnya selalu double** | `7 / 2` | `3.5` |
| `~/` | bagi, ambil bagian bulat | `7 ~/ 2` | `3` |
| `%` | sisa bagi | `7 % 2` | `1` |
| `+=`  `-=` | tambah / kurang ke variabel sendiri | `total += 500` | `total = total + 500` |
| `++` | tambah 1 | `jumlah++` | `jumlah = jumlah + 1` |
| `toStringAsFixed(2)` | bulatkan tampilan ke 2 desimal | `(10000/3).toStringAsFixed(2)` | `'3333.33'` |

Aturan penting:
1. **Urutan operasi:** `*` dan `/` dikerjakan lebih dulu daripada `+` dan `-`. Pakai kurung untuk mengubah urutan.
2. **`int` vs `double`:** `int x = 10 / 4;` **error**, karena `/` menghasilkan double. Pakai `10 ~/ 4` atau tampung ke `double`.
3. **Rumus persen:**
   - potongan = `subtotal * persen / 100`
   - PPN = `total * 10 / 100`
   - total bayar = `total + ppn`
   - kembalian = `uang - totalbayar`
4. **Akumulator:** variabel penampung yang mulai dari 0 dan terus ditambah di dalam perulangan (`total += ...`).
5. **Mencari nilai terbesar:** simpan "rekor sementara", ganti kalau ada nilai yang lebih besar.

### c. Class pendukung (sudah disediakan, jangan diubah)

| File | Isi |
|---|---|
| item.dart | abstract `Item({id, nama, harga})` → getid, getnama, getharga + setter-nya |
| promo.dart | mixin `Promo`: `_persenpromo` (default 0), `hitungPotongan(int persen, double subtotal)` → mengembalikan `subtotal × persen / 100`, `getpersenpromo`, `setpersenpromo` |
| itemsatuan.dart | `ItemSatuan({id, nama, harga, stok})` extends Item with Promo → getstok, setstok (stok **int**) |
| itemkiloan.dart | `ItemKiloan({id, nama, harga, stok})` extends Item → getstok, setstok (stok **double**) |

---

## 2. SOAL BAGIAN A — Hitungan & Tebak Output (40 poin)

**1. (4 poin)** Tulis output:
```dart
print(7 / 2);
print(7 ~/ 2);
print(7 % 2);
print(2 + 3 * 4);
```

**2. (5 poin)** Total belanja sebuah transaksi `80000.0`. PPN 10%. Uang yang dibayarkan `100000.0`. Hitung PPN, total bayar, dan kembalian.

**3. (6 poin)** Teh harga `5000.0` per pcs, promo `20%`, dan aturan promo hanya berlaku jika jumlah beli **minimal 3 pcs**.
a. Pembeli membeli 4 pcs. Hitung subtotal, potongan, dan yang harus dibayar.
b. Pembeli membeli 2 pcs. Hitung yang harus dibayar. Jelaskan alasannya.

**4. (6 poin)** Tebak output keempat `print`:
```dart
var t = ItemSatuan(id: 1, nama: 'Teh', harga: 5000.0, stok: 10);
print(t.getpersenpromo);
t.setpersenpromo = 20;
double sub = t.getharga * 4;
print(sub);
print(t.hitungPotongan(t.getpersenpromo, sub));
t.setstok = t.getstok - 4;
print(t.getstok);
```

**5. (4 poin)** Beras `ItemKiloan` harga `14000.0`/kg, stok `20.0` kg. Dua pembeli membeli berturut-turut `2.5` kg lalu `4.0` kg. Berapa stok akhir dan total uang yang diterima dari kedua pembeli (tanpa PPN)?

**6. (4 poin)** Baris mana yang error, dan apa nilai variabel pada baris lainnya?
```dart
int a = 10 / 4;
double b = 10 / 4;
int c = 10 ~/ 4;
```

**7. (3 poin)** Tiga barang berharga `12000.0`, `8000.0`, dan `10000.0`. Hitung rata-rata, lalu tulis hasil `rata.toStringAsFixed(2)`.

**8. (6 poin) Cari 2 kesalahan:**
```dart
double ppn = total * 10 / 100;
double totalbayar = total - ppn;
stdout.write('Jumlah (pcs): ');
int jumlah = stdin.readLineSync();
```

**9. (2 poin)** Kenapa sebelum memanggil `getpersenpromo` pada elemen list, kita harus mengecek `is ItemSatuan` terlebih dahulu?

---

## 3. SOAL BAGIAN B — Coding `main.dart` (100 poin)

### Deskripsi
Buat aplikasi konsol Dart untuk **Warung Serba Hitung**: menambah barang (kiloan / satuan), menampilkan daftar, **kasir dengan perhitungan lengkap**, **laporan statistik**, dan menghapus barang. Kerjakan hanya di `main.dart`.

### Spesifikasi

**1. Struktur & Menu**
- Import `dart:io`, `item.dart`, `itemkiloan.dart`, `itemsatuan.dart`.
- `List<Item> gudang = [];` dan `int nomorbarang = 1;`
- `while` dengan judul `==Warung Serba Hitung==`, 5 menu (`switch-case`): 1. Tambah Barang, 2. Lihat Barang, 3. Kasir, 4. Laporan, 5. Hapus Barang.

**2. Tambah Barang (Menu 1)** — sub-menu: 1. Barang Kiloan, 2. Barang Satuan.
- **Kiloan:** input nama, harga per kg (double), stok kg (**double**). Buat `ItemKiloan`.
- **Satuan:** input nama, harga per pcs (double), stok pcs (**int**). Tanyakan "Ada promo? (y/n)"; jika `y`, minta persentase (int) dan simpan lewat `setpersenpromo`. Buat `ItemSatuan`.
- Setelah selesai: `nomorbarang++` dan `Barang berhasil ditambahkan`. Jenis tidak valid → `Jenis tidak valid` tanpa menaikkan nomor.

**3. Lihat Barang (Menu 2)**
- Kosong → `Gudang kosong`.
- Kiloan: `{no}. id {id} | {nama} | {harga}/kg | stok {stok} kg`
- Satuan: `{no}. id {id} | {nama} | {harga}/pcs | stok {stok} pcs | {Promo X% atau Tanpa Promo}`

**4. Kasir (Menu 3)**
- Tampilkan daftar; lanjut hanya jika gudang tidak kosong.
- Dalam perulangan, minta id barang (cari lewat `getid`; tidak ketemu → `Barang tidak ditemukan`).
- **Kiloan:** minta berat (double). Tolak (`Jumlah tidak valid atau stok kurang`) jika `<= 0` atau melebihi stok. Subtotal = harga × berat.
- **Satuan:** minta jumlah (int). Tolak dengan pesan yang sama jika `<= 0` atau melebihi stok. Subtotal = harga × jumlah. **Promo hanya berlaku jika persen promo > 0 dan jumlah >= 3**: potongan dihitung dengan `hitungPotongan(persen, subtotal)`.
- Stok dikurangi lewat setter. Tanyakan "Tambah barang lagi? (y/n)".
- Setelah selesai: jika tidak ada barang berhasil dibeli → `Tidak ada barang yang dibeli`. Jika ada, hitung PPN 10% dari total (setelah potongan), total bayar = total + PPN, cetak struk (total belanja, total potongan, PPN, total bayar).
- Minta uang bayar; selama uang < total bayar, cetak `Uang kurang {selisih}` dan minta lagi. Setelah cukup, cetak `Kembalian     : {kembalian}`.

**5. Laporan (Menu 4)**
- Kosong → `Belum ada data`.
- Tampilkan: jumlah barang kiloan, jumlah barang satuan, total nilai stok (jumlah harga × stok semua barang), rata-rata harga (2 desimal), dan nama + harga barang termahal.

**6. Hapus Barang (Menu 5)** — tampilkan daftar, cari lewat `getid`, konfirmasi `Hapus {nama}? (y/n): `, `removeAt` jika `y`.

### Bobot penilaian Bagian B

| No | Indikator | Poin |
|---|---|---|
| 1 | Import, `List<Item> gudang`, variabel `nomorbarang` | 3 |
| 2 | Menu, `while` + `switch-case` 1–5 | 4 |
| 3 | Tambah kiloan: input (stok double), objek, masuk list | 8 |
| 4 | Tambah satuan: input (stok int), logika promo, `setpersenpromo` | 9 |
| 5 | ID otomatis, `nomorbarang++`, pesan, validasi jenis | 5 |
| 6 | Lihat: validasi kosong, pengecekan `is`, format output | 12 |
| 7 | Kasir: tampilkan daftar, cek kosong, cari `getid`, validasi jumlah/stok | 6 |
| 8 | Kasir: perhitungan subtotal (kiloan & satuan) dan akumulasi total | 9 |
| 9 | Kasir: promo (syarat persen > 0 dan jumlah >= 3) dengan `hitungPotongan()` | 9 |
| 10 | Kasir: PPN, total bayar, perulangan uang kurang, kembalian | 9 |
| 11 | Kasir: pengurangan stok lewat setter | 4 |
| 12 | Laporan: total nilai stok dan hitung jumlah per jenis | 7 |
| 13 | Laporan: rata-rata harga dan barang termahal | 5 |
| 14 | Hapus: daftar, cari `getid`, konfirmasi, `removeAt` | 6 |
| 15 | Kerapihan: fungsi terpisah, tanpa error | 4 |
| | **Total** | **100** |

### Skenario uji
1. Tambah **kiloan**: `Beras`, harga `14000`, stok `20`.
2. Tambah **satuan**: `Mie Instan`, harga `3000`, stok `100`, promo `y`, `10`.
3. Tambah **satuan**: `Susu Kotak`, harga `6500`, stok `50`, promo `n`.
4. Menu 2:
   ```
   1. id 1 | Beras | 14000.0/kg | stok 20.0 kg
   2. id 2 | Mie Instan | 3000.0/pcs | stok 100 pcs | Promo 10%
   3. id 3 | Susu Kotak | 6500.0/pcs | stok 50 pcs | Tanpa Promo
   ```
5. Menu 4:
   ```
   Jumlah barang kiloan : 1
   Jumlah barang satuan : 2
   Total nilai stok     : 905000.0
   Rata-rata harga      : 7833.33
   Barang termahal      : Beras (14000.0)
   ```
6. Menu 3: beli id `1` berat `2.5`, id `2` jumlah `5`, id `3` jumlah `2`. Hasil baris pembelian:
   ```
   Beras 2.5 kg = 35000.0
   Mie Instan 5 pcs = 13500.0
   Susu Kotak 2 pcs = 13000.0
   ```
   Struk: total belanja `61500.0`, potongan `1500.0`, PPN `6150.0`, total bayar `67650.0`. Bayar `60000` → `Uang kurang 7650.0`; bayar `70000` → kembalian `2350.0`.
7. Menu 2 lagi: stok Beras `17.5`, Mie Instan `95`, Susu Kotak `48`.

---

## 4. PEMBAHASAN LENGKAP

### Bagian A

**1.**
```
3.5
3
1
14
```
`/` menghasilkan double (3.5). `~/` membuang desimal (3). `%` sisa bagi (7 = 3×2 + 1). Pada `2 + 3 * 4`, perkalian dulu: 3 × 4 = 12, lalu 2 + 12 = **14** (bukan 20).

**2.**
- PPN = 80000.0 × 10 / 100 = **8000.0**
- Total bayar = 80000.0 + 8000.0 = **88000.0**
- Kembalian = 100000.0 − 88000.0 = **12000.0**

**3.**
a. Subtotal = 5000.0 × 4 = 20000.0. Jumlah 4 ≥ 3, promo berlaku: potongan = 20000.0 × 20 / 100 = 4000.0. Bayar = 20000.0 − 4000.0 = **16000.0**.
b. Subtotal = 5000.0 × 2 = 10000.0. Jumlah 2 < 3, promo **tidak berlaku**, jadi potongan 0 dan bayar **10000.0**.

**4.**
```
0
20000.0
4000.0
6
```
- Baris 1: `_persenpromo` bernilai awal 0 (bertipe int, jadi tercetak `0`).
- Baris 2: 5000.0 × 4 = 20000.0.
- Baris 3: `hitungPotongan(20, 20000.0)` = 20000.0 × 20 / 100 = 4000.0.
- Baris 4: stok 10 − 4 = 6.

**5.**
- Stok akhir: 20.0 − 2.5 = 17.5, lalu 17.5 − 4.0 = **13.5 kg**.
- Uang diterima: 14000.0 × 2.5 = 35000.0 dan 14000.0 × 4.0 = 56000.0, total **91000.0**.

**6.** Baris 1 yang error: `10 / 4` menghasilkan double (2.5) sehingga tidak bisa disimpan ke `int`. `b` bernilai **2.5**, `c` bernilai **2**.

**7.** (12000 + 8000 + 10000) / 3 = 30000 / 3 = **10000.0**. `toStringAsFixed(2)` menghasilkan `'10000.00'`.

**8. Dua kesalahan:**
1. `totalbayar = total - ppn` salah. PPN itu **tambahan**, jadi seharusnya `total + ppn`.
2. `int jumlah = stdin.readLineSync();` error karena `readLineSync()` menghasilkan teks (`String?`), bukan angka. Perbaikan: `int jumlah = int.tryParse(stdin.readLineSync() ?? '') ?? 0;`

**9.** Karena mixin `Promo` hanya ditempel ke `ItemSatuan`. `ItemKiloan` tidak punya `getpersenpromo`, sehingga memanggilnya pada elemen bertipe `Item` biasa atau `ItemKiloan` akan error. Pengecekan `is ItemSatuan` memastikan objeknya memang punya kemampuan itu.

### Bagian B — penjelasan kunci (`main.dart` terlampir, lengkap dengan komentar)

1. **Stok `double` vs `int`.** Barang kiloan stoknya desimal (`double.tryParse`), barang satuan bilangan bulat (`int.tryParse`). Kalau tertukar, input seperti `2.5` pada kiloan akan terbaca 0.
2. **Akumulator di kasir.** `total`, `totalpotongan`, dan `jumlahitem` dimulai dari 0 **sebelum** perulangan dan ditambah di dalamnya (`total += ...`). Kalau dideklarasikan di dalam `while`, nilainya akan kembali 0 setiap putaran.
3. **Promo.** `hitungPotongan()` hanya menghitung. Pemanggilannya dibungkus `if (persen > 0 && jumlah >= 3)`. Yang dibayar = `subtotal - potongan`.
4. **PPN dihitung dari total setelah potongan.** Alurnya: `ppn = total * 10 / 100`, lalu `totalbayar = total + ppn`.
5. **Perulangan uang kurang.** `while (uang < totalbayar)` meminta input berulang sampai cukup.
6. **Stok dikurangi lewat setter:** `barang.setstok = barang.getstok - jumlah;`
7. **Laporan.** Memakai `for (var element in gudang)`. Total nilai stok = `harga × stok` dijumlahkan. Barang termahal dicari dengan "rekor sementara" (`if (harga > termahal)`). Rata-rata = `totalharga / gudang.length`, ditampilkan dengan `toStringAsFixed(2)`.

**Hitungan skenario uji:**
- Total nilai stok: 14000 × 20 + 3000 × 100 + 6500 × 50 = 280000 + 300000 + 325000 = **905000.0**
- Rata-rata harga: (14000 + 3000 + 6500) / 3 = 23500 / 3 = 7833.333… → **7833.33**
- Beras 2.5 kg: 14000 × 2.5 = **35000.0**
- Mie Instan 5 pcs: subtotal 15000.0, jumlah 5 ≥ 3 dan promo 10% → potongan 1500.0 → **13500.0**
- Susu Kotak 2 pcs: 6500 × 2 = **13000.0** (tanpa promo)
- Total belanja: 35000.0 + 13500.0 + 13000.0 = **61500.0**; PPN = **6150.0**; total bayar = **67650.0**
- Bayar 60000 → kurang 67650 − 60000 = **7650.0**; bayar 70000 → kembalian **2350.0**
- Stok akhir: Beras 20.0 − 2.5 = 17.5; Mie Instan 100 − 5 = 95; Susu Kotak 50 − 2 = 48

### Cara memakai latihan ini
1. Simpan semua file dart dalam satu folder, jalankan `dart run main.dart`.
2. Kerjakan Bagian A dulu di kertas, cocokkan dengan pembahasan.
3. Buat `main.dart`-mu sendiri sebelum membuka kunci jawaban. Mulai dari menu Tambah dan Lihat, lalu Kasir, lalu Laporan.
