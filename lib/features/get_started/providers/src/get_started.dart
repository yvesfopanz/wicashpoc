import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wi_cash/core/constants/constants.dart';
import 'package:wi_cash/core/models/src/country.dart';

import 'get_started_state.dart';

part 'get_started.g.dart';

@riverpod
class GetStarted extends _$GetStarted {
  List<String> get genderOptions => ['Male', 'Female', 'Other'];
  List<Country> get countries => availableCountries;

  @override
  GetStartedState build() {
    return GetStartedState();
  }

  void itemSelect(int index, int itemsLength) {
    if (index >= 0 && index < itemsLength) {
      state = state.copyWith(selectedItemIndex: index);
    }
  }

  void selectGender(String gender) {
    if (genderOptions.contains(gender)) {
      state = state.copyWith(selectedGender: gender);
    }
  }

  void selectCountry(Country country) {
    state = state.copyWith(selectedCountry: country);
  }

  void selectResidenceCountry(Country country) {
    state = state.copyWith(
      selectedCountry: country,
    );
  }

  void selectDateOfBirth(DateTime date) {
    state = state.copyWith(selectedDateOfBirth: date);
  }

  void setCameraInitialized(bool value) {
    state = state.copyWith(isCameraInitialized: value);
  }

  void toggleCameraSide() {
    state = state.copyWith(
      isFrontSide: !state.isFrontSide,
      isCameraInitialized: false,
    );
  }

  void updateZoomLevel(double zoom) {
    if (zoom >= 1.0 && zoom <= 3.0) {
      state = state.copyWith(zoomLevel: zoom);
    }
  }

  void setCapturing(bool isCapturing) {
    state = state.copyWith(isCapturing: isCapturing);
  }

  void imageCaptured(String path) {
    state = state.copyWith(capturedImagePath: path);
  }

  void resetCamera() {
    state = state.copyWith(
      isFrontSide: true,
      zoomLevel: 1.0,
      isCameraInitialized: false,
    );
  }
}
