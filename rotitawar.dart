import 'roti.dart';

class Rotitawar extends Roti {
  String _potongan;

  Rotitawar({
    required super.id,
    required super.nama,
    required super.harga,
    required String potongan,
  }) : _potongan = potongan;

  String get getpotongan => _potongan;
  set setpotongan(String val) => _potongan = val;
}