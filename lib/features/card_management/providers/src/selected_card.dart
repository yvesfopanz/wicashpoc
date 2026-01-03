import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'selected_card.g.dart';

@riverpod
class SelectedCard extends _$SelectedCard {
  @override
  int? build() {
    return null;
  }

  void setAccountId(int id) {
    state = id;
  }
}
