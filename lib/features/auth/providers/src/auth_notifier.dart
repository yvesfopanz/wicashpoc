import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wi_cash/features/auth/auth.dart';

part 'auth_notifier.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() {
    return AuthState();
  }

  void validatePhoneNumber(String phone) {
    state = state.copyWith(isPhoneValid: phone.length >= 10);
  }

  void validateLoginPhoneNumber(String phone) {
    state = state.copyWith(isLoginPhoneValid: phone.length >= 10);
  }

  void verifyOTP(String otp) {
    state = state.copyWith(isOTPVerified: otp.length >= 5);
  }

  void verifyAddPin(String pinCode) {
    state = state.copyWith(isAddPinCode: pinCode.length >= 5);
  }

  void verifyConfirmPinCode(String pinCode) {
    state = state.copyWith(isConfirmPinCode: pinCode.length >= 5);
  }

  void verifyLoginPin(String pinCode) {
    state = state.copyWith(isLoginPin: pinCode.length >= 5);
  }
}
