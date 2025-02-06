import 'package:get/get.dart';
import 'package:mark_app/module/select_language_and_avatar/controller/select_language_and_avatar_controller.dart';

class AppString {
  static SelectLanguageAndAvatarController _languageAndAvatarController = Get.find();
  // var welcomeTo = _languageAndAvatarController.changeLanguageModel.value.translations?.welcome ?? 'Welcome To';

  /// app usages
  static const appName = 'Mark';
  static const developedByKSPL = 'Developed By Kanishka Software Pvt Ltd';
  static const fontFamilyName = 'OpenSans';
  static const fontFamilyPacifico = 'Pacifico';
  static const tcccFontFamilyName = 'TCCC-UnityText';
  static const ambridgeRegular = 'AmbridgeDemoRegular';
  static const aBeeZeeFont = 'ABeeZee';
  static const interFont = 'inter';

  ///bottomNav
  static const home = 'Home';
  static const myMark = "My Mark";
  static const dashboard = 'Dashboard';
  static const photos = 'Photos';
  static const explore = 'Explore';

  /// other words
  var success = 'Success';
  var errorWord = 'Error';
  var internet = 'Internet';
  var checkYourInternetConnection = 'Check Your Internet Connection!';
  var serverError = 'Server Error';
  var errorStatusCode = 'Error Status Code';
  var noMoreDataAvailable = 'No more data available';
  var youHaveReachedTheLastPage = 'You have reached the last page.';
  var requestTimeOutPleaseTryAgainWithBetterConnection = 'Request time out!! Please try again with better connection';
  var unauthorisedLoginSessionExpired = 'Unauthorised...Login session expired';
  var tooManyAttempts = 'Too many attempts';
  var loading = 'Loading';
  var pleaseWait = 'Please wait';
  var uploadingYouPost = 'Uploading your post...';
  var verifyingYou = 'we are verifying you....';
  var continueText = 'Continue';
  var saveChanges = 'Save changes';

  /// splash screen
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
  var privacyPolicySemiColun = 'Privacy Policy:';
  var pleaseAcceptEndUserLicenseAgreement = 'Please accept End-User License Agreement.';
  var pleaseAcceptPrivacyPolicy = 'Please accept Privacy Policy';
  var signIn = 'Sign In';
  var emailAddress = 'email address';
  var mobileNumber = 'mobile number';
  var enterVerificationCode = 'Enter verification code';
  var codeSentTO = 'The 6-digit code is send to your registered';
  var verifyOTP = 'Verify OTP';
  var change = 'Change';
  var agreeAndProceed = 'Agree and Proceed';
  var endUserLicenseAgreement = 'End-User License Agreement.';
  var endUserLicenseAgreementSemiColun = 'End-User License Agreement:';

  ///  progress step
  var heyYouAreJustTwoClickAwayFromJoinUs =
      "Hey, you're just 2\nclick away from\njoining us.";
  var loginCompletedSuccessfully = 'Login completed successfully';
  var step = 'Step';
  var whichLanguageWouldYouLikeToUse = 'Which language would you like to use?';
  var youCanUpdateThisLaterInProfileSettings = 'You can update this later in Profile Settings';
  var languageSelection = 'Language selection';
  var avatarSelection = 'Avatar selection';
  var selectLanguage = 'Select language';
  var selectAvatar = 'Select avatar';
  var skipForNow = 'Skip for now';

  /// select language and avatar
  var next = 'Next';
  var search = 'Search';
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
  var takeActionNow = 'Take action now';
  var executionCaps = 'EXECUTION';
  var execution = 'Execution';
  var bePartOfTheJourney = 'Be part of the journey';
  var joinNow = 'Join now';
  var getLatestUpdates = 'Get Latest Updates';
  var activeUsers = 'Active Users';
  var activeTeams = 'Active Teams';
  var delete = 'Delete';
  var report = 'Report';
  var likes = 'Likes';
  var youDonHaveAnAccess = "You don't have an access";
  var whatNew = "What’s new ?";
  var whatOnYourMind = "what’s on your mind";
  var noDataFound = 'No Data Found...';
  var addComment = "Add Comment";
  var likedAlready = "Liked already";
  var comments = 'Comments';
  var newPost = 'New post';
  var editPost = 'Edit post';
  var writeWhatOnYourMind = 'Write what’s on your mind';
  var connectNow = 'Connect Now';
  var marketActivationRecruitmentWeek = 'Market Activation Recruitment Week';
  var showMore = 'Show more';
  var showLess = 'Show less';
  var showOriginal = 'Show Original';
  var translate = 'Translate';
  var share = 'Share';
  var update = 'Update';
  var noMediaSelected = 'No media selected';
  var pleaseSelectMediaBeforeSharing = 'Please select media before sharing.';
  var moreOptions = 'More options';
  var like = "Like";
  var select = "Select";
  var addMedia = "Add media";
  var yourPostIsBeenSharing = "Your post is been sharing";
  var noMediaFound = "No media found";
  var limitReached = "Limit Reached";
  var youCanOnlyPickUpTo20MediaFiles = "You can only pick up to 20 media files.";
  var failedToPickMediaPleaseTryAgain = "Failed to pick media. Please try again.";
  var fileTooLarge = "File Too Large";
  var videosMustBeLessThan20MB = "Videos must be less than 20MB.";
  var videoTooLong = "Video Too Long";
  var videosMustBeLessThan10MinutesLong = "Videos must be less than 10 minutes long.";
  var image = "Image";
  var video = "Video";
  var chooseMediaType = "Choose media type";
  var pleaseAddACaptionOrMediaToPost = "Please add a caption or media to post.";
  var offlineMode = "Offline Mode";
  var postSavedLocallyAndWillBeUploadedWhenOnline = "Post saved locally and will be uploaded when online.";
  var offlinePostUploadedSuccessfully = "Offline post uploaded successfully!";
  var unableToFindCommentAtThisIndex = "Unable to find comment at this index.";
  var anUnexpectedErrorOccurred = "An unexpected error occurred. ";
  var failedToCompressVideo = "Failed to compress video.";
  var failedToCompressMedia = "Failed to compress media.";
  var noData = 'No Data';
  var noChannelDataFoundInLocalStorage = 'No channel data found in local storage.';

