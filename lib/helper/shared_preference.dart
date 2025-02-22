import 'package:get_storage/get_storage.dart';

class AppSharedPreference {
  static final _getStorage = GetStorage();

  static const String _jwtToken = 'jwt_Token';
  static const String _userId = 'user_id';
  static const String _userName = 'user_name';
  static const String _countryId = 'country_id';
  static const String _phoneCode = 'phone_code';
  static const String _allowPost = 'allow_post';
  static const String _allowOuChange = 'allow_ou_change';

  static const String _roleId = 'role_id';
  static const String _lastSubmissionDate = 'lastSubmissionDate';
  static const String _mobileNo = 'mobile_no';
  static const String _email = 'email';
  static const String _allTabPassed = 'all_tab_passed';
  static const String _offlineProfile = 'offline_profile';
  static const String _offlineOuImage = 'offline_ouImage';
  static const String _onlineProfile = 'online_profile';
  static const String _onlineOuImage = 'online_ouImage';
  static const String _ouFullName = 'ou_full_name';
  static const String _ouShortName = 'ou_short_name';
  static const String _languageCode = 'language_code';
  static const String _languageName = 'language_name';
  static const String _ouColorCode = 'ou_color_code';
  static const String _languageSelection = 'language_selection';
  static const String _avatarSelection = 'avatar_selection';
  static const String _avatarId = 'avatar_id';
  static const String _rlId = 'rl_id';
  static const String _idCanNotClear = 'idCanNotClear';
  static const String _isTutorialWatched = 'isTutorialWatched';
  static const String _isHomeTutorialWatched = '_isHomeTutorialWatched';
  static const String _isConnectHubTutorialWatched =
      '_isConnectHubTutorialWatched';
  static const String _isExecutionTutorialWatched =
      '_isExecutionTutorialWatched';

  /// JWT
  static Future<void> setJwtToken(String jwtToken) async =>
      await _getStorage.write(_jwtToken, jwtToken);

  static String? get jwtToken => _getStorage.read(_jwtToken);

  /// User All Tab Passed
  static Future<void> setAllTabPassed(bool allTabPassed) async =>
      await _getStorage.write(_allTabPassed, allTabPassed);

  static bool? get getAllTabPassed => _getStorage.read(_allTabPassed);

  /// User language selection Passed
  static Future<void> setLanguagePassed(bool allTabPassed) async =>
      await _getStorage.write(_languageSelection, allTabPassed);

  static bool? get getLanguagePassed => _getStorage.read(_languageSelection);

  /// User avatar selection Passed
  static Future<void> setAvatarPassed(bool allTabPassed) async =>
      await _getStorage.write(_avatarSelection, allTabPassed);

  static bool? get getAvatarPassed => _getStorage.read(_avatarSelection);

  static Future<void> setTutorialDone(bool isWatched) async =>
      await _getStorage.write(_isTutorialWatched, isWatched);

  static bool? get getTutorialDone => _getStorage.read(_isTutorialWatched);

  static Future<void> setHomeTutorialDone(bool isWatched) async =>
      await _getStorage.write(_isHomeTutorialWatched, isWatched);

  static bool? get getHomeTutorialDone =>
      _getStorage.read(_isHomeTutorialWatched);

  static Future<void> setConnectHubTutorialDone(bool isWatched) async =>
      await _getStorage.write(_isConnectHubTutorialWatched, isWatched);

  static bool? get getConnectHubTutorialDone =>
      _getStorage.read(_isConnectHubTutorialWatched);

  static Future<void> setExecutionTutorialDone(bool isWatched) async =>
      await _getStorage.write(_isExecutionTutorialWatched, isWatched);

  static bool? get getExecutionTutorialDone =>
      _getStorage.read(_isExecutionTutorialWatched);

  /// User ID
  static Future<void> setUserId(int userId) async =>
      await _getStorage.write(_userId, userId);

  static int? get getUserId => _getStorage.read(_userId);

  /// RL ID
  static Future<void> setRlId(String id) async =>
      await _getStorage.write(_rlId, id);

  static String? get getRlId => _getStorage.read(_rlId);

  /// Avatar ID
  static Future<void> setAvatarId(int avatarId) async =>
      await _getStorage.write(_avatarId, avatarId);

  static int? get getAvatarId => _getStorage.read(_avatarId);

  /// User ID
  static Future<void> setCountryId(String countryId) async =>
      await _getStorage.write(_countryId, countryId);

  static String? get getCountryId => _getStorage.read(_countryId);

  /// phone code
  static Future<void> setPhoneCode(String phoneCode) async =>
      await _getStorage.write(_phoneCode, phoneCode);

