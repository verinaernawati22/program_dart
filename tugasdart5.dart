import 'dart:io';

void main() {
  // a. Inisialisasi Map stok gudang
  Map<String, Map<String, Object>> gudang = {
    "A01": {"nama": "Earphone", "stok": 12, "harga": 99000},
    "A02": {"nama": "Smartwatch", "stok": 5, "harga": 250000},
    "A03": {"nama": "Powerbank", "stok": 8, "harga": 180000},
    "A04": {"nama": "Headset Gaming", "stok": 3, "harga": 320000},
    "A05": {"nama": "Charger", "stok": 10, "harga": 75000},
  };

  while (true) {
    print("\n=== MENU GUDANG GAWAI ===");
    print("1. Cari barang berdasarkan kode");
    print("2. Update stok barang");
    print("3. Tampilkan daftar barang mahal (>200000)");
    print("4. Cetak semua kode dan nama barang");
    print("5. Keluar");
    stdout.write("Pilih menu: ");
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        cariBarang(gudang);
        break;
      case '2':
        updateStok(gudang);
        break;
      case '3':
        tampilkanBarangMahal(gudang);
        break;
      case '4':
        cetakKodeDanNama(gudang);
        break;
      case '5':
        print("Terima kasih! Program selesai.");
        return;
      default:
        print("Pilihan tidak valid!");
    }
  }
}

// 1) Cari barang berdasarkan kode
void cariBarang(Map<String, Map<String, Object>> gudang) {
  stdout.write("Masukkan kode barang: ");
  String? kode = stdin.readLineSync();

  if (kode != null && gudang.containsKey(kode)) {
    var data = gudang[kode]!;
    print("\n=== Detail Barang ===");
    print("Kode : $kode");
    print("Nama : ${data['nama']}");
    print("Stok : ${data['stok']}");
    print("Harga: Rp ${data['harga']}");
  } else {
    print("Kode $kode tidak ditemukan!");
  }
}

// 2) Update stok (boleh negatif tapi tidak boleh membuat stok < 0)
void updateStok(Map<String, Map<String, Object>> gudang) {
  stdout.write("Masukkan kode barang: ");
  String? kode = stdin.readLineSync();

  if (kode == null || !gudang.containsKey(kode)) {
    print("Kode tidak ditemukan!");
    return;
  }

  stdout.write("Masukkan perubahan stok (contoh: 5 atau -3): ");
  int? perubahan = int.tryParse(stdin.readLineSync() ?? "");

  if (perubahan == null) {
    print("Input tidak valid!");
    return;
  }

  int stokSekarang = gudang[kode]!["stok"] as int;
  int stokBaru = stokSekarang + perubahan;

  if (stokBaru < 0) {
    print("Update ditolak! Stok tidak boleh negatif.");
  } else {
    gudang[kode]!["stok"] = stokBaru;
    print("Stok berhasil diperbarui. Stok sekarang: $stokBaru");
  }
}

// 3) Daftar barang mahal (>200000)
void tampilkanBarangMahal(Map<String, Map<String, Object>> gudang) {
  print("\n=== Barang dengan harga > 200000 ===");
  gudang.entries.forEach((entry) {
    if ((entry.value["harga"] as int) > 200000) {
      print(
          "${entry.key} - ${entry.value["nama"]} (Rp ${entry.value["harga"]}, stok: ${entry.value["stok"]})");
    }
  });
}

// 4) Cetak seluruh kode dan nama barang
void cetakKodeDanNama(Map<String, Map<String, Object>> gudang) {
  print("\n=== Daftar Kode dan Nama Barang ===");
  for (var kode in gudang.keys) {
    print("$kode → ${gudang[kode]!["nama"]}");
  }
}
