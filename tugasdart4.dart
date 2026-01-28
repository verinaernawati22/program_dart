import 'dart:io';

void main() {
  // a. Inisialisasi list penjualan dengan minimal 8 angka acak positif
  List<int> penjualan = [12, 8, 15, 10, 20, 5, 7, 13];

  // b. Hitung total dan rata-rata menggunakan for
  int total = 0;
  for (int i = 0; i < penjualan.length; i++) {
    total += penjualan[i];
  }
  double rataRata = total / penjualan.length;

  // c. Cari nilai maksimum dan minimum dengan while
  int i = 1;
  int maksimum = penjualan[0];
  int minimum = penjualan[0];

  while (i < penjualan.length) {
    if (penjualan[i] > maksimum) maksimum = penjualan[i];
    if (penjualan[i] < minimum) minimum = penjualan[i];
    i++;
  }

  // d. Simulasi tambah transaksi dengan do-while
  String? ulang;
  do {
    stdout.write("Masukkan jumlah buku terjual (≥0): ");
    int? jumlah = int.tryParse(stdin.readLineSync()!);

    if (jumlah != null && jumlah >= 0) {
      penjualan.add(jumlah);
      print("Transaksi berhasil ditambahkan.");
    } else {
      print("Input tidak valid, harus angka ≥ 0!");
    }

    stdout.write("Tambah transaksi lagi? (y/n): ");
    ulang = stdin.readLineSync();
  } while (ulang == 'y' || ulang == 'Y');

  // Hitung ulang total dan rata-rata setelah transaksi baru
  total = 0;
  for (int i = 0; i < penjualan.length; i++) {
    total += penjualan[i];
  }
  rataRata = total / penjualan.length;

  // Cari ulang nilai max dan min
  i = 1;
  maksimum = penjualan[0];
  minimum = penjualan[0];
  while (i < penjualan.length) {
    if (penjualan[i] > maksimum) maksimum = penjualan[i];
    if (penjualan[i] < minimum) minimum = penjualan[i];
    i++;
  }

  // e. Ringkasan hasil
  print("\n=== RINGKASAN PENJUALAN ===");
  print("Jumlah transaksi  : ${penjualan.length}");
  print("Total buku terjual: $total");
  print("Rata-rata per transaksi: ${rataRata.toStringAsFixed(2)}");
  print("Nilai maksimum    : $maksimum");
  print("Nilai minimum     : $minimum");

  // 3 transaksi terakhir
  int startIndex = penjualan.length > 3 ? penjualan.length - 3 : 0;
  List<int> tigaTerakhir = penjualan.sublist(startIndex);
  print("3 Transaksi terakhir: $tigaTerakhir");
}
