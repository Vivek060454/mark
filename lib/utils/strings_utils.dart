import 'package:get/get.dart';
import 'package:mark_app/module/select_language_and_avatar/controller/select_language_and_avatar_controller.dart';

class AppString {
  static SelectLanguageAndAvatarController _languageAndAvatarController =
      Get.find();

  static const appName = 'Mark';
  static const developedByKSPL = 'Developed By Kanishka Software Pvt Ltd';
  static const fontFamilyName = 'OpenSans';
  static const fontFamilyPacifico = 'Pacifico';
  static const tcccFontFamilyName = 'TCCC-UnityText';
  static const ambridgeRegular = 'AmbridgeDemoRegular';
  static const aBeeZeeFont = 'ABeeZee';
  static const interFont = 'inter';

  ///const
  var errorWord = 'Error';

  ///

  ///bottomNav
  static const home = 'Home';
  static const myMark = "My Mark";
  static const dashboard = 'Dashboard';
  static const photos = 'Photos';
  static const explore = 'Explore';

  ///chatRoom
  static const pinnedChat = "Pinned chat";
  static const allChats = "All chats";

  ///connecthub

  static const listening = "Listening...";
  static const yourMicrophoneIsNowActive = "Your microphone is now active";
  static const microphoneDisabled = "Microphone Disabled";
  static const unableToStartSpeechRecognitionPleaseCheckYourDevice =
      "Unable to start speech recognition. Please check your device.";
  static const speechStopped = "Speech Stopped";
  static const theMicrophoneIsNowTurnedOff = "The microphone is now turned off";

  ///
  var loading = 'Loading';
  var pleaseWait = 'Please wait';
  var verifyingYou = 'we are verifying you....';
  var continueText = 'Continue';
  var saveChanges = 'Save changes';

  /// splash screen
  // var welcomeTo = _languageAndAvatarController.changeLanguageModel.value.translations?.welcome ?? 'Welcome To';
  var welcomeTo = 'Welcome To';

  /// login screen
  var signInToYourAccount = 'Sign in to your Account';
  var mobileNumberAllCaps = 'Mobile Number';
  var email = 'Email';
  var enterYourEmail = 'Enter your email';
  var wrongEmail = 'Wrong email address';
  var validEmail = 'Email address verified ';
  var enterYourMobileNumber = 'Enter your mobile number';
  var wrongMobileNumber = 'Wrong mobile number';
  var validMobileNumber = 'Mobile number verified';
  var iAgreeToThe = 'I agree to the ';
  var termsAndConditions = 'Terms and Conditions';
  var iHaveReadAndUnderstoodThe = 'I have read and understood the ';
  var privacyPolicy = 'Privacy Policy.';
  var pleaseAcceptEndUserLicenseAgreement =
      'Please accept End-User License Agreement.';
  var pleaseAcceptPrivacyPolicy = 'Please accept Privacy Policy';
  var signIn = 'Sign In';
  var emailAddress = 'email address';
  var mobileNumber = 'mobile number';
  var enterVerificationCode = 'Enter verification code';
  var codeSentTO = 'The 6 digit code is send to your register';
  var verifyOTP = 'Verify OTP';
  var change = 'Change';
  var agreeAndProceed = 'Agree and Proceed';
  var endUserLicenseAgreement = 'End-User License Agreement.';

  ///  progress step
  var heyYouAreJustTwoClickAwayFromJoinUs =
      "Hey, you're just 2\nclick away from\njoining us.";
  var loginCompletedSuccessfully = 'Login completed successfully';
  var step = 'Step';
  var languageSelection = 'Language selection';
  var avatarSelection = 'Avatar selection';
  var selectLanguage = 'Select language';
  var selectAvatar = 'Select avatar';
  var skipForNow = 'Skip for now';

  /// select language and avatar
  var next = 'Next';
  var search = 'Search...';
  var pleaseSelectLanguage = 'Please select Language';
  var selectYourFavoriteAvatar = 'Select your favorite profile icons';
  var chooseFromLibrary = 'Choose from library';
  var saveAndContinue = 'Save and continue';
  var pleaseSelectAvatar = 'Please select Avatar';
  var gallery = 'Gallery';
  var camera = 'Camera';
  var cancel = 'Cancel';

  /// welcome splash
  var awesome = ' Awesome! ';
  var youAreAllSetFor = 'You are all set for';
  var trueGlobalImpact = 'TRUE GLOBAL IMPACT';

  /// home
  var live = 'LIVE';
  static const takeActionNow = 'Take action now';
  var executionCaps = 'EXECUTION';
  var execution = 'Execution';
  static const bePartOfTheJourney = 'Be part of the journey';
  static const joinNow = 'Join now';
  static const getLatestUpdates = 'Get Latest Updates';
  var activeUsers = 'Active Users';
  var activeTeams = 'Active Teams';
  static const delete = 'Delete';
  static const report = 'Report';
  static const likes = 'Likes';
  var youDonHaveAnAccess = "You don't have an access";
  var whatNew = "What’s new ?";
  var whatInYourMind = "what’s in your mind";
  var noDataFound = 'No Data Found...';

