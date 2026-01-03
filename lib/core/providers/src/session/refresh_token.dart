import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wi_cash/core/core.dart';

part 'refresh_token.g.dart';

@Riverpod(keepAlive: true)
class RefreshToken extends _$RefreshToken {
  @override
  Future<String?> build() async {
    return AppPrefs.getRefreshToken();
  }

  Future<void> setRefreshToken(String token) async {
    await AppPrefs.saveRefreshToken(token);
    state = AsyncData(token);
  }

  Future<void> clearRefreshToken() async {
    await AppPrefs.clearRefreshToken();

    state = AsyncData(null);
  }
}
