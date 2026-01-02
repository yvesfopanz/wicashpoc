import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

class AppLogOutput extends LogOutput {
  @override
  void output(OutputEvent event) {
    for (String line in event.lines) {
      if (kDebugMode) {
        if (!line.contains('<asynchronous suspension>') || !line.contains('<anonymous closure>')) {
          final List<String> formattedLines = line.split('|');

          for (int index = 0; index < formattedLines.length; index++) {
            final String formattedLineItem = formattedLines[index];

            if (index == 0) {
              print(formattedLineItem);
            } else {
              print('│ $formattedLineItem');
            }
          }
        }
      }
    }
  }
}
