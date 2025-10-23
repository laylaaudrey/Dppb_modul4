import 'dart:io';

void main() {
  // Input pertama: N dan M
  var nm = stdin.readLineSync()!.split(' ').map(int.parse).toList();
  int n = nm[0]; // jumlah pohon
  int m = nm[1]; // kayu minimum yang dibutuhkan

  // Input kedua: tinggi pohon
  var tinggi = stdin.readLineSync()!.split(' ').map(int.parse).toList();

  int kiri = 0;
  int kanan = tinggi.reduce((a, b) => a > b ? a : b);
  int hasil = -1;

  // Binary search sederhana
  while (kiri <= kanan) {
    int tengah = (kiri + kanan) ~/ 2;
    int totalKayu = 0;

    for (var t in tinggi) {
      if (t > tengah) totalKayu += t - tengah;
    }

    if (totalKayu >= m) {
      hasil = tengah; // simpan kandidat
      kiri = tengah + 1; // cari batas lebih tinggi
    } else {
      kanan = tengah - 1; // batas terlalu tinggi, kurangi
    }
  }

  print(hasil);
}
