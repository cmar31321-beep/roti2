import 'dart:io';
import 'roti.dart';
import 'rotimanis.dart';
import 'rotitawar.dart';

List<Roti> katalog = [];
int nomor = 1;

void main() {
  while (true) {
    tampilmenu();
    stdout.write('Pilih menu (1/2/3): ');
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        tambahproduk();
        break;
      case '2':
        lihatproduk();
        break;
      case '3':
        hapusproduk();
        break;
      default:
        print('Pilihan tidak valid.');
    }
    print('');
  }
}

void tampilmenu() {
  print('--Supermarket Apa Adanya--');
  print('(1) Tambah Produk');
  print('(2) Lihat Produk');
  print('(3) Hapus Produk');
}

void tambahproduk() {
  print('\n--- Tambah Produk Roti ---');
  print('(1) Roti Manis');
  print('(2) Roti Tawar');
  stdout.write('Pilih jenis produk (1/2): ');
  String? jenis = stdin.readLineSync();

  if (jenis == '1') {
    stdout.write('Masukkan Nama Roti: ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Masukkan Harga Roti: ');
    double harga = double.tryParse(stdin.readLineSync() ?? '0') ?? 0.0;

    print('Pilih Topping: (1) Cokelat / (2) Keju');
    stdout.write('Masukkan pilihan topping: ');
    String? pilihTopping = stdin.readLineSync();
    String topping = '';
    if (pilihTopping == '1') {
      topping = 'Cokelat';
    } else if (pilihTopping == '2') {
      topping = 'Keju';
    }

    stdout.write('Apakah ada diskon? (ya/tidak): ');
    String adaDiskon = (stdin.readLineSync() ?? '').trim().toLowerCase();

    int persen = 0;
    if (adaDiskon == 'ya') {
      stdout.write('Masukkan persentase diskon (angka tanpa %): ');
      persen = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
    }

    Rotimanis item = Rotimanis(
      id: nomor,
      nama: nama,
      harga: harga,
      topping: topping,
    );

    if (persen > 0) {
      item.sethargadiskon = item.hargaDiskon(persen, harga);
    }

    katalog.add(item);
    nomor++;
    print('Produk berhasil ditambahkan');
  } else if (jenis == '2') {
    stdout.write('Masukkan Nama Roti Tawar: ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Masukkan Harga Roti Tawar: ');
    double harga = double.tryParse(stdin.readLineSync() ?? '0') ?? 0.0;

    stdout.write('Masukkan Jenis Potongan (Utuh/Iris): ');
    String potongan = stdin.readLineSync() ?? '';

    Rotitawar item = Rotitawar(
      id: nomor,
      nama: nama,
      harga: harga,
      potongan: potongan,
    );

    katalog.add(item);
    nomor++;
    print('Produk berhasil ditambahkan');
  } else {
    print('Jenis produk tidak valid.');
  }
}

void lihatproduk() {
  print('\n--- Daftar Produk Roti ---');
  if (katalog.isEmpty) {
    print('Katalog masih kosong');
    return;
  }

  for (int i = 0; i < katalog.length; i++) {
    int noUrut = i + 1;
    Roti element = katalog[i];

    if (element is Rotimanis) {
      String infoDiskon = element.gethargadiskon > 0
          ? '${element.gethargadiskon}'
          : 'Tidak ada Diskon';
      print(
        '$noUrut. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.gettopping} | $infoDiskon',
      );
    } else if (element is Rotitawar) {
      print(
        '$noUrut. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getpotongan}',
      );
    }
  }
}

void hapusproduk() {
  lihatproduk();
  if (katalog.isEmpty) return;

  stdout.write('\nMasukkan ID produk yang ingin dihapus: ');
  int? targetId = int.tryParse(stdin.readLineSync() ?? '');

  int indexDitemukan = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == targetId) {
      indexDitemukan = i;
      break;
    }
  }

  if (indexDitemukan == -1) {
    print('Produk tidak ada dalam list');
  } else {
    String namaProduk = katalog[indexDitemukan].getnama;
    stdout.write('Apakah Anda yakin hapus produk $namaProduk? (ya/tidak): ');
    String konfirmasi = (stdin.readLineSync() ?? '').trim().toLowerCase();

    if (konfirmasi == 'ya') {
      katalog.removeAt(indexDitemukan);
      print('Produk berhasil dihapus');
    } else {
      print('Produk tidak jadi dihapus');
    }
  }
}