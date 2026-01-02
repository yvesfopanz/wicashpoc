class AuthState {
  final bool isPhoneValid;
  final bool isLoginPhoneValid;
  final bool isOTPVerified;
  final bool isAddPinCode;
  final bool isConfirmPinCode;
  final bool isLoginPin;

  AuthState({
    this.isPhoneValid = false,
    this.isLoginPhoneValid = false,
    this.isOTPVerified = false,
    this.isAddPinCode = false,
    this.isConfirmPinCode = false,
    this.isLoginPin = false,
  });

  AuthState copyWith({
    bool? isPhoneValid,
    bool? isLoginPhoneValid,
    bool? isOTPVerified,
    bool? isAddPinCode,
    bool? isConfirmPinCode,
    bool? isLoginPin,
  }) {
    return AuthState(
      isPhoneValid: isPhoneValid ?? this.isPhoneValid,
      isLoginPhoneValid: isLoginPhoneValid ?? this.isLoginPhoneValid,
      isOTPVerified: isOTPVerified ?? this.isOTPVerified,
      isAddPinCode: isAddPinCode ?? this.isAddPinCode,
      isConfirmPinCode: isConfirmPinCode ?? this.isConfirmPinCode,
      isLoginPin: isLoginPin ?? this.isLoginPin,
    );
  }
}
