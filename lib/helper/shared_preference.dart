import 'package:get_storage/get_storage.dart';

class AppSharedPreference {
  static final _getStorage = GetStorage();

  static const String _jwtToken = 'jwt_Token';
  static const String _userId = 'user_id';
  static const String _userName = 'user_name';
  static const String _countryId = 'country_id';
  static const String _roleId = 'role_id';
  static const String _allTabPassed = 'all_tab_passed';

  /// JWT
  static Future<void> setJwtToken(String jwtToken) async => await _getStorage.write(_jwtToken, jwtToken);

  static String? get jwtToken => _getStorage.read(_jwtToken);

  /// User All Tab Passed
  static Future<void> setAllTabPassed(bool allTabPassed) async => await _getStorage.write(_allTabPassed, allTabPassed);

  static bool? get getAllTabPassed => _getStorage.read(_allTabPassed);

  /// User ID
  static Future<void> setUserId(int userId) async => await _getStorage.write(_userId, userId);

  static int? get getUserId => _getStorage.read(_userId);

  /// User ID
  static Future<void> setCountryId(String countryId) async => await _getStorage.write(_countryId, countryId);

  static String? get getCountryId => _getStorage.read(_countryId);

  /// User Name
  static Future<void> setUserName(String userName) async => await _getStorage.write(_userName, userName);

  static String? get getUserName => _getStorage.read(_userName);

  /// Role ID
  static Future<void> setRoleId(int roleId) async => await _getStorage.write(_roleId, roleId);

  static int? get getRoleId => _getStorage.read(_roleId);

  /// Clear all data
  static void clear() => _getStorage.erase();
}
