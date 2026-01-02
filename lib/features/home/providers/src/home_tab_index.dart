import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_tab_index.g.dart';

@riverpod
class HomeTabIndex extends _$HomeTabIndex {
  @override
  int build() {
    return 0;
  }

  void onTabSelected(int index) => state = index;
}