  static String? get getPhoneCode => _getStorage.read(_phoneCode);


  /// post access
  static Future<void> setAllPost(int allowPost) async => await _getStorage.write(_allowPost, allowPost);

  static int? get getAllPost => _getStorage.read(_allowPost);

  /// ou change access
  static Future<void> setOuChangeAccess(int allowPost) async => await _getStorage.write(_allowOuChange, allowPost);

  static int? get getOuChangeAccess => _getStorage.read(_allowOuChange);



  /// mobile number
  static Future<void> setMobileNumber(String number) async =>
      await _getStorage.write(_mobileNo, number);

  static String? get getMobileNumber => _getStorage.read(_mobileNo);

  /// email
  static Future<void> setEmail(String mail) async =>
      await _getStorage.write(_email, mail);

  static String? get getEmail => _getStorage.read(_email);

  /// User Name
  static Future<void> setUserName(String userName) async =>
      await _getStorage.write(_userName, userName);

  static String? get getUserName => _getStorage.read(_userName);

  /// Role ID
  static Future<void> setRoleId(int roleId) async =>
      await _getStorage.write(_roleId, roleId);

  static int? get getRoleId => _getStorage.read(_roleId);

  /// last submission
  static Future<void> setLastSubmissionDate(String lastDate) async =>
      await _getStorage.write(_lastSubmissionDate, lastDate);

  static String? get getLastSubmissionDate =>
      _getStorage.read(_lastSubmissionDate);

  /// offline profile image
  static Future<void> setOfflineProfileImage(String imagePath) async =>
      await _getStorage.write(_offlineProfile, imagePath);

  static String? get getOfflineProfileImage =>
      _getStorage.read(_offlineProfile);

  /// online profile image
  static Future<void> setOnlineProfileImage(String imagePath) async =>
      await _getStorage.write(_onlineProfile, imagePath);

  static String? get getOnlineProfileImage => _getStorage.read(_onlineProfile);

  /// offline Ou image
  static Future<void> setOfflineOuImage(String imagePath) async =>
      await _getStorage.write(_offlineOuImage, imagePath);

  static String? get getOfflineOuImage => _getStorage.read(_offlineOuImage);

  /// online Ou image
  static Future<void> setOnlineOuImage(String imagePath) async =>
      await _getStorage.write(_onlineOuImage, imagePath);

  static String? get getOnlineOuImage => _getStorage.read(_onlineOuImage);

  /// language code
  static Future<void> setLanguageCode(String slung) async =>
      await _getStorage.write(_languageCode, slung);

  static String? get getLanguageCode => _getStorage.read(_languageCode);

  ///  language name
  static Future<void> setLanguageName(String id) async =>
      await _getStorage.write(_languageName, id);

  static String? get getLanguageName => _getStorage.read(_languageName);

  /// Ou short name
  static Future<void> setOuShortName(String name) async =>
      await _getStorage.write(_ouShortName, name);

  static String? get getOuShortName => _getStorage.read(_ouShortName);

  /// Ou long name
  static Future<void> setOuLongName(String name) async =>
      await _getStorage.write(_ouFullName, name);

  static String? get getOuLongName => _getStorage.read(_ouFullName);

  /// Ou color code
  static Future<void> setOuColorCode(String color) async =>
      await _getStorage.write(_ouColorCode, color);

  static String? get getOuColorCode => _getStorage.read(_ouColorCode);

  /// Ou color code
  static Future<void> setIdNotToClear(String id) async =>
      await _getStorage.write(_idCanNotClear, id);

  static String? get getIdNotToClear => _getStorage.read(_idCanNotClear);

  /// clear one data
  static void clearRlIdKey() {
    _getStorage.remove(_rlId);
  }

  /// Clear all data
  static void clear() => _getStorage.erase();

  static void clearLastSubmissionDate() =>
      _getStorage.remove(_lastSubmissionDate);

  /// Method to clear all keys except _rlId
  static Future<void> clearAllExceptRlId() async {
    final allKeys = _getStorage.getKeys();
    List<String> keysToRemove = [];
    keysToRemove.clear();
    // Collect all keys to remove (except _rlId)
    for (String key in allKeys) {
      if (key != _rlId &&
          key != _lastSubmissionDate &&
          key != _idCanNotClear //&&
          // key != _allTabPassed &&
          // key != _languageSelection &&
          /*key != _avatarSelection*/) {
        keysToRemove.add(key);
      }
    }
    print('keys --- $keysToRemove');
    for (String key in keysToRemove) {
      await _getStorage.remove(key);
    }
  }
}
