class Kendaraan {
  void jalan() {
    print("Kendaraan sedang berjalan");
  }
}

class Mobil extends Kendaraan {
  void klakson() {
    print("Mobil membunyikan klakson: Tin tin!");
  }
}

class Motor extends Kendaraan {
  @override
  void jalan() {
    print("Motor melaju di jalan raya");
  }

  void bunyiMesin() {
    print("Motor berbunyi: Brummm!");
  }
}

// Tambahan class Pesawat
class Pesawat extends Kendaraan {
  void jalan() {
    print("Pesawat bergerak di landasan...");
  }

  void terbang() {
    print("Pesawat sedang terbang di langit!");
  }
}

void main() {
  print("=== Kode A ===");
  var k = Kendaraan();
  k.jalan();
  var m = Mobil();
  m.jalan();
  m.klakson();

  print("\n=== Kode B ===");
  var motor = Motor();
  motor.jalan();
  motor.bunyiMesin();

  print("\n=== Tambahan: Pesawat ===");
  var p = Pesawat();
  p.jalan();
  p.terbang();
}
