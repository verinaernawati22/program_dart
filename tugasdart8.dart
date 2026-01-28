import 'dart:io';

void main() {
  // === A. Buat Katalog Barang ===
  Map<String, Map<String, dynamic>> katalog = {
    "M01": {"nama": "Air Mineral", "kategori": "minuman", "harga": 5000, "stok": 0},
    "M02": {"nama": "Jus Apel", "kategori": "minuman", "harga": 12000, "stok": 0},
    "S01": {"nama": "Keripik Kentang", "kategori": "snack", "harga": 15000, "stok": 0},
    "S02": {"nama": "Coklat Bar", "kategori": "snack", "harga": 10000, "stok": 0},
    "H01": {"nama": "Sabun Mandi", "kategori": "household", "harga": 8000, "stok": 0},
  };

  print("=== INPUT STOK BARANG HEMART ===");
  katalog.forEach((kode, item) {
    stdout.write("Masukkan stok untuk ${item['nama']}: ");
    int? stok = int.tryParse(stdin.readLineSync() ?? '');
    katalog[kode]!["stok"] = stok ?? 0;
  });

  // === B. Input Keranjang Pelanggan ===
  Map<String, int> keranjang = {};
  print("\n=== INPUT PESANAN PELANGGAN ===");
  while (true) {
    stdout.write("Masukkan kode barang (atau 'selesai'): ");
    String kode = stdin.readLineSync()!.toUpperCase();
    if (kode == "SELESAI") break;

    if (!katalog.containsKey(kode)) {
      print("Kode tidak ditemukan!");
      continue;
    }

    stdout.write("Masukkan jumlah yang dibeli: ");
    int? qty = int.tryParse(stdin.readLineSync() ?? '');
    if (qty == null || qty <= 0) {
      print("Jumlah tidak valid!");
      continue;
    }

    keranjang[kode] = (keranjang[kode] ?? 0) + qty;
  }

  // === C. Input status member ===
  stdout.write("\nApakah pelanggan member? (y/n): ");
  bool member = (stdin.readLineSync() ?? '').toLowerCase() == 'y';

  // === D. Variabel total & ringkasan ===
  double totalBelanja = 0;
  double subtotalSnack = 0;
  double diskonSnack = 0;
  double diskonMember = 0;
  String voucher = "";
  List<String> alasanTolak = [];

  Map<String, double> subtotalPerItem = {};
  Map<String, int> qtyDitagih = {};

  // === E. Cetak header ===
  print("\n==============================================");
  print("           STRUK BELANJA HEMART");
  print("==============================================");
  print("${'Kode'.padRight(6)} | ${'Nama Barang'.padRight(18)} | ${'Qty(Diminta/Ditagih)'.padRight(20)} | ${'Harga'.padLeft(8)} | ${'Subtotal'.padLeft(10)}");
  print("-" * 75);

  // === F. Proses setiap item ===
  keranjang.forEach((kode, qty) {
    if (!katalog.containsKey(kode)) {
      alasanTolak.add("Kode $kode tidak ditemukan di katalog.");
      return;
    }

    var item = katalog[kode]!;
    String nama = item["nama"];
    String kategori = item["kategori"];
    int harga = item["harga"];
    int stok = item["stok"];

    if (stok < qty) {
      alasanTolak.add("Item ${item['nama']} ditolak (stok hanya $stok).");
      return;
    }

    // Promo beli 5 gratis 1 untuk minuman
    int qtyTagih = qty;
    if (kategori == "minuman" && qty >= 6) {
      int gratis = qty ~/ 6;
      qtyTagih = qty - gratis;
    }

    double subtotal = harga * qtyTagih.toDouble();
    if (kategori == "snack") subtotalSnack += subtotal;

    subtotalPerItem[kode] = subtotal;
    qtyDitagih[kode] = qtyTagih;
    totalBelanja += subtotal;

    print("${kode.padRight(6)} | ${nama.padRight(18)} | ${(qty.toString() + '/' + qtyTagih.toString()).padRight(20)} | ${'Rp${harga}'.padLeft(8)} | ${'Rp${subtotal.toStringAsFixed(0)}'.padLeft(10)}");
  });

  print("-" * 75);

  // === G. Diskon Snack ===
  if (subtotalSnack > 50000) {
    diskonSnack = subtotalSnack * 0.1;
    totalBelanja -= diskonSnack;
  }

  // === H. Diskon Member / Voucher ===
  if (totalBelanja > 150000) {
    if (member) {
      diskonMember = totalBelanja * 0.05;
      totalBelanja -= diskonMember;
    } else {
      if (totalBelanja > 200000) {
        voucher = "Voucher belanja Rp10.000 untuk kunjungan berikutnya.";
      }
    }
  }

  // === I. Kurangi stok barang valid ===
  subtotalPerItem.forEach((kode, _) {
    int qtyTagih = qtyDitagih[kode]!;
    katalog[kode]!["stok"] -= qtyTagih;
  });

  // === J. Total & Diskon ===
  if (diskonSnack > 0) print("Diskon Snack (10%)     : -Rp${diskonSnack.toStringAsFixed(0)}");
  if (diskonMember > 0) print("Diskon Member (5%)     : -Rp${diskonMember.toStringAsFixed(0)}");
  if (voucher.isNotEmpty) print(voucher);
  print("TOTAL BAYAR            : Rp${totalBelanja.toStringAsFixed(0)}");

  // === K. Item ditolak ===
  if (alasanTolak.isNotEmpty) {
    print("\nItem ditolak:");
    for (var a in alasanTolak) {
      print("- $a");
    }
  }

  // === L. Stok Akhir ===
  print("\n=== Stok Tersisa ===");
  katalog.forEach((kode, item) {
    print("${item['nama'].padRight(18)} : ${item['stok']}");
  });

  print("==============================================");
}
