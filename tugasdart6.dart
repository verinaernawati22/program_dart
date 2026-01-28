import 'dart:io';

void main() {
  // 1. Input data
  stdout.write("Masukkan usia pengunjung: ");
  int usia = int.parse(stdin.readLineSync()!);

  stdout.write("Apakah hari ini akhir pekan? (Ya/Tidak): ");
  bool isAkhirPekan =
      stdin.readLineSync()!.trim().toLowerCase().startsWith('y');

  stdout.write("Apakah memiliki MemberCard? (Ya/Tidak): ");
  bool punyaMember =
      stdin.readLineSync()!.trim().toLowerCase().startsWith('y');

  // Variabel harga dasar
  double hargaDasar = 0;
  double hargaAkhir = 0;
  String kategori = "";
  double diskonMember = 0;

  // 2. Nested if berdasarkan usia → akhir pekan → member → minimum charge
  if (usia < 6) {
    kategori = "Gratis (anak di bawah 6 tahun)";
    hargaDasar = 0;
    hargaAkhir = 0;
  } else if (usia <= 17) {
    kategori = "Pelajar";
    hargaDasar = 40000;

    if (isAkhirPekan) {
      hargaDasar *= 1.2; // tambah 20%
    }

    if (punyaMember) {
      diskonMember = 0.1 * hargaDasar;
      hargaDasar -= diskonMember;
    }

    if (hargaDasar < 30000) {
      hargaDasar = 30000; // minimum charge
    }

    hargaAkhir = hargaDasar;
  } else if (usia <= 60) {
    kategori = "Dewasa";
    hargaDasar = 60000;

    if (isAkhirPekan) {
      hargaDasar *= 1.2;
    }

    if (punyaMember) {
      diskonMember = 0.1 * hargaDasar;
      hargaDasar -= diskonMember;
    }

    if (hargaDasar < 30000) {
      hargaDasar = 30000;
    }

    hargaAkhir = hargaDasar;
  } else {
    kategori = "Lansia";
    hargaDasar = 50000;

    if (isAkhirPekan) {
      hargaDasar *= 1.2;
    }

    if (punyaMember) {
      diskonMember = 0.1 * hargaDasar;
      hargaDasar -= diskonMember;
    }

    if (hargaDasar < 30000) {
      hargaDasar = 30000;
    }

    hargaAkhir = hargaDasar;
  }

  // 3. Output hasil
  print("\n=== RINCIAN TIKET SERULAND ===");
  print("Kategori          : $kategori");

  if (kategori != "Gratis (anak di bawah 6 tahun)") {
    print("Akhir Pekan       : ${isAkhirPekan ? 'Ya (+20%)' : 'Tidak'}");
    print("MemberCard        : ${punyaMember ? 'Ya (-10%)' : 'Tidak'}");
    print("Harga Akhir       : Rp ${hargaAkhir.toStringAsFixed(0)}");
  } else {
    print("Total Bayar       : Gratis");
  }
}
