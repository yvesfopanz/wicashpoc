import 'package:wi_cash/core/constants/app_paddings.dart';
import 'package:wi_cash/core/constants/app_sizes.dart';

class AppContext {
  static AppContext? _current;

  static AppContext get current {
    if (_current == null) {
      throw Exception('AppContext has not been initialized');
    }
    return _current!;
  }

  AppContext._();

  static AppContext initCurrent() {
    _current ??= AppContext._();
    return _current!;
  }

  final sizes = AppSizes();
  final paddings = AppPadding();
}
