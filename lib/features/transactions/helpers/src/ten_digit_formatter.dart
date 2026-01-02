import 'package:flutter/services.dart';

class TenDigitCardFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // 1. Remove any existing spaces or non-digits to get raw numbers
    String newText = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    // 2. Limit strict length to 10 digits (based on your hint pattern)
    if (newText.length > 10) {
      newText = newText.substring(0, 10);
    }

    // 3. Construct the formatted string
    final buffer = StringBuffer();
    for (int i = 0; i < newText.length; i++) {
      buffer.write(newText[i]);

      // Add a space after the 3rd, 6th, and 9th digit
      // Indices are 0-based: 2 is 3rd, 5 is 6th, 8 is 9th
      if ((i == 2 || i == 5 || i == 8) && i != newText.length - 1) {
        buffer.write(' ');
      }
    }

    final resultString = buffer.toString();

    // 4. Return the new value and keep the cursor at the end
    return TextEditingValue(
      text: resultString,
      selection: TextSelection.collapsed(offset: resultString.length),
    );
  }
}
