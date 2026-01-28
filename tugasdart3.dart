import 'dart:io';

void main() {
  // Input kode layanan (1 karakter)
  stdout.write("Masukkan kode layanan (S/E/R/H): ");
  String? kode = stdin.readLineSync();

  String layanan;
  String estimasi;
  int biayaTambahan;

  // Gunakan switch untuk menentukan layanan dan biaya
  switch (kode?.toUpperCase()) {
    case 'S':
      layanan = "Same Day";
      estimasi = "Sampai dalam 1 hari";
      biayaTambahan = 25000;
      break;

    case 'E':
      layanan = "Express";
      estimasi = "Sampai dalam 1–2 hari";
      biayaTambahan = 15000;
      break;

    case 'R':
      layanan = "Reguler";
      estimasi = "Sampai dalam 2–4 hari";
      biayaTambahan = 8000;
      break;

    case 'H':
      layanan = "Hemat";
      estimasi = "Sampai dalam 3–7 hari";
      biayaTambahan = 0;
      break;

    default:
      layanan = "Kode tidak dikenal";
      estimasi = "-";
      biayaTambahan = 0;
      break;
  }

  // Output hasil
  print("\n=== INFORMASI LAYANAN KURIRKITA ===");
  print("Kode Layanan   : ${kode?.toUpperCase()}");
  print("Jenis Layanan  : $layanan");
  print("Estimasi Waktu : $estimasi");
  print("Biaya Tambahan : Rp $biayaTambahan");
}
