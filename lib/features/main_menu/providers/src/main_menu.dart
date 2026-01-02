import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'main_menu.g.dart';

@riverpod
class MainMenuIndex extends _$MainMenuIndex {
  @override
  int build() {
    return 0;
  }

  void selectPage(int index) {
    state = index;
  }
}
