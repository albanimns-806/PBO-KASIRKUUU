// RUN 1 :
// void main() {
//   String namaProduk = 'Nasi Goreng';
//   String kategori = 'Makanan Berat';
//   double harga = 15000;
//   int stok = 20;
//   bool tersedia = stok > 0;
//   print('Nama: $namaProduk');
//   print('Kategori: $kategori');
//   print('Harga: Rp$harga');
//   print('Stok: $stok');
//   print('Tersedia: $tersedia');
// }

// RUN 2 :
// import 'models/produk.dart';
// void main() {
//   final nasiGoreng = Produk.restok('MKN001', 'Nasi Goreng', 'Makanan Berat',  15000, 20);
//   final esJeruk = Produk.baru('MNM001', 'Es Jeruk', 'Minuman Dingin', 5000);
//
//   print('${nasiGoreng.nama}: stok ${nasiGoreng.stok}, tersedia: ${nasiGoreng.tersedia}');
//   print('${esJeruk.nama}: stok ${esJeruk.stok}, tersedia: ${esJeruk.tersedia}');
// }

// RUN 3 :
// import 'models/produk.dart';
// void main() {
//   final nasiGoreng = Produk.restok(
//       'MKN001', 'Nasi Goreng', 'Makanan Berat', 15000, 20);
//
//   print(nasiGoreng.tampilkanInfo('Menu: '));
//   nasiGoreng.tambahStok(5, 'Kiriman Pagi');
//   nasiGoreng.aturDiskon(persen: 10, alasan: 'promo akhir pekan');
//   print(nasiGoreng.cetakStruk());
// }

// RUN 4 :
// import 'models/transaksi.dart';
// import 'models/keranjang.dart';
// import 'models/kasir.dart';
// import 'models/item_transaksi.dart';
//
// final kategoriUnik = <String>{};
// kategoriUnik.add('Makanan Berat');
// kategoriUnik.add('Minuman Dingin');
// kategoriUnik.add('Makanan Berat'); // duplikat, akan diabaikan
// print(kategoriUnik); // hanya 2 elemen

// RUN 5 :
// final p = Produk('X', 'Test', 'Test', 1000, 1); // akan MERAH — error!

// RUN 7 :
// import 'models/produk.dart';
// import 'models/produk_makanan.dart';
// import 'models/produk_minuman.dart';
//
// void main() {
//   final List<Produk> katalog = [
//     ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 10),
//     ProdukMinuman.restok('MNM001', 'Es Teh Manis', 5000, 20),
//   ];
// // Loop yang SAMA, method yang SAMA namanya, tapi hasil BEDA per jenis produk.
//   for (final produk in katalog) {
//   print('${produk.nama}: pajak Rp${produk.hitungPajak()}');
//   }
// }

// RUN 10 :
// import '/models/models.dart';
//
// void main() {
//   final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 2);
//   final keranjang = Keranjang()..tambah(produk, jumlah: 5); // sengaja melebihi stok
// }
//   try {
//     final transaksi = keranjang.checkout();
//     print('Checkout berhasil: ${transaksi.idTransaksi}');
//   } on StokTidakCukupException catch (e) {
//     print('Gagal: ${e.pesan}');
//   } on KeranjangKosongException catch (e) {
//     print('Gagal: ${e.pesan}');
//   } finally {
//     print('Proses checkout selesai diproses.'); // selalu jalan, berhasil atau gagal
//   }

// RUN 10 :
import '/models/models.dart';

void main() {
  // Contoh objek produk
  final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 5);

  // RUN 10 :
  // Sebelum diisi (bernilai null) -> mencetak: Belum ada catatan
  print(produk.catatan ?? 'Belum ada catatan');

  // Mengisi stok sekaligus catatan
  produk.tambahStok(10, 'Restok dari supplier');
  print(produk.catatan ?? 'Belum ada catatan');
}