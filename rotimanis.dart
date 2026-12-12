import 'roti.dart';
import 'diskon.dart';

class Rotimanis extends Roti with Diskon {
  String _topping;

  Rotimanis({
    required super.id,
    required super.nama,
    required super.harga,
    required String topping,
  }) : _topping = topping;

  String get gettopping => _topping;
  set settopping(String val) => _topping = val;
}