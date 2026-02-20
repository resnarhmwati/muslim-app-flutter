import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class RupiahInputFormatter extends TextInputFormatter {
  final NumberFormat _format =
      NumberFormat.decimalPattern('id');

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) return newValue;

    final digits = newValue.text.replaceAll('.', '');
    final number = int.tryParse(digits);

    if (number == null) return oldValue;

    final newText = _format.format(number);

    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(
        offset: newText.length,
      ),
    );
  }
}

/// FORMAT RUPIAH UNTUK DISPLAY
String formatRupiah(int number) {
  final f = NumberFormat.decimalPattern('id');
  return "Rp ${f.format(number)}";
}