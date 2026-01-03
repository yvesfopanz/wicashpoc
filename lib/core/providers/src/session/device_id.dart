import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wi_cash/core/core.dart';

part 'device_id.g.dart';

@Riverpod(keepAlive: true)
class DeviceId extends _$DeviceId {
  @override
  Future<String?> build() async {
    return AppPrefs.getDeviceId();
  }
}
