import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/models/src/physical_card_model.dart';

part 'physical_cards.g.dart';

@riverpod
class PhysicalCards extends _$PhysicalCards {
  @override
  FutureOr<List<PhysicalCardModel>> build() async {
    final List<String>? savedCards = await AppPrefs.getPhysicalCards();
    if (savedCards != null) {
      try {
        return savedCards.map((e) => PhysicalCardModel.fromJson(jsonDecode(e))).toList();
      } catch (e) {
        print("❌ Error decoding saved cards: $e");
        return [];
      }
    }
    return [];
  }

  Future<void> addCard(String accountId, double balance) async {
    print("➕ Provider: Adding card $accountId");

    final currentList = state.value ?? [];

    // Check Duplicate
    if (currentList.any((element) => element.accountId == accountId)) {
      throw Exception("Card already added");
    }

    final newCard = PhysicalCardModel(
      accountId: accountId,
      balance: balance,
    );

    final newList = [...currentList, newCard];

    // Update State First (UI updates immediately)
    state = AsyncData(newList);
    print("✅ Provider: State Updated. Count: ${newList.length}");

    //  Save to Storage
    try {
      final List<String> stringList = newList.map((e) => jsonEncode(e.toJson())).toList();
      await AppPrefs.savePhysicalCards(stringList);
      print("💾 Provider: Saved to AppPrefs");
    } catch (e) {
      print("❌ Provider: Save Failed: $e");
    }
  }
}
