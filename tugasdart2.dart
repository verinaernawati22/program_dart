import 'dart:io';

void main() {
  // Input nilai rata-rata
  stdout.write("Masukkan nilai rata-rata: ");
  int nilaiRata2 = int.parse(stdin.readLineSync()!);

  // Input pendapatan orang tua
  stdout.write("Masukkan pendapatan orang tua (Rp): ");
  int pendapatanOrtu = int.parse(stdin.readLineSync()!);

  // Input apakah punya prestasi
  stdout.write("Apakah memiliki prestasi? (ya/tidak): ");
  bool punyaPrestasi = stdin.readLineSync()!.toLowerCase() == "ya";

  String tingkatPrestasi = "";
  if (punyaPrestasi) {
    stdout.write("Masukkan tingkat prestasi (kota/provinsi/nasional): ");
    tingkatPrestasi = stdin.readLineSync()!.toLowerCase();
  }

  String status;
  String alasan;

  // Nested if-else
  if (nilaiRata2 >= 85) {
    if (punyaPrestasi && (tingkatPrestasi == "provinsi" || tingkatPrestasi == "nasional")) {
      status = "Diterima Penuh";
      alasan = "Nilai memenuhi dan memiliki prestasi minimal tingkat provinsi.";
    } else if (pendapatanOrtu < 5000000 || (punyaPrestasi && tingkatPrestasi == "kota")) {
      status = "Diterima Parsial";
      alasan = "Nilai memenuhi dan pendapatan/or prestasi tingkat kota sesuai syarat parsial.";
    } else {
      status = "Tidak Diterima";
      alasan = "Nilai cukup tapi pendapatan tinggi dan tidak ada prestasi yang memenuhi.";
    }
  } else {
    status = "Tidak Diterima";
    alasan = "Nilai rata-rata kurang dari 85.";
  }

  // Output hasil
  print("\n=== HASIL SELEKSI BEASISWA TALENTA ===");
  print("Status: $status");
  print("Alasan: $alasan");
}
