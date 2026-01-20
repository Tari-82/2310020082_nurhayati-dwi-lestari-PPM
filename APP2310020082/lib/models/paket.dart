class Paket {
  final int? paketId;
  final String harga;
  final int idPenjual;
  final String jenis;

  Paket({
    this.paketId,
    required this.harga,
    required this.idPenjual,
    required this.jenis,
  });

  factory Paket.fromJson(Map<String, dynamic> json) {
    return Paket(
      paketId: json['Paket_ID'],
      harga: json['Harga'],
      idPenjual: json['ID_Penjual'],
      jenis: json['jenis'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'Harga': harga, 'ID_Penjual': idPenjual, 'jenis': jenis};
  }
}
