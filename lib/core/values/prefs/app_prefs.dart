import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPrefs {
  static AndroidOptions _getAndroidOptions() => const AndroidOptions(encryptedSharedPreferences: true);

  static IOSOptions _getIosOptions() => const IOSOptions(accessibility: KeychainAccessibility.first_unlock);

  static final FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: _getAndroidOptions(),
    iOptions: _getIosOptions(),
  );

  static final SharedPreferencesAsync _prefsAsync = SharedPreferencesAsync();

  /// DEVICE ID
  static Future<String?> getDeviceId() async {
    return await _prefsAsync.getString(_AppPrefKeys.deviceId);
  }

  static Future<void> setDeviceId(String value) async {
    return await _prefsAsync.setString(_AppPrefKeys.deviceId, value);
  }

  static Future<void> removeDeviceId() async {
    return await _prefsAsync.remove(_AppPrefKeys.deviceId);
  }

  /// SESSION ID
  static Future<String?> getSessionId() async {
    return await _storage.read(key: _AppPrefKeys.accessToken);
  }

  static Future<void> saveSessionId(String value) async {
    return await _storage.write(key: _AppPrefKeys.accessToken, value: value);
  }

  static Future<void> clearSessionId() async {
    return await _storage.delete(key: _AppPrefKeys.accessToken);
  }

  /// REFRESH TOKEN
  static Future<String?> getRefreshToken() async {
    return await _storage.read(key: _AppPrefKeys.refreshToken);
  }

  static Future<void> saveRefreshToken(String value) async {
    return await _storage.write(
      key: _AppPrefKeys.refreshToken,
      value: value,
    );
  }

  static Future<void> clearRefreshToken() async {
    return await _storage.delete(key: _AppPrefKeys.refreshToken);
  }

  /// --- VIRTUAL CARD ACCOUNT ID ---
  // Save Account ID
  static Future<void> saveVirtualAccountId(String id) async {
    return await _storage.write(key: _AppPrefKeys.virtualAccountId, value: id);
  }

  // Get Account ID
  static Future<String?> getVirtualAccountId() async {
    return await _storage.read(key: _AppPrefKeys.virtualAccountId);
  }

  // Clear Account ID (Logout ya Card Delete par)
  static Future<void> clearVirtualAccountId() async {
    return await _storage.delete(key: _AppPrefKeys.virtualAccountId);
  }

  // Save Last 4 Digits
  static Future<void> saveLast4Digits(String digits) async {
    return await _storage.write(key: _AppPrefKeys.cardLast4, value: digits);
  }

  // Get Last 4 Digits
  static Future<String?> getLast4Digits() async {
    return await _storage.read(key: _AppPrefKeys.cardLast4);
  }

  // Clear function update
  static Future<void> clearVirtualCardData() async {
    await _storage.delete(key: _AppPrefKeys.virtualAccountId);
    await _storage.delete(key: _AppPrefKeys.cardLast4);
  }

  /// Get Status
  static Future<String?> getCardStatus() async {
    return await _prefsAsync.getString(_AppPrefKeys.cardStatus);
  }

  /// Set Status
  static Future<void> setCardStatus(String status) async {
    return await _prefsAsync.setString(_AppPrefKeys.cardStatus, status);
  }

  /// Clear Status
  static Future<void> removeCardStatus() async {
    return await _prefsAsync.remove(_AppPrefKeys.cardStatus);
  }

  /// --- CARD DESIGN (LOCAL ONLY) ---
  static Future<void> saveCardDesign(String designKey) async {
    return await _storage.write(key: _AppPrefKeys.cardDesign, value: designKey);
  }

  static Future<String?> getCardDesign() async {
    return await _storage.read(key: _AppPrefKeys.cardDesign);
  }

  static Future<void> removeCardDesign() async {
    return await _storage.delete(key: _AppPrefKeys.cardDesign);
  }

  /// --- PHYSICAL CARDS (LOCAL LIST) ---
  // static Future<void> savePhysicalCards(List<String> cardsJson) async {
  //   return await _storage.write(
  //     key: _AppPrefKeys.physicalCards,
  //     value: cardsJson.join('|'),
  //   );
  // }
  static Future<void> savePhysicalCards(List<String> cardsJson) async {
    // Use setStringList from SharedPreferencesAsync
    await _prefsAsync.setStringList(_AppPrefKeys._physicalCardsKey, cardsJson);
  }

  static Future<List<String>?> getPhysicalCards() async {
    return await _prefsAsync.getStringList(_AppPrefKeys._physicalCardsKey);
  }

  static Future<void> clearPhysicalCards() async {
    return await _prefsAsync.remove(_AppPrefKeys._physicalCardsKey);
  }
}

class _AppPrefKeys {
  static String deviceId = 'DEVICE_ID';
  static String accessToken = 'SESSION_ID';
  static String refreshToken = 'REFRESH_TOKEN';
  static String virtualAccountId = 'VIRTUAL_ACCOUNT_ID';
  static String cardLast4 = 'CARD_LAST_4';
  static String cardStatus = 'CARD_STATUS';
  static String cardDesign = 'CARD_DESIGN_TYPE';
  static const String _physicalCardsKey = 'PHYSICAL_CARDS_LIST';
}