  /// mit
  var takeAPhoto = 'Take a photo';
  var addAnotherImage = 'Add Another Image';
  var submit = 'Submit';
  var selectExecutionImage = 'Select Execution Image';
  var selectChannel = "Select channel";
  var enterOutletName = "Enter outlet name";
  var tapToView = "Tap to view";
  var task = "Task";
  var adventure = 'Adventure, ';
  var beginsNow = 'begins now.';
  var spottedGreatExecution = "Spotted a great execution? Share it with everyone!";
  var uploadAPic = 'Upload a Pic';
  var onTheGo = 'On The Go';
  var askYourRouteLeader = 'Ask your Route Leader to share QR code available in “My MARK” section.';
  var joinTeam = 'Join a Team';
  var toParticipate = 'To Participate';
  var cameraPermissionDenied = "Camera Permission Denied";
  var grantPermissionMessage =
      "This app requires Camera access to perform this action. Please grant the permission from settings.";
  var openSettings = "Open Settings";
  var perfect = 'Perfect';
  var meetYourTeamMates = "Meet your teammates.";
  var successfullyJoined = "You've successfully joined the ";
  var mark = 'MARK';
  var team = ' Team.';
  var teamS = 'Team :';
  var clickToEnlarge = 'Click to Enlarge';
  var addNew = 'Add new';
  var outlets = 'OUTLETS';
  var covered = 'Covered';
  var tasks = 'TASKS';
  var completed = 'Completed';
  var executionsCaps = 'EXECUTIONS';
  var achieved = 'Achieved';
  var teamMembers = 'Team members';
  var exitTeam = 'Exit Team';
  var summary = 'Summary';
  var noOrderFound = 'No Order Found';
  var inProgress = 'In-Progress';
  var completedCaps = 'Completed';
  var pleaseEnterOutlet = 'Please enter outlet name';
  var onlyNumberLetter = 'Only letters, numbers, and spaces are allowed';
  var pleaseSelectChannel = 'Please select channel';
  var moveToTask = "Move to tasks";
  var pleaseAddOutletName = 'Please add outlet name';
  var onlyLettersNumbersAndSpacesAreAllowed = 'Only letters, numbers, and spaces are allowed';
  var pleaseAnswerAtLeastOneQuestion = 'Please answer at least one question';
  var pleaseUploadAtLeastOneImage = 'Please upload at least one image';
  var formSubmittedSuccessfully = 'Form submitted successfully!';
  var errorWhileInsertingJSONData = 'Error while inserting JSON data:';

  ///mit dashboard
  var global = "Global";
  var markIsLive = "MARK is Live";
  var executions = "executions";

  /// photos (Execution)
  var listening = "Listening...";
  var yourMicrophoneIsNowActive = "Your microphone is now active";
  var microphoneDisabled = "Microphone Disabled";
  var unableToStartSpeechRecognitionPleaseCheckYourDevice =
      "Unable to start speech recognition. Please check your device.";
  var speechStopped = "Speech Stopped";
  var theMicrophoneIsNowTurnedOff = "The microphone is now turned off";
  var searchByOUCountryAndHashtag = 'Search by OU,Country,and Hashtag';
  var oUs = 'OUs';
  var popularHastags = 'Popular hastags';

  /// connect hub
  var details = 'details';

  /// camera
  var noBackCameraFound = 'No back camera found';
  var humanInFrameAndCameraIsTiltedToTheLeft = 'Human is in frame and Camera is tilted to the left!';
  var humanInFrameAndCameraIsTiltedToTheRight = 'Human is in frame and Camera is tilted to the right!';
  var humanInFrame = 'Human is in frame!';
  var cameraIsTiltedToTheLeft = 'Camera is tilted to the left!';
  var cameraIsTiltedToTheRight = 'Camera is tilted to the right!';
  var lowLight = 'Low light';
  var pleaseKeepTheCameraSteadyWeAreAnalyzingForAnyHumanDetection =
      'Please keep the camera steady, we are analyzing for any human detection.';
  var noImageSelected = 'No image selected';

  /// profile
  var edit = 'Edit';
  var tnc = 'TNC';
  var privacyPolicyCaps = 'Privacy policy';
  var disclaimer = 'Disclaimer';
  var support = 'Support';
  var logout = 'Logout';
  var areYouSureYouWantTo = 'Are you sure you want to';
  var logOut1 = 'log out?';
  var confirmLogout = 'Confirm Logout';
  var profile = 'Profile';
  var language = 'Language';

  /// change language
  var selectedLanguage = 'Selected language';
  var otherLanguages = 'Other languages';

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
  var notification = "Notification";
  var all = 'All';
  var unread = 'Unread';
  var read = 'Read';

  /// chat room
  var oneNetworkOneWeekTrueGlobalImpact = 'ONE NETWORK, ONE WEEK, TRUE GLOBAL IMPACT.';
  var markTeam = 'Mark team';
  var typeAMessage = 'Type a message...';
  var pinnedChat = "Pinned chat";
  var allChats = "All chats";

}
