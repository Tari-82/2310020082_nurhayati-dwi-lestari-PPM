class Penjual {
  final int? id;
  final String username;
  final String namaPenjual;
  final String telp;
  final String alamat;
  final String? photo;
  final String? password; // hanya untuk tambah

  Penjual({
    this.id,
    required this.username,
    required this.namaPenjual,
    required this.telp,
    required this.alamat,
    this.photo,
    this.password,
  });

  // ================= DARI API =================
  factory Penjual.fromJson(Map<String, dynamic> json) {
    return Penjual(
      id: json['id'],
      username: json['username'],
      namaPenjual: json['nama_penjual'],
      telp: json['telp'],
      alamat: json['alamat'],
      photo: json['photo'],
    );
  }

  // ================= UNTUK TAMBAH DATA =================
  Map<String, dynamic> toJsonCreate() {
    return {
      'username': username,
      'password': password,
      'nama_penjual': namaPenjual,
      'telp': telp,
      'alamat': alamat,
      'photo': photo,
    };
  }

  // ================= UNTUK UPDATE DATA =================
  Map<String, dynamic> toJsonUpdate() {
    return {
      'nama_penjual': namaPenjual,
      'telp': telp,
      'alamat': alamat,
    };
  }
}
