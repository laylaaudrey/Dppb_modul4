class Pegawai {
  void kerja() {
    print("Pegawai bekerja...");
  }
}

class Programmer extends Pegawai {
  @override
  void kerja() {
    print("Programmer menulis kode...");
  }
}

class Designer extends Pegawai {
  @override
  void kerja() {
    print("Designer membuat UI/UX...");
  }
}

// Tambahan class Manager
class Manager extends Pegawai {
  @override
  void kerja() {
    print("Manager mengatur tim dan membuat strategi...");
  }
}

void main() {
  List<Pegawai> daftar = [Programmer(), Designer(), Manager(), Pegawai()];
  for (var p in daftar) {
    p.kerja();
  }
}