  static const addComment = "Add Comment";
  static const likedAlready = "Liked already";

  /// profile
  static const edit = 'Edit';
  static const tnc = 'TNC';
  static const privacyPolicyCaps = 'Privacy policy';
  static const disclaimer = 'Disclaimer';
  static const support = 'Support';
  static const logout = 'Logout';
  static const areYouSureYouWantTo = 'Are you sure you want to';
  static const logOut1 = 'log out?';
  static const confirmLogout = 'Confirm Logout';
  static const profile = 'Profile';

  static const termsAndCondition = 'Terms and condition';
  static const language = 'Language';
  static const selectedLanguage = 'Selected language';
  static const otherLanguages = 'Other languages';

  /// edit profile
  static const tapToChangeAvatar = 'Tap to change avatar';
  static const enterName = 'Enter name';
  static const mobileNumberCaps = 'Mobile number';
  static const enterEmail = 'Enter email';

  ///
  static const takeAPhoto = 'Take a photo';
  static const addAnotherImage = 'Add Another Image';
  static const submit = 'Submit';
  static const selectExecutionImage = 'Select Execution Image';

  ///post
  static const post = 'Post';

  ///notification
  static const all = 'All';
  static const unread = 'Unread';
  static const read = 'Read';

  ///execution
  static const searchByOUCountryAndHashtag = 'Search by OU,Country,and Hashtag';
  static const oUs = 'OUs';
  static const popularHastags = 'Popular hastags';

  static const connectNow = 'Connect Now';
  static const marketActivationRecruitmentWeek =
      'Market Activation Recruitment Week';
  static const comments = 'Comments';
  static const showMore = 'Show more';
  static const showLess = 'Show less';
  static const showOriginal = 'Show Original';
  static const translate = 'Translate';

  static const newPost = 'New post';
  static const writeWhatOnYourMind = 'Write what’s on your mind';
  static const share = 'Share';
  static const yourPostIsBeenSharing = 'Your post is been sharing....';
  static const addMedia = 'Add media';
  static const noMediaSelected = 'No media selected';
  static const pleaseSelectMediaBeforeSharing =
      'Please select media before sharing.';

  static const moreOptions = 'More options';

  static const like = "Like";
  static const select = "Select";
  static const noMediaFound = "No media found";

  ///mit dashboard
  static const global1 = "Global";
  static const markIsLive = "MARK is Live";
  static const executions = "executions";

  ///notification
  static const notification = "Notification";

  /// mit form
  static const selectChannel = "Select channel";
  static const enterOutletName = "Enter outlet name";
  static const tapToView = "Tap to view";
  static const task = "Task";
  static const adventure = 'Adventure, ';
  static const beginsNow = 'begins now.';
  static const spottedGreatExecution =
      "Spotted a great execution? Share it with everyone!";
  static const uploadAPic = 'Upload a Pic';
  static const onTheGo = 'On The Go';
  static const askYourRouteLeader =
      'Ask your Route Leader to share QR code available in';
  static const myMarkInDoubleQuotes = '“My MARK”';
  static const section = 'section.';
  static const joinTeam = 'Join a Team';
  static const toParticipate = 'To Participate';
  static const cameraPermissionDenied = "Camera Permission Denied";
  static const grantPermissionMessage =
      "This app requires Camera access to perform this action. Please grant the permission from settings.";
  static const openSettings = "Open Settings";
  static const perfect = 'Perfect';
  static const meetYourTeamMates = "Meet your teammates.";
  static const successfullyJoined = "You've successfully joined the ";
  static const mark = 'MARK';
  static const team = ' Team.';
  static const teamS = 'Team :';
  static const clickToEnlarge = 'Click to Enlarge';
  static const addNew = 'Add new';
  static const outlets = 'OUTLETS';
  static const covered = 'Covered';
  static const tasks = 'TASKS';
  static const completed = 'Completed';
  static const executionsCaps = 'EXECUTIONS';
  static const achieved = 'Achieved';
  static const teamMembers = 'Team members';
  static const exitTeam = 'Exit Team';
  static const summary = 'Summary';
  static const noOrderFound = 'No Order Found';
  static const inProgress = 'In-Progress';
  static const completedCaps = 'Completed';
  static const pleaseEnterOutlet = 'Please enter outlet name';
  static const onlyNumberLetter =
      'Only letters, numbers, and spaces are allowed';
  static const error = 'Error';
  static const pleaseSelectChannel = 'Please select channel';
  static const moveToTask = "Move to tasks";
  var tasksWithColon = 'Tasks:';
  var editWithSpace = ' Edit ';
  var oneByFour = "1 / 4";
  var twoByFour = "2 / 4";
  var threeByFour = "3 / 4";
  var fourByFour = "4 / 4";
  var showQrcodeToTeamMembers = "Show QR-code to add team members";
  var barcodeToTeamMembers = "Show QR-code to add team members";
  var skip = 'Skip';
}
