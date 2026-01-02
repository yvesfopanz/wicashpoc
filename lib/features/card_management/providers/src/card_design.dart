import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

part 'card_design.g.dart';

@riverpod
class CardDesign extends _$CardDesign {
  @override
  Future<CardType> build() async {
    final savedDesign = await AppPrefs.getCardDesign();

    if (savedDesign == 'gold') return CardType.gold;
    if (savedDesign == 'platinum') return CardType.platinum;
    return CardType.premium;
  }

  Future<void> setDesign(CardType type) async {
    state = AsyncData(type);
    await AppPrefs.saveCardDesign(type.name);
  }
}
