import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wi_cash/core/core.dart';

part 'sid.g.dart';

@Riverpod(keepAlive: true)
class SessionId extends _$SessionId {
  @override
  Future<String?> build() async {
    return AppPrefs.getSessionId();
  }

  Future<void> setSessionId(String sid) async {
    await AppPrefs.saveSessionId(sid);

    state = AsyncData(sid);
  }

  Future<void> clearSessionId() async {
    await AppPrefs.clearSessionId();

    state = AsyncData(null);
  }
}
