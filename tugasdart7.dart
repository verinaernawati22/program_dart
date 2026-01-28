import 'dart:io';

void main() {
  // Nama hari (Senin–Minggu)
  List<String> hari = [
    "Senin",
    "Selasa",
    "Rabu",
    "Kamis",
    "Jumat",
    "Sabtu",
    "Minggu"
  ];

  // List untuk menyimpan input
  List<int> aqiMingguan = [];
  List<bool> acaraLuarRuang = [];

  // Input data manual
  print("=== INPUT DATA AQI MINGGUAN KOTA SEHATJAYA ===");
  for (int i = 0; i < hari.length; i++) {
    stdout.write("Masukkan AQI untuk hari ${hari[i]}: ");
    int aqi = int.parse(stdin.readLineSync()!);
    aqiMingguan.add(aqi);

    stdout.write("Apakah ada acara luar ruang? (ya/tidak): ");
    bool acara = stdin.readLineSync()!.trim().toLowerCase().startsWith('y');
    acaraLuarRuang.add(acara);

    print(""); // spasi antar hari
  }

  // Variabel ringkasan
  int jumlahBaik = 0;
  int jumlahSedang = 0;
  int jumlahSensitif = 0;
  int jumlahTidakSehat = 0;
  int totalAqi = 0;

  int streakBaik = 0;
  int maxStreakBaik = 0;

  print("\n=== LAPORAN AQI MINGGUAN KOTA SEHATJAYA ===\n");
  print("Hari\t\tAQI\tKategori\t\t\tRekomendasi");

  // Loop proses data
  for (int i = 0; i < aqiMingguan.length; i++) {
    int aqi = aqiMingguan[i];
    bool adaAcara = acaraLuarRuang[i];
    String kategori = "";
    String rekomendasi = "-";

    // Nested if kategori
    if (aqi <= 50) {
      kategori = "Baik";
      jumlahBaik++;
      streakBaik++;
      if (streakBaik > maxStreakBaik) maxStreakBaik = streakBaik;
    } else {
      streakBaik = 0; // reset streak kalau bukan Baik

      if (aqi <= 100) {
        kategori = "Sedang";
        jumlahSedang++;

        if (adaAcara) {
          rekomendasi = "Masker dianjurkan";
        }
      } else if (aqi <= 150) {
        kategori = "Tidak Sehat (Sensitif)";
        jumlahSensitif++;
      } else {
        kategori = "Tidak Sehat";
        jumlahTidakSehat++;

        // Akhir pekan → Sabtu/Minggu
        if (hari[i] == "Sabtu" || hari[i] == "Minggu") {
          rekomendasi = "Pertimbangkan di rumah";
        }
      }
    }

    totalAqi += aqi;

    // Output per hari
    print("${hari[i].padRight(8)}\t$aqi\t${kategori.padRight(25)}$rekomendasi");
  }

  // Ringkasan
  double rataRata = totalAqi / aqiMingguan.length;

  print("\n=== RINGKASAN MINGGUAN ===");
  print("Jumlah hari 'Baik'                    : $jumlahBaik");
  print("Jumlah hari 'Sedang'                  : $jumlahSedang");
  print("Jumlah hari 'Tidak Sehat (Sensitif)'  : $jumlahSensitif");
  print("Jumlah hari 'Tidak Sehat'             : $jumlahTidakSehat");
  print("Rata-rata AQI Mingguan                : ${rataRata.toStringAsFixed(2)}");
  print("Streak terpanjang hari 'Baik'         : $maxStreakBaik hari berturut-turut");
}
