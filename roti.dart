abstract class Roti {
  int _id;
  String _nama;
  double _harga;

  Roti({required int id, required String nama, required double harga})
      : _id = id,
        _nama = nama,
        _harga = harga;

  int get getid => _id;
  String get getnama => _nama;
  double get getharga => _harga;

  set setid(int val) => _id = val;
  set setnama(String val) => _nama = val;
  set setharga(double val) => _harga = val;
}