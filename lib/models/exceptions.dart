class StokTidakCukupException implements Exception {
  final String pesan;
  StokTidakCukupException(this.pesan);

  @override
  String toString() => 'Stok Tidak Cukup Exception: $pesan';
}
class KeranjangKosongException implements Exception {
  final String pesan;
  KeranjangKosongException(this.pesan);

  @override
  String toString() => 'Keranjang Kosong Exception: $pesan';
}