import 'package:wi_cash/core/models/src/country.dart';

class GetStartedState {
  final int selectedItemIndex;
  final bool isFrontSide;
  final double zoomLevel;
  final String? capturedImagePath;
  final String? selectedGender;
  final Country? selectedCountry;
  final DateTime? selectedDateOfBirth;
  final bool isCameraInitialized;
  final bool isCapturing;
  final bool isItemSelected;

  GetStartedState({
    this.selectedItemIndex = -1,
    this.isFrontSide = true,
    this.zoomLevel = 1.0,
    this.capturedImagePath,
    this.selectedGender,
    this.selectedCountry,
    this.selectedDateOfBirth,
    this.isCameraInitialized = false,
    this.isCapturing = false,
    this.isItemSelected = false,
  });

  GetStartedState copyWith({
    int? selectedItemIndex,
    bool? isFrontSide,
    double? zoomLevel,
    String? capturedImagePath,
    String? selectedGender,
    Country? selectedCountry,
    DateTime? selectedDateOfBirth,
    bool? isCameraInitialized,
    bool? isCapturing,
    bool? isItemSelected,
  }) {
    return GetStartedState(
      selectedItemIndex: selectedItemIndex ?? this.selectedItemIndex,
      isFrontSide: isFrontSide ?? this.isFrontSide,
      zoomLevel: zoomLevel ?? this.zoomLevel,
      capturedImagePath: capturedImagePath ?? this.capturedImagePath,
      selectedGender: selectedGender ?? this.selectedGender,
      selectedCountry: selectedCountry ?? this.selectedCountry,
      selectedDateOfBirth: selectedDateOfBirth ?? this.selectedDateOfBirth,
      isCameraInitialized: isCameraInitialized ?? this.isCameraInitialized,
      isCapturing: isCapturing ?? this.isCapturing,
      isItemSelected: isItemSelected ?? this.isItemSelected,
    );
  }
}
