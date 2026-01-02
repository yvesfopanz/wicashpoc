import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'splash.g.dart';

@riverpod
class Splash extends _$Splash {
  @override
  bool build() {
    return true;
  }

  void toggle() {
    state = !state;
  }
}
