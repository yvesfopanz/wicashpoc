import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wi_cash/features/card_management/card_management.dart';

part 'card_balance_service.g.dart';

@Riverpod(keepAlive: true)
class CardBalanceService extends _$CardBalanceService {
  @override
  FutureOr<CardBalanceResponseModel?> build() async {
    return null;
  }

  Future<CardBalanceResult> getCardBalance({
    required int accountId,
  }) async {
    state = const AsyncLoading();

    try {
      final repository = ref.read(cardRepositoryProvider);

      final resultModel = await repository.fetchBalance(accountId: accountId);

      state = AsyncData(resultModel);
      return CardBalanceResult.success(resultModel);
    } on CardAuthException catch (e) {
      state = AsyncError(e.message, StackTrace.current);
      return CardBalanceResult.failure(e.message);
    } on CardServerException catch (e) {
      state = AsyncError(e.message, StackTrace.current);
      return CardBalanceResult.failure(e.message);
    } catch (e, st) {
      final msg = e is CardBusinessException ? e.message : e.toString();
      state = AsyncError(msg, st);
      return CardBalanceResult.failure(msg);
    }
  }
}
