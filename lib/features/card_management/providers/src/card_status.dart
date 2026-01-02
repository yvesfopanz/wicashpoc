import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wi_cash/core/core.dart';

part 'card_status.g.dart';

@riverpod
class CardStatus extends _$CardStatus {
  @override
  Future<String> build() async {
    final savedStatus = await AppPrefs.getCardStatus();
    return savedStatus ?? 'Active';
  }

  Future<void> setStatus(String newStatus) async {
    state = AsyncData(newStatus);
    await AppPrefs.setCardStatus(newStatus);
  }
}
