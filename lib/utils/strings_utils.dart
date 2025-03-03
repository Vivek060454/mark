import 'package:get/get.dart';
import 'package:mark_app/module/select_language_and_avatar/controller/select_language_and_avatar_controller.dart';

class AppString {
  static final SelectLanguageAndAvatarController _languageAndAvatarController =
  Get.put(SelectLanguageAndAvatarController());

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

  ///bottom Navigation bar
  var home = _languageAndAvatarController.changeLanguageModel.value.translations?.home ?? 'Home';
  var myMark = _languageAndAvatarController.changeLanguageModel.value.translations?.myMark ?? "My MARK";
  var dashboard = _languageAndAvatarController.changeLanguageModel.value.translations?.dashboard ?? 'Dashboard';
  var photos = _languageAndAvatarController.changeLanguageModel.value.translations?.photos ?? 'Photos';
  var explore = _languageAndAvatarController.changeLanguageModel.value.translations?.explore ?? 'Explore';

  /// other words
  var success = _languageAndAvatarController.changeLanguageModel.value.translations?.success ?? 'Success';
  var errorWord = _languageAndAvatarController.changeLanguageModel.value.translations?.errorWord ?? 'Error';
  var internet = _languageAndAvatarController.changeLanguageModel.value.translations?.internet ?? 'Internet';
  var checkYourInternetConnection =
      _languageAndAvatarController.changeLanguageModel.value.translations?.checkYourInternetConnection ??
          'Check Your Internet Connection!';
  var serverError = _languageAndAvatarController.changeLanguageModel.value.translations?.serverError ?? 'Server Error';
  var errorStatusCode =
      _languageAndAvatarController.changeLanguageModel.value.translations?.errorStatusCode ?? 'Error Status Code';
  var noMoreDataAvailable = _languageAndAvatarController.changeLanguageModel.value.translations?.noMoreDataAvailable ??
      'No more data available';
  var youHaveReachedTheLastPage =
      _languageAndAvatarController.changeLanguageModel.value.translations?.youHaveReachedTheLastPage ??
          'You have reached the last page.';
  var requestTimeOutPleaseTryAgainWithBetterConnection = _languageAndAvatarController
      .changeLanguageModel.value.translations?.requestTimeOutPleaseTryAgainWithBetterConnection ??
      'Request time out!! Please try again with better connection';
  var unauthorisedLoginSessionExpired =
      _languageAndAvatarController.changeLanguageModel.value.translations?.unauthorisedLoginSessionExpired ??
          'Unauthorised...Login session expired';
  var tooManyAttempts =
      _languageAndAvatarController.changeLanguageModel.value.translations?.tooManyAttempts ?? 'Too many attempts';
  var clientIsClosed = 'Please try again after a minute';
  var badGateway = 'Bad Gateway. Please try again';
  var loading = _languageAndAvatarController.changeLanguageModel.value.translations?.loading ?? 'Loading';
  var pleaseWait = _languageAndAvatarController.changeLanguageModel.value.translations?.pleaseWait ?? 'Please wait';
  var uploadingYouPost =
      _languageAndAvatarController.changeLanguageModel.value.translations?.uploadingYouPost ?? 'Uploading your post...';
  var verifyingYou = _languageAndAvatarController.changeLanguageModel.value.translations?.verifyingYou ??
      'we are verifying your details...';
  var continueText = _languageAndAvatarController.changeLanguageModel.value.translations?.continueText ?? 'Continue';
  var saveChanges = _languageAndAvatarController.changeLanguageModel.value.translations?.saveChanges ?? 'Save changes';

  /// splash screen
  var welcomeTo = _languageAndAvatarController.changeLanguageModel.value.translations?.welcomeTo ?? 'Welcome To';

  /// login screen
  var signInToYourAccount = _languageAndAvatarController.changeLanguageModel.value.translations?.signInToYourAccount ??
      'Sign in to your Account';
  var mobileNumberAllCaps =
      _languageAndAvatarController.changeLanguageModel.value.translations?.mobileNumberAllCaps ?? 'Mobile Number';
  var email = _languageAndAvatarController.changeLanguageModel.value.translations?.email ?? 'Email';
  var enterYourEmail =
      _languageAndAvatarController.changeLanguageModel.value.translations?.enterYourEmail ?? 'Enter your email';
  var wrongEmail = _languageAndAvatarController.changeLanguageModel.value.translations?.wrongEmail ??
      'Email ID not registered with us';
  var wrongEmail1 = _languageAndAvatarController.changeLanguageModel.value.translations?.wrongEmail ??
      'Please enter a valid email address.';
  var validEmail =
      _languageAndAvatarController.changeLanguageModel.value.translations?.validEmail ?? 'Email address verified ';
  var enterYourMobileNumber =
      _languageAndAvatarController.changeLanguageModel.value.translations?.enterYourMobileNumber ??
          'Enter your mobile number';
  var wrongMobileNumber = _languageAndAvatarController.changeLanguageModel.value.translations?.wrongMobileNumber ??
      'Phone number not registered with us';
  var validMobileNumber = _languageAndAvatarController.changeLanguageModel.value.translations?.validMobileNumber ??
      'Mobile number verified';
  var iAgreeToThe =
      _languageAndAvatarController.changeLanguageModel.value.translations?.iAgreeToThe ?? 'I agree to the';
  var termsAndConditions =
      _languageAndAvatarController.changeLanguageModel.value.translations?.termsAndConditions ?? 'Terms and Conditions';
  var iHaveReadAndUnderstoodThe =
      _languageAndAvatarController.changeLanguageModel.value.translations?.iHaveReadAndUnderstoodThe ??
          'I have read and understood the';
  var privacyPolicy =
      _languageAndAvatarController.changeLanguageModel.value.translations?.privacyPolicy ?? 'Privacy Policy.';
  var privacyPolicySemiColun = 'Privacy Policy:';
  var pleaseAcceptEndUserLicenseAgreement =
      _languageAndAvatarController.changeLanguageModel.value.translations?.pleaseAcceptEndUserLicenseAgreement ??
          'Please accept End-User License Agreement.';
  var pleaseAcceptPrivacyPolicy =
      _languageAndAvatarController.changeLanguageModel.value.translations?.pleaseAcceptPrivacyPolicy ??
          'Please accept Privacy Policy';
  var signIn = _languageAndAvatarController.changeLanguageModel.value.translations?.signIn ?? 'Sign In';
  var emailAddress =
      _languageAndAvatarController.changeLanguageModel.value.translations?.emailAddress ?? 'email address';
  var resendOtp = _languageAndAvatarController.changeLanguageModel.value.translations?.resendOtp ?? 'Resend OTP';
  var mobileNumber =
      _languageAndAvatarController.changeLanguageModel.value.translations?.mobileNumber ?? 'mobile number';
  var enterVerificationCode =
      _languageAndAvatarController.changeLanguageModel.value.translations?.enterVerificationCode ??
          'Enter verification code';

  var codeSentTO = _languageAndAvatarController.changeLanguageModel.value.translations?.codeSentTo ??
      'The 6-digit code is sent to your';
  var registered = _languageAndAvatarController.changeLanguageModel.value.translations?.registered ?? 'registered';
  var verifyOTP = _languageAndAvatarController.changeLanguageModel.value.translations?.verifyOtp ?? 'Verify OTP';
  var change = _languageAndAvatarController.changeLanguageModel.value.translations?.change ?? 'Change';
  var agreeAndProceed =
      _languageAndAvatarController.changeLanguageModel.value.translations?.agreeAndProceed ?? 'Agree and Proceed';
  var endUserLicenseAgreement =
      _languageAndAvatarController.changeLanguageModel.value.translations?.endUserLicenseAgreement ??
          'End-User License Agreement.';
  var endUserLicenseAgreementSemiColun =
      _languageAndAvatarController.changeLanguageModel.value.translations?.endUserLicenseAgreementSemiColun ??
          'End-User License Agreement:';

  ///  progress step
  var heyYouAreJustTwoClickAwayFromJoinUs =
      _languageAndAvatarController.changeLanguageModel.value.translations?.heyYouAreJustTwoClickAwayFromJoinUs ??
          "Hey, you're just 2-\nclicks away from\njoining us.";
  var loginCompletedSuccessfully =
      _languageAndAvatarController.changeLanguageModel.value.translations?.loginCompletedSuccessfully ??
          'Login completed successfully';
  var step = _languageAndAvatarController.changeLanguageModel.value.translations?.step ?? 'Step';
  var whichLanguageWouldYouLikeToUse =
      _languageAndAvatarController.changeLanguageModel.value.translations?.whichLanguageWouldYouLikeToUse ??
          'Which language would you like to use?';
  var youCanUpdateThisLaterInProfileSettings =
      _languageAndAvatarController.changeLanguageModel.value.translations?.youCanUpdateThisLaterInProfileSettings ??
          'You can update this later in Profile Settings';
  var languageSelection =
      _languageAndAvatarController.changeLanguageModel.value.translations?.languageSelection ?? 'Language selection';
  var avatarSelection =
      _languageAndAvatarController.changeLanguageModel.value.translations?.avatarSelection ?? 'Avatar selection';
  var selectLanguage =
      _languageAndAvatarController.changeLanguageModel.value.translations?.selectLanguage ?? 'Select language';
  var selectAvatar =
      _languageAndAvatarController.changeLanguageModel.value.translations?.selectAvatar ?? 'Select avatar';
  var skipForNow = _languageAndAvatarController.changeLanguageModel.value.translations?.skipForNow ?? 'Skip for now';

  /// select language and avatar
  var next = _languageAndAvatarController.changeLanguageModel.value.translations?.next ?? 'Next';

  var continue1 = _languageAndAvatarController.changeLanguageModel.value.translations?.continueText ?? 'Continue';
  var search = _languageAndAvatarController.changeLanguageModel.value.translations?.search ?? 'Search';
  var pleaseSelectLanguage =
      _languageAndAvatarController.changeLanguageModel.value.translations?.pleaseSelectLanguage ??
          'Please select Language';
  var selectYourFavoriteAvatar =
      _languageAndAvatarController.changeLanguageModel.value.translations?.selectYourFavoriteAvatar ??
          'Select your favorite profile icons';
  var chooseFromLibrary =
      _languageAndAvatarController.changeLanguageModel.value.translations?.chooseFromLibrary ?? 'Upload from Library';
  var saveAndContinue =
      _languageAndAvatarController.changeLanguageModel.value.translations?.saveAndContinue ?? 'Save and continue';
  var pleaseSelectAvatar =
      _languageAndAvatarController.changeLanguageModel.value.translations?.pleaseSelectAvatar ?? 'Please select Avatar';
  var gallery = _languageAndAvatarController.changeLanguageModel.value.translations?.gallery ?? 'Gallery';
  var camera = _languageAndAvatarController.changeLanguageModel.value.translations?.camera ?? 'Camera';
  var cancel = _languageAndAvatarController.changeLanguageModel.value.translations?.cancel ?? 'Cancel';

  /// welcome splash
  var awesome = _languageAndAvatarController.changeLanguageModel.value.translations?.awesome ?? ' Awesome! ';

  var youAreAllSetFor =
      _languageAndAvatarController.changeLanguageModel.value.translations?.youAreAllSetFor ?? 'You are all set for';
  var trueGlobalImpact =
      _languageAndAvatarController.changeLanguageModel.value.translations?.trueGlobalImpact ?? 'TRUE GLOBAL IMPACT';

  var youSuccessfullyRegisteredForMARK = "You’ve successfully\nregistered for\nMARK!";

  var updateCredential = 'Log in now with your updated\ncredentials and be part of';

  /// home
  var live = 'LIVE';
  var takeActionNow = 'Take action now';
  var executionCaps = 'EXECUTIONS';
  var execution = 'Executions';
  var bePartOfTheJourney = 'Be part of the journey';
  var joinNow = 'Join now';
  var getLatestUpdates = 'Get Latest Updates';
  var activeUsers = 'Active Users';
  var activeTeams = 'Active Teams';
  var delete = _languageAndAvatarController.changeLanguageModel.value.translations?.delete ?? 'Delete';
  var report = _languageAndAvatarController.changeLanguageModel.value.translations?.report ?? 'Report';
  var likes = _languageAndAvatarController.changeLanguageModel.value.translations?.likes ?? 'Likes';
  var youDonHaveAnAccess = _languageAndAvatarController.changeLanguageModel.value.translations?.youDonHaveAnAccess ??
      "You don't have an access";
  var whatNew = _languageAndAvatarController.changeLanguageModel.value.translations?.whatNew ?? "What’s new ?";
  var whatOnYourMind =
      _languageAndAvatarController.changeLanguageModel.value.translations?.whatOnYourMind ?? "what’s on your mind";
  var shareItWithEveryone = _languageAndAvatarController.changeLanguageModel.value.translations?.shareItWithEveryone ??
      "Share it with everyone";
  var noDataFound =
      _languageAndAvatarController.changeLanguageModel.value.translations?.noDataFound ?? 'No Data Found...';
  var addComment = _languageAndAvatarController.changeLanguageModel.value.translations?.addComment ?? "Add Comment";
  var likedAlready =
      _languageAndAvatarController.changeLanguageModel.value.translations?.likedAlready ?? "Liked already";
  var comments = _languageAndAvatarController.changeLanguageModel.value.translations?.comments ?? 'Comments';
  var newPost = _languageAndAvatarController.changeLanguageModel.value.translations?.newPost ?? 'New post';
  var editPost = _languageAndAvatarController.changeLanguageModel.value.translations?.editPost ?? 'Edit post';
  var connectNow = 'Connect Now';
  var marketActivationRecruitmentWeek = 'Market Activation Recruitment Week';
  var showMore = _languageAndAvatarController.changeLanguageModel.value.translations?.showMore ?? '   Show more';
  var showLess = _languageAndAvatarController.changeLanguageModel.value.translations?.showLess ?? '   Show less';
  var showOriginal =
      _languageAndAvatarController.changeLanguageModel.value.translations?.showOriginal ?? 'Show Original';
  var translate = _languageAndAvatarController.changeLanguageModel.value.translations?.translate ?? 'Translate';
  var share = _languageAndAvatarController.changeLanguageModel.value.translations?.share ?? 'Share';
  var update = _languageAndAvatarController.changeLanguageModel.value.translations?.update ?? 'Update';
  var noMediaSelected =
      _languageAndAvatarController.changeLanguageModel.value.translations?.noMediaSelected ?? 'No media selected';
  var pleaseSelectMediaBeforeSharing =
      _languageAndAvatarController.changeLanguageModel.value.translations?.pleaseSelectMediaBeforeSharing ??
          'Please select media before sharing.';
  var moreOptions = _languageAndAvatarController.changeLanguageModel.value.translations?.moreOptions ?? 'More options';
  var like = _languageAndAvatarController.changeLanguageModel.value.translations?.like ?? "Like";
  var select = _languageAndAvatarController.changeLanguageModel.value.translations?.select ?? "Select";
  var addMedia = _languageAndAvatarController.changeLanguageModel.value.translations?.addMedia ?? "Add media";
  var yourPostIsBeenSharing =
      _languageAndAvatarController.changeLanguageModel.value.translations?.yourPostIsBeenSharing ??
          "Your post is been sharing";
  var noMediaFound =
      _languageAndAvatarController.changeLanguageModel.value.translations?.noMediaFound ?? "No media found";
  var limitReached =
      _languageAndAvatarController.changeLanguageModel.value.translations?.limitReached ?? "Limit Reached";
  var youCanOnlyPickUpTo20MediaFiles =
      _languageAndAvatarController.changeLanguageModel.value.translations?.youCanOnlyPickUpTo20MediaFiles ??
          "You can only pick up to 20 media files.";
  var failedToPickMediaPleaseTryAgain =
      _languageAndAvatarController.changeLanguageModel.value.translations?.failedToPickMediaPleaseTryAgain ??
          "Failed to pick media. Please try again.";
  var fileTooLarge =
      _languageAndAvatarController.changeLanguageModel.value.translations?.fileTooLarge ?? "File Too Large";
  var videosMustBeLessThan20MB =
      _languageAndAvatarController.changeLanguageModel.value.translations?.videosMustBeLessThan20Mb ??
          "Videos must be less than 20MB.";
  var videoTooLong =
      _languageAndAvatarController.changeLanguageModel.value.translations?.videoTooLong ?? "Video Too Long";
  var videosMustBeLessThan10MinutesLong =
      _languageAndAvatarController.changeLanguageModel.value.translations?.videosMustBeLessThan10MinutesLong ??
          "Videos must be less than 10 minutes long.";
  var image = _languageAndAvatarController.changeLanguageModel.value.translations?.image ?? "Image";
  var video = _languageAndAvatarController.changeLanguageModel.value.translations?.video ?? "Video";
  var chooseMediaType =
      _languageAndAvatarController.changeLanguageModel.value.translations?.chooseMediaType ?? "Choose media type";
  var pleaseAddACaptionOrMediaToPost =
      _languageAndAvatarController.changeLanguageModel.value.translations?.pleaseAddACaptionOrMediaToPost ??
          "Please add a caption or media to post.";
  var offlineMode = _languageAndAvatarController.changeLanguageModel.value.translations?.offlineMode ?? "Offline Mode";
  var postSavedLocallyAndWillBeUploadedWhenOnline = _languageAndAvatarController
      .changeLanguageModel.value.translations?.postSavedLocallyAndWillBeUploadedWhenOnline ??
      "Post saved locally and will be uploaded when online.";
  var offlinePostUploadedSuccessfully =
      _languageAndAvatarController.changeLanguageModel.value.translations?.offlinePostUploadedSuccessfully ??
          "Offline post uploaded successfully!";
  var unableToFindCommentAtThisIndex =
      _languageAndAvatarController.changeLanguageModel.value.translations?.unableToFindCommentAtThisIndex ??
          "Unable to find comment at this index.";
  var anUnexpectedErrorOccurred =
      _languageAndAvatarController.changeLanguageModel.value.translations?.anUnexpectedErrorOccurred ??
          "An unexpected error occurred. ";
  var failedToCompressVideo =
      _languageAndAvatarController.changeLanguageModel.value.translations?.failedToCompressVideo ??
          "Failed to compress video.";
  var failedToCompressMedia =
      _languageAndAvatarController.changeLanguageModel.value.translations?.failedToCompressMedia ??
          "Failed to compress media.";
  var noData = _languageAndAvatarController.changeLanguageModel.value.translations?.noData ?? 'No Data';
  var noChannelDataFoundInLocalStorage =
      _languageAndAvatarController.changeLanguageModel.value.translations?.noChannelDataFoundInLocalStorage ??
          'No channel data found in local storage.';

  /// mit
  var takeAPhoto = _languageAndAvatarController.changeLanguageModel.value.translations?.takeAPhoto ?? 'Take a photo';
  var addAnotherImage =
      _languageAndAvatarController.changeLanguageModel.value.translations?.addAnotherImage ?? 'Add Another Image';
  var submit = _languageAndAvatarController.changeLanguageModel.value.translations?.submit ?? 'Submit';
  var selectExecutionImage =
      _languageAndAvatarController.changeLanguageModel.value.translations?.selectExecutionImage ??
          'Select Execution Image';
  var selectChannel =
      _languageAndAvatarController.changeLanguageModel.value.translations?.selectChannel ?? "Select channel";
  var enterOutletName =
      _languageAndAvatarController.changeLanguageModel.value.translations?.enterOutletName ?? "Enter outlet name";
  var tapToView = _languageAndAvatarController.changeLanguageModel.value.translations?.tapToView ?? "Tap to view";
  var task = _languageAndAvatarController.changeLanguageModel.value.translations?.task ?? "Task";
  var adventure = _languageAndAvatarController.changeLanguageModel.value.translations?.adventure ?? 'Adventure ';
  var beginsNow = _languageAndAvatarController.changeLanguageModel.value.translations?.beginsNow ?? 'begins now.';
  var spottedGreatExecution =
      _languageAndAvatarController.changeLanguageModel.value.translations?.spottedGreatExecution ??
          "Spotted a great execution? Share it with everyone!";
  var uploadAPic = _languageAndAvatarController.changeLanguageModel.value.translations?.uploadAPic ?? 'Upload a Pic';
  var onTheGo = _languageAndAvatarController.changeLanguageModel.value.translations?.onTheGo ?? 'On The Go';
  var askYourRouteLeader = _languageAndAvatarController.changeLanguageModel.value.translations?.askYourRouteLeader ??
      'Ask your Route Leader to share QR code available in';
  var of = _languageAndAvatarController.changeLanguageModel.value.translations?.of ??'of';
  var link = _languageAndAvatarController.changeLanguageModel.value.translations?.link ??'link';
  var myMarkInDoubleQuotes =
      _languageAndAvatarController.changeLanguageModel.value.translations?.myMarkInDoubleQuotes ?? '“My MARK”';
  var section = ' ${_languageAndAvatarController.changeLanguageModel.value.translations?.section ?? ' section.'}';

  var joinTeam = _languageAndAvatarController.changeLanguageModel.value.translations?.joinTeam ?? 'Join a Team';
  var toParticipate =
      _languageAndAvatarController.changeLanguageModel.value.translations?.toParticipate ?? 'To Participate';
  var cameraPermissionDenied = _languageAndAvatarController.changeLanguageModel.value.translations?.cameraPermissionDenied ?? "Camera Permission Denied";
  var grantPermissionMessage =
      _languageAndAvatarController.changeLanguageModel.value.translations?.grantPermissionMessage ??     "This app requires Camera access to perform this action. Please grant the permission from settings.";
  var openSettings = _languageAndAvatarController.changeLanguageModel.value.translations?.openSettings ?? "Open Settings";
  var perfect = _languageAndAvatarController.changeLanguageModel.value.translations?.perfect ?? 'Perfect';
  var meetYourTeamMates =
      _languageAndAvatarController.changeLanguageModel.value.translations?.meetYourTeamMates ?? "Meet your teammates.";
  var successfullyJoined = _languageAndAvatarController.changeLanguageModel.value.translations?.successfullyJoined ??
      "You've successfully joined the ";
  var mark = _languageAndAvatarController.changeLanguageModel.value.translations?.mark ?? 'MARK';
  var others = _languageAndAvatarController.changeLanguageModel.value.translations?.others ??'others';
  var team = _languageAndAvatarController.changeLanguageModel.value.translations?.team ?? 'Team.';
  var teamS = _languageAndAvatarController.changeLanguageModel.value.translations?.teamS ?? 'Team :';
  var clickToEnlarge =
      _languageAndAvatarController.changeLanguageModel.value.translations?.clickToEnlarge ?? 'Click to Enlarge';
  var addNew = _languageAndAvatarController.changeLanguageModel.value.translations?.addNew ?? 'Add new';
  var outlets = _languageAndAvatarController.changeLanguageModel.value.translations?.outlets ?? 'OUTLETS';
  var covered = _languageAndAvatarController.changeLanguageModel.value.translations?.covered ?? 'Covered';
  var tasks = _languageAndAvatarController.changeLanguageModel.value.translations?.tasks ?? 'TASKS';
  var completed = _languageAndAvatarController.changeLanguageModel.value.translations?.completed ?? 'Completed';
  var executionsCaps =
      _languageAndAvatarController.changeLanguageModel.value.translations?.executionsCaps ?? 'EXECUTIONS';
  var achieved = _languageAndAvatarController.changeLanguageModel.value.translations?.achieved ?? 'Achieved';
  var teamMembers = _languageAndAvatarController.changeLanguageModel.value.translations?.teamMembers ?? 'Team members';
  var exitTeam = _languageAndAvatarController.changeLanguageModel.value.translations?.exitTeam ?? 'Exit Team';
  var summary = _languageAndAvatarController.changeLanguageModel.value.translations?.summary ?? 'Summary';
  var noOrderFound =
      _languageAndAvatarController.changeLanguageModel.value.translations?.noOrderFound ?? 'No Order Found';
  var inProgress = _languageAndAvatarController.changeLanguageModel.value.translations?.inProgress ?? 'In-Progress';
  var completedCaps = _languageAndAvatarController.changeLanguageModel.value.translations?.completedCaps ?? 'Completed';
  var pleaseEnterOutlet = _languageAndAvatarController.changeLanguageModel.value.translations?.pleaseEnterOutlet ??
      'Please enter outlet name';
  var onlyNumberLetter = _languageAndAvatarController.changeLanguageModel.value.translations?.onlyNumberLetter ??
      'Only letters, numbers, and spaces are allowed';
  var pleaseSelectChannel = _languageAndAvatarController.changeLanguageModel.value.translations?.pleaseSelectChannel ??
      'Please select channel';
  var moveToTask = _languageAndAvatarController.changeLanguageModel.value.translations?.moveToTask ?? "Move to tasks";
  var pleaseAddOutletName = _languageAndAvatarController.changeLanguageModel.value.translations?.pleaseAddOutletName ??
      'Please add outlet name';
  var onlyLettersNumbersAndSpacesAreAllowed = 'Only letters, numbers, and spaces are allowed';
  var pleaseAnswerAtLeastOneQuestion =
      _languageAndAvatarController.changeLanguageModel.value.translations?.pleaseAnswerAtLeastOneQuestion ??
          'Please answer at least one question';
  var pleaseUploadAtLeastOneImage =
      _languageAndAvatarController.changeLanguageModel.value.translations?.pleaseUploadAtLeastOneImage ??
          'Please upload at least one image';
  var formSubmittedSuccessfully =
      _languageAndAvatarController.changeLanguageModel.value.translations?.formSubmittedSuccessfully ??
          'Form submitted successfully!';
  var errorWhileInsertingJSONData = 'Error while inserting JSON data:';
  var tasksWithColon = _languageAndAvatarController.changeLanguageModel.value.translations?.tasksWithColon ?? 'Tasks:';
  var editWithSpace = _languageAndAvatarController.changeLanguageModel.value.translations?.editWithSpace ?? ' Edit ';
  var oneByFour = "1 / 4";
  var oneByTwo = "1 / 2";
  var twoByTwo = "2 / 2";
  var twoByFour = "2 / 4";
  var threeByFour = "3 / 4";
  var fourByFour = "4 / 4";
  var showQrcodeToTeamMembers =
      _languageAndAvatarController.changeLanguageModel.value.translations?.showQrcodeToTeamMembers ??
          "Show QR-code to add team members";
  var barcodeToTeamMembers =
      _languageAndAvatarController.changeLanguageModel.value.translations?.barcodeToTeamMembers ??
          "Show QR-code to add team members";
  var skip = _languageAndAvatarController.changeLanguageModel.value.translations?.skip ?? 'Skip';
  var yourTeamMembers =
      _languageAndAvatarController.changeLanguageModel.value.translations?.yourTeamMembers ?? "Your team members";
  var yourActivitySummary = _languageAndAvatarController.changeLanguageModel.value.translations?.yourActivitySummary ??
      "Your activity summary";
  var dashboardTutorialHeading = _languageAndAvatarController.changeLanguageModel.value.translations?.dashboardTutorialHeading ?? "Dashboard";
  var markUpdates = _languageAndAvatarController.changeLanguageModel.value.translations?.markUpdates ?? "MARK updates";
  var stayInformed = _languageAndAvatarController.changeLanguageModel.value.translations?.stayInformed ?? "Stay informed on the latest MARK updates.";
  var engage =_languageAndAvatarController.changeLanguageModel.value.translations?.engage ??  "Engage";
  var newsAndUpdates =_languageAndAvatarController.changeLanguageModel.value.translations?.newsAndUpdates ??  "News and Updates";
  var exploreResources = _languageAndAvatarController.changeLanguageModel.value.translations?.exploreResources ?? "Explore resources";
  var photoFilter =_languageAndAvatarController.changeLanguageModel.value.translations?.photoFilter ??  "Photo filters";
  var filterImages = _languageAndAvatarController.changeLanguageModel.value.translations?.filterImages ?? "Filter images by OUs and hashtags. Tap images to like or comment.";
  var orderDescription = _languageAndAvatarController.changeLanguageModel.value.translations?.orderDescription ??
      "Check your in-progress and completed executions here.";
  var tapToViewNews = "Tap to view news and updates.";
  var accessTraining = "Access training materials and MARK refresher content.";
  var viewWorldwideExecution = "View worldwide execution counts, active users, live executions, and active teams.";
  var addNewOutlet =
      _languageAndAvatarController.changeLanguageModel.value.translations?.addNewOutlet ?? "Add new Outlet from here";
  var scrollThrough = "Scroll through; Like, comment, and engage with posts.";
  var finish = _languageAndAvatarController.changeLanguageModel.value.translations?.finish ?? 'Finish';
  var uploadTaskImage = _languageAndAvatarController.changeLanguageModel.value.translations?.uploadTaskImage ?? 'Upload task image';
  var referenceImage = _languageAndAvatarController.changeLanguageModel.value.translations?.referenceImage ?? 'Reference image';
  var retakePhoto = _languageAndAvatarController.changeLanguageModel.value.translations?.retakePhoto ?? 'Retake photo';
  var beforeImage = _languageAndAvatarController.changeLanguageModel.value.translations?.beforeImage ?? 'Before image';
  var afterImage =_languageAndAvatarController.changeLanguageModel.value.translations?.afterImage ?? 'After image';
  var pleaseUploadImageWithAnswer = _languageAndAvatarController.changeLanguageModel.value.translations?.pleaseUploadImageWithAnswer ?? 'Please upload image with answer';
  var thereAreNoTasksAddedInThisChannelYet = _languageAndAvatarController.changeLanguageModel.value.translations?.thereAreNoTasksAddedInThisChannelYet ?? 'There are no tasks added in this channel yet';
  var areYouSureYouWantToExitTeam = _languageAndAvatarController.changeLanguageModel.value.translations?.areYouSureYouWantToExitTeam ?? "Are you sure you want to\nexit team?";
  var translating = _languageAndAvatarController.changeLanguageModel.value.translations?.translating ?? "Translating...";

  ///mit dashboard
  var global = _languageAndAvatarController.changeLanguageModel.value.translations?.global ?? "Global";
  var markIsLive = _languageAndAvatarController.changeLanguageModel.value.translations?.markIsLive ?? "MARK is Live";
  var executions = _languageAndAvatarController.changeLanguageModel.value.translations?.execution ?? "executions";
  var inswa = "INSWA";
  var afr = "AFR";
  var naou = "NAOU";
  var latam = "LATAM";
  var eme = "EME";
  var asp = "ASP";
  var jsk = "JSK";
  var gcm = "GCM";
  var eur = "EUR";

  /// photos (Execution)
  var listening = _languageAndAvatarController.changeLanguageModel.value.translations?.listening ?? "Listening...";
  var yourMicrophoneIsNowActive =
      _languageAndAvatarController.changeLanguageModel.value.translations?.yourMicrophoneIsNowActive ??
          "Your microphone is now active";
  var microphoneDisabled =
      _languageAndAvatarController.changeLanguageModel.value.translations?.microphoneDisabled ?? "Microphone Disabled";
  var unableToStartSpeechRecognitionPleaseCheckYourDevice = _languageAndAvatarController
      .changeLanguageModel.value.translations?.unableToStartSpeechRecognitionPleaseCheckYourDevice ??
      "Unable to start speech recognition. Please check your device.";
  var oK = "OK";
  var speechStopped =
      _languageAndAvatarController.changeLanguageModel.value.translations?.speechStopped ?? "Speech Stopped";
  var theMicrophoneIsNowTurnedOff =
      _languageAndAvatarController.changeLanguageModel.value.translations?.theMicrophoneIsNowTurnedOff ??
          "The microphone is now turned off";
  var searchByOUCountryAndHashtag =
      _languageAndAvatarController.changeLanguageModel.value.translations?.searchByOuCountryAndHashtag ??
          'Search by OU,Country,and Hashtag';
  var oUs = _languageAndAvatarController.changeLanguageModel.value.translations?.oUs ?? 'OUs';
  var popularHastags =
      _languageAndAvatarController.changeLanguageModel.value.translations?.popularHastags ?? 'Popular hastags';
  var globe = "Globe";
  var days = "days";
  var hashtag = "hashtag";
  var live1 = "Live";

  /// connect hub
  var details = _languageAndAvatarController.changeLanguageModel.value.translations?.details ?? 'Details';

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
  var edit = _languageAndAvatarController.changeLanguageModel.value.translations?.edit ?? 'Edit';
  var tnc = _languageAndAvatarController.changeLanguageModel.value.translations?.tnc ?? 'End-User License Agreement';
  var privacyPolicyCaps =
      _languageAndAvatarController.changeLanguageModel.value.translations?.privacyPolicyCaps ?? 'Privacy policy';
  var disclaimer = _languageAndAvatarController.changeLanguageModel.value.translations?.disclaimer ?? 'Disclaimer';
  var support = _languageAndAvatarController.changeLanguageModel.value.translations?.support ?? 'Support';
  var logout = _languageAndAvatarController.changeLanguageModel.value.translations?.logout ?? 'Logout';
  var areYouSureYouWantTo = _languageAndAvatarController.changeLanguageModel.value.translations?.areYouSureYouWantTo ??
      'Are you sure you want to';
  var logOut1 = _languageAndAvatarController.changeLanguageModel.value.translations?.logOut1 ?? 'logout?';
  var confirmLogout =
      _languageAndAvatarController.changeLanguageModel.value.translations?.confirmLogout ?? 'Confirm Logout';
  var profile = _languageAndAvatarController.changeLanguageModel.value.translations?.profile ?? 'Profile';
  var language = _languageAndAvatarController.changeLanguageModel.value.translations?.language ?? 'Language';
  var ou = _languageAndAvatarController.changeLanguageModel.value.translations?.ou ?? 'OU';

  var selectedOu = _languageAndAvatarController.changeLanguageModel.value.translations?.selectedOu ?? 'Selected OU';
  var otherOu = _languageAndAvatarController.changeLanguageModel.value.translations?.otherOu ?? 'Other OU';

  /// change language
  var selectedLanguage =
      _languageAndAvatarController.changeLanguageModel.value.translations?.selectedLanguage ?? 'Selected language';
  var otherLanguages =
      _languageAndAvatarController.changeLanguageModel.value.translations?.otherLanguages ?? 'Other languages';

  /// edit profile
  var tapToChangeAvatar = 'Tap to change avatar';
  var enterName = 'Enter name';
  var mobileNumberCaps = 'Mobile number';
  var enterEmail = 'Enter email';

  ///notification
  var notification =
      _languageAndAvatarController.changeLanguageModel.value.translations?.notification ?? "Notification";
  var all = _languageAndAvatarController.changeLanguageModel.value.translations?.all ?? 'All';
  var unread = _languageAndAvatarController.changeLanguageModel.value.translations?.unread ?? 'Unread';
  var read = _languageAndAvatarController.changeLanguageModel.value.translations?.read ?? 'Read';

  /// chat room
  var oneNetworkOneWeekTrueGlobalImpact =
      _languageAndAvatarController.changeLanguageModel.value.translations?.oneNetworkOneWeekTrueGlobalImpact ??
          'ONE NETWORK, ONE WEEK, TRUE GLOBAL IMPACT.';
  var markTeam = _languageAndAvatarController.changeLanguageModel.value.translations?.markTeam ?? 'Mark team';
  var typeAMessage =
      _languageAndAvatarController.changeLanguageModel.value.translations?.typeAMessage ?? 'Type a message...';
  var pinnedChat = _languageAndAvatarController.changeLanguageModel.value.translations?.pinnedChat ?? "Pinned chat";
  var allChats = _languageAndAvatarController.changeLanguageModel.value.translations?.allChats ?? "All chats";
  var inCompleted = _languageAndAvatarController.changeLanguageModel.value.translations?.inProgress ?? "In Progress";
  var completed1 = _languageAndAvatarController.changeLanguageModel.value.translations?.completed ?? "Completed";

  var termAndConditionHTMLDATA =
      "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Mobile Application End User License Agreement</title>\n    <style>\n        body {\n            font-family: Arial, sans-serif;\n            margin: 20px;\n            line-height: 1.6;\n        }\n        h1, h2, h3 {\n            color: #333;\n        }\n        p {\n            margin-bottom: 15px;\n        }\n        ul {\n            margin-bottom: 15px;\n        }\n    </style>\n</head>\n<body>\n    <h4>Mobile Application End User License Agreement</h4>\n    <p>This Mobile Application End User License Agreement (\"Agreement\") is a binding agreement between you (\"End User\" or \"You\") and Coca-Cola India Private Limited. (\"Company\"). This Agreement governs your use of the Mark Application on a single mobile device owned or otherwise controlled by You (the \"Application\"). The Application is licensed, not sold, to you.</p>\n\n<!--     \n    <p>BY CLICKING THE \"AGREE\" BUTTON OR BY DOWNLOADING, INSTALLING OR OTHERWISE USING THE APPLICATION, YOU (A) ACKNOWLEDGE THAT YOU HAVE READ AND UNDERSTAND THIS AGREEMENT; (B) REPRESENT THAT YOU ARE 18 YEARS OF AGE OR OLDER/OF LEGAL AGE TO ENTER INTO A BINDING AGREEMENT; AND (C) ACCEPT THIS AGREEMENT AND AGREE THAT YOU ARE LEGALLY BOUND BY ITS TERMS. IF YOU DO NOT AGREE TO THESE TERMS, DO NOT DOWNLOAD, INSTALL OR USE THE APPLICATION AND DELETE IT FROM YOUR MOBILE DEVICE.</p>\n    <p><b>License Grant. </b>Subject to the terms of this Agreement, Company grants You a limited, non-exclusive, revocable and non-transferable license to download, install, and use the Application for the limited purpose of participation in the MARK Event which is a market recruitment and activation event organised by The Coca-Cola Company, its affiliates and its authorized botting companies only, on a single mobile device owned or otherwise controlled by You (\"Mobile Device\").</p>\n     -->\n    <!-- <h2>License Grant</h2> -->\n    <!-- <p>Subject to the terms of this Agreement, Company grants You a limited, non-exclusive, revocable and non-transferable license to download, install, and use the Application for the limited purpose of participation in the MARK Event.</p> -->\n    \n    <!-- <h2><b>License Restrictions.</b> You shall not</h2>\n    <ul>\n        <li>Copy the Application, except as expressly permitted by this license</li>\n        <li>Modify, translate, adapt, or otherwise create derivative works or improvements, whether or not patentable, of the Application</li>\n        <li>Reverse engineer, disassemble, decompile, decode, or otherwise attempt to derive or gain access to the source code of the Application or any part thereof</li>\n        <li>Remove, delete, alter, or obscure any trademarks or any copyright, trademark, patent, or other intellectual property or proprietary rights notices from the Application, including any copy thereof;</li>\n        <li>Rent, lease, lend, sell, sublicense, assign, distribute, publish, transfer, or otherwise make available the Application, or any features or functionality of the Application, to any third party for any reason, including by making the Application available on a network where it is capable of being accessed by more than one device at any time;</li>\n        <li>Remove, disable, circumvent, or otherwise create or implement any workaround to any copy protection, rights management, or security features in or protecting the Application; or</li>\n        <li>vii.\tuse the Application in, or in association with, the design, construction, maintenance, or operation of any hazardous environments or systems, including any power generation systems; aircraft navigation or communication systems, air traffic control systems, or any other transport management systems; safety-critical applications, including medical or life-support systems, vehicle operation applications or any police, fire, or other safety response systems; and military or aerospace applications, weapons systems, or environments.</li>\n      </ul>\n    \n    <p><b>Reservation of Rights.</b> You acknowledge and agree that the Application is provided under license, and not sold, to you. You do not acquire any ownership interest in the Application under this Agreement, or any other rights thereto other than to use the Application for the MARK event in accordance with the license granted, and subject to all terms, conditions, and restrictions, under this Agreement. Company reserves and shall retain its entire right, title, and interest in and to the Application, including all copyrights, trademarks, and other intellectual property rights therein or relating thereto, except as expressly granted to You in this Agreement.</p>\n    <p><b>Collection and Use of Your Personal Information.</b> Please see the Privacy Notice linked here <a href=\"https://www.coca-cola.com/us/en/legal/privacy-policy\">https://www.coca-cola.com/us/en/legal/privacy-policy</a> for more information about the details how your Personal Information that is input into the Application will be processed.  By using the Application, You represent that You have reviewed the Privacy Notice and understand the notifications set forth therein. You are responsible for the veracity, accuracy, validity and authenticity of the information provided and undertake to keep it duly updated. Regarding the photos and information, You are allowed to upload, You should have the right and permission to upload and share those photos.  </p>\n    \n    <p><b>Updates.</b> Company may from time to time in its sole discretion develop and provide Application updates, which may include upgrades, bug fixes, patches, other error corrections, and/or new features (collectively, including related documentation, \"Updates\"). Updates may also modify or delete in their entirety certain features and functionality. You agree that Company has no obligation to provide any Updates or to continue to provide or enable any particular features or functionality. Based on your Mobile Device settings, when your Mobile Device is connected to the internet either:</p>\n    <p>the Application will automatically download and install all available Updates; or</p>\n    <p>You may receive notice of or be prompted to download and install available Updates.</p>\n\n    <p>You shall promptly download and install all Updates and acknowledge and agree that the Application or portions thereof may not properly operate should You fail to do so. You further agree that all Updates will be deemed part of the Application and be subject to all terms and conditions of this Agreement.</p>\n    \n    <p><b>Third-Party Materials.</b> The Application may display, include, or make available third-party content (including data, information, applications, and other products, services, and/or materials) or provide links to third-party websites or services, including through third-party advertising (\"Third-Party Materials\"). You acknowledge and agree that Company is not responsible for Third-Party Materials, including their accuracy, completeness, timeliness, validity, copyright compliance, legality, decency, quality, or any other aspect thereof. Company does not assume and will not have any liability or responsibility to You or any other person or entity for any Third-Party Materials. Third-Party Materials and links thereto are provided solely as a convenience to you, and You access and use them entirely at your own risk and subject to such third parties' terms and conditions.</p>\n    <p>This Agreement remains in effect until terminated by You or the Company.</p>\n    \n    <h2><b>Term and Termination.</b></h2>\n    <p>The term of Agreement commences when You download or install the Application and will continue in effect until terminated by You or Company as set forth in this Section</p>\n    <p>You may terminate this Agreement by deleting the Application and all copies thereof from your Mobile Device.</p>\n    \n    <p>Company may terminate this Agreement at any time without notice. In addition, this Agreement will terminate immediately and automatically without any notice if You violate any of the terms and conditions of this Agreement.</p>\n    \n    <h2><b>Upon termination:</b></h2>\n    <p>All rights granted to You under this Agreement will also terminate; and</p>\n    <p>You must cease all use of the Application and delete all copies of the Application from your Mobile Device and account.</p>\n\n    <p>Termination will not limit any of Company's rights or remedies at law or in equity.</p>\n\n    <p>Disclaimer of Warranties. THE APPLICATION IS PROVIDED TO END USER \"AS IS\" AND WITH ALL FAULTS AND DEFECTS WITHOUT WARRANTY OF ANY KIND. TO THE MAXIMUM EXTENT PERMITTED UNDER APPLICABLE LAW, COMPANY, ON ITS OWN BEHALF AND ON BEHALF OF ITS AFFILIATES AND ITS AND THEIR RESPECTIVE LICENSORS AND SERVICE PROVIDERS, EXPRESSLY DISCLAIMS ALL WARRANTIES, WHETHER EXPRESS, IMPLIED, STATUTORY, OR OTHERWISE, WITH RESPECT TO THE APPLICATION, INCLUDING ALL IMPLIED WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE, TITLE, AND NON-INFRINGEMENT, AND WARRANTIES THAT MAY ARISE OUT OF COURSE OF DEALING, COURSE OF PERFORMANCE, USAGE, OR TRADE PRACTICE. WITHOUT LIMITATION TO THE FOREGOING, COMPANY PROVIDES NO WARRANTY OR UNDERTAKING, AND MAKES NO REPRESENTATION OF ANY KIND THAT THE APPLICATION WILL MEET YOUR REQUIREMENTS, ACHIEVE ANY INTENDED RESULTS, BE COMPATIBLE, OR WORK WITH ANY OTHER SOFTWARE, APPLICATIONS, SYSTEMS, OR SERVICES, OPERATE WITHOUT INTERRUPTION, MEET ANY PERFORMANCE OR RELIABILITY STANDARDS, OR BE ERROR-FREE, OR THAT ANY ERRORS OR DEFECTS CAN OR WILL BE CORRECTED.</p>\n    <p>SOME JURISDICTIONS DO NOT ALLOW THE EXCLUSION OF OR LIMITATIONS ON IMPLIED WARRANTIES OR THE LIMITATIONS ON THE APPLICABLE STATUTORY RIGHTS OF A CONSUMER, SO SOME OR ALL OF THE ABOVE EXCLUSIONS AND LIMITATIONS MAY NOT APPLY TO YOU.</p>\n    <p><b>Limitation of Liability.</b> TO THE FULLEST EXTENT PERMITTED BY APPLICABLE LAW, IN NO EVENT WILL COMPANY OR ITS AFFILIATES, OR ANY OF ITS OR THEIR RESPECTIVE LICENSORS OR SERVICE PROVIDERS, HAVE ANY LIABILITY ARISING FROM OR RELATED TO YOUR USE OF OR INABILITY TO USE THE APPLICATION FOR:</p>\n\n\n    <p>PERSONAL INJURY, PROPERTY DAMAGE, LOST PROFITS, COST OF SUBSTITUTE GOODS OR SERVICES, LOSS OF DATA, LOSS OF GOODWILL, BUSINESS INTERRUPTION, COMPUTER FAILURE OR MALFUNCTION, OR ANY OTHER CONSEQUENTIAL, INCIDENTAL, INDIRECT, EXEMPLARY, SPECIAL, OR PUNITIVE DAMAGES.</p>\n    <p>DIRECT DAMAGES IN AMOUNTS THAT IN THE AGGREGATE EXCEED THE AMOUNT ACTUALLY PAID BY YOU FOR THE APPLICATION.</p>\n    <p>THE FOREGOING LIMITATIONS WILL APPLY WHETHER SUCH DAMAGES ARISE OUT OF BREACH OF CONTRACT, TORT (INCLUDING NEGLIGENCE), OR OTHERWISE AND REGARDLESS OF WHETHER SUCH DAMAGES WERE FORESEEABLE OR COMPANY WAS ADVISED OF THE POSSIBILITY OF SUCH DAMAGES. SOME JURISDICTIONS DO NOT ALLOW CERTAIN LIMITATIONS OF LIABILITY SO SOME OR ALL OF THE ABOVE LIMITATIONS OF LIABILITY MAY NOT APPLY TO YOU.</p>\n    <p><b>Indemnification.</b> You agree to indemnify, defend, and hold harmless Company and its officers, directors, employees, agents, affiliates and assigns from and against any and all losses, damages, liabilities, deficiencies, claims, actions, judgments, settlements, interest, awards, penalties, fines, costs, or expenses of whatever kind, including reasonable attorneys' fees, arising from or relating to your use or misuse of the Application or your breach of this Agreement, including but not limited to the content You submit or make available through this Application.</p>\n    <p><b>Export Regulation.</b> The Application may be subject to US and other jurisdictions export control laws and sanctions laws and regulations. You shall not, directly or indirectly, export, re-export, or release the Application to, or make the Application accessible from, any jurisdiction or country to which export, re-export, or release is prohibited by law, rule, or regulation. You shall comply with all export control and sanction laws and regulations that apply to your use of the Application, including but not limited to a) the Export Administration Regulations maintained by the US Department of Commerce, (b) trade and economic sanctions maintained by the US Treasury Department's Office of Foreign Assets Control, and (c) the International Traffic in Arms Regulations maintained by the US Department of State. These laws and regulations include restrictions on destinations, users, and end use. You agree not to use the Application any purposes prohibited by applicable law, including, without limitation, the development, design, manufacture or production of nuclear, chemical or biological weapons. By downloading, installing or otherwise using the Application, You represent and warrant that You are not located in any U.S. embargoed countries or listed on the U.S. Treasury Department's list of Specially Designated Nationals or the U.S. Department of Commerce Denied Person's List or Entity List or any other restricted party lists.</p>\n\n\n    <p></b>Severability.</b> If any provision of this Agreement is illegal or unenforceable under applicable law, the remainder of the provision will be amended to achieve as closely as possible the effect of the original term and all other provisions of this Agreement will continue in full force and effect.</p>\n\n    <p><b>Governing Law.</b> This Agreement will be governed by the laws of are governed by the laws of India. The parties waive the jurisdiction that may correspond to their domicile and agree that any dispute will be submitted to the jurisdiction of the Indian Courts.</p>\n    <p><b>Entire Agreement.</b> This Agreement constitutes the entire agreement between You and Company with respect to the Application and supersede all prior or contemporaneous understandings and agreements, whether written or oral, with respect to the Application.</p>\n    <p><b>Waiver.</b> No failure to exercise, and no delay in exercising, on the part of either party, any right or any power hereunder shall operate as a waiver thereof, nor shall any single or partial exercise of any right or power hereunder preclude further exercise of that or any other right hereunder. In the event of a conflict between this Agreement and any applicable purchase or other terms, the terms of this Agreement shall govern.</p> -->\n\n  </body>\n</html>";
  var privacyPolicyHTMLData =
      "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Privacy Policy - Coca-Cola</title>\n    <style>\n        body {\n            font-family: Arial, sans-serif;\n        }\n        .container {\n            max-width: 900px;\n            margin: 0 auto;\n            padding: 20px;\n        }\n        .title h1 {\n            text-align: center;\n        }\n        .text p {\n            text-align: center;\n            line-height: 1.6;\n        }\n    </style>\n</head>\n<body>\n\n  <div class=\"container responsivegrid eight-columns-width\">\n        <div id=\"container-abd792c6b1\" class=\"cmp-container\">\n\n            <!-- Title -->\n            <div class=\"title\">\n                <h1 class=\"cmp-title__text\">Welcome to the Coca‑Cola Consumer Privacy Policy</h1>\n            </div>\n\n            <!-- Privacy Introduction -->\n            <div class=\"text\">\n                <p>\n                    The Coca‑Cola Company and its affiliates (together, <b>Coca‑Cola</b> or <b>we</b>) take your right to privacy seriously.\n                    We appreciate that you trust us with your personal information, and respecting your privacy is at the core of our interactions with you.\n                </p>\n            </div>\n\n            <!-- Privacy Principles -->\n            <div class=\"text\">\n                <p><b>Coca‑Cola’s handling of personal information is guided by these principles:</b></p>\n            </div>\n\n            <div class=\"text\">\n                <p><b>Transparency • Respect • Trust • Fairness</b></p>\n            </div>\n\n            <!-- Effective Date & Policy Details -->\n            <div class=\"text\">\n                <p><b>Effective Date: May 9, 2024</b></p>\n                <p>\n                    The Coca‑Cola Consumer Privacy Policy (<b>Privacy Policy</b>) describes the personal information that Coca‑Cola collects from or about users of \n                    the websites, mobile applications (<i><b>Apps</b></i>), widgets, and other online and offline services that Coca‑Cola operates (together, the \n                    <i><b>Services</b></i>) and how we use and protect that personal information. This Privacy Policy also explains how users can make choices \n                    about their personal information.\n                </p>\n                <p>\n                    When we refer to <i><b>personal information</b></i> (sometimes referred to as <i><b>personal data</b></i> under some laws) in this Privacy Policy, \n                    we mean information that identifies or can be used to identify an individual human being. This means that personal information includes \n                    direct identifiers (such as name) and indirect identifiers (such as computer or mobile device ID and IP address). \n                </p>\n                <p>\n                    How we collect, use, and protect your personal information is subject to the laws in the places in which we operate.\n                    This means that we may have different practices in different places. For more information, please see \n                    <u>Privacy Rights and Choices</u>, which includes additional descriptions of your rights and our obligations in certain key jurisdictions \n                    and who to contact.\n                </p>\n                <p><b>IF YOU HAVE QUESTIONS ABOUT HOW COCA-COLA PROCESSES YOUR PERSONAL INFORMATION, PLEASE CONTACT</b></p>\n                <!-- <p>\n                    <a href=\"mailto:PRIVACY@COCA-COLA.COM\" target=\"_blank\" rel=\"noopener noreferrer\">\n                        PRIVACY@COCA-COLA.COM\n                    </a>\n                </p> -->\n                <!-- <p>To know more <a href=\"https://www.coca-cola.com/us/en/legal/privacy-policy\">click here...</a></p> -->\n                \n            </div>\n\n        </div>\n    </div>\n\n</body>\n</html>";

  var resendOtpIN = _languageAndAvatarController.changeLanguageModel.value.translations?.resendOtpIn ?? 'Resend OTP in';

  var noCommentFound =
      _languageAndAvatarController.changeLanguageModel.value.translations?.noCommentFound ?? 'No Comments Yet';
  var yes = _languageAndAvatarController.changeLanguageModel.value.translations?.yes ??'Yes';
  var no = _languageAndAvatarController.changeLanguageModel.value.translations?.no ??'No';
  var deleteConfirmation = _languageAndAvatarController.changeLanguageModel.value.translations?.deleteConfirmation ??"Are you sure you want to delete?";
  var confirmation = _languageAndAvatarController.changeLanguageModel.value.translations?.confirmation ??"Confirm Deletion";
  var confirm = _languageAndAvatarController.changeLanguageModel.value.translations?.confirm ??"Confirm";

  /// select role
  var markParticipant = _languageAndAvatarController.changeLanguageModel.value.translations?.markParticipant ?? 'MARK PARTICIPANT';
  var markRouteLeader = _languageAndAvatarController.changeLanguageModel.value.translations?.markRouteLeader ?? 'MARK ROUTE LEADER';
  var weSeeThatYouAreUsingAuthorizedEmailPleaseFillTheFormBelowToProceedFurther = _languageAndAvatarController.changeLanguageModel.value.translations?.weSeeThatYouAreUsingAuthorizedEmailPleaseFillTheFormBelowToProceedFurther ??
      'For those joining a Route Leader to\nexecute tasks during MARK (suitable\nfor TCCC and Support\nFunction teams).';
  var selectYourRole = _languageAndAvatarController.changeLanguageModel.value.translations?.selectYourRole ?? 'Select your role';
  var oneLastStepAndYouReReadyToExploreToKOMARK = _languageAndAvatarController.changeLanguageModel.value.translations?.oneLastStepAndYouReReadyToExploreToKomark ?? "One last step and you're ready to explore to KO MARK!";

  var forThoseLeadingTeamAndHostingQRCodeToLetOthersJoinTheirTeamOurBottlingPartnerSalesTeams = _languageAndAvatarController.changeLanguageModel.value.translations?.forThoseLeadingTeamAndHostingQrCodeToLetOthersJoinTheirTeamOurBottlingPartnerSalesTeams ??
      "For those leading a team and hosting\na QR code to let others join\ntheir team (e.g. Our Bottling Partner Sales\nteams).";

  var useTheDropdownToInteract = "Tap to view country level";
  var clickARegionOrUseTheDropdownToInteract =
      "Back to global view";

  var justNow = "Just now";
  var minAgo = "min ago";
  var hour = "hour";
  var ago = "ago";
  var day = "day";
  var week = "week";
  var month = "month";
  var year = "year";
  var s = "s";
  var topComments = _languageAndAvatarController.changeLanguageModel.value.translations?.topComments ?? "Top comments";

  var writeWhatOnYourMind = _languageAndAvatarController.changeLanguageModel.value.translations?.writeWhatOnYourMind ?? 'Start typing here....';

  var receiveOTPVia = _languageAndAvatarController.changeLanguageModel.value.translations?.receiveOtpVia ?? "Receive OTP via";

  var whatsApp = _languageAndAvatarController.changeLanguageModel.value.translations?.whatsApp ?? "WhatsApp";
  var sec = _languageAndAvatarController.changeLanguageModel.value.translations?.sec ?? "sec";
  var registration = _languageAndAvatarController.changeLanguageModel.value.translations?.registration ?? "Registration";
  var looksLikeYouUsingAuthorizedEmailButHavenRegisteredForMARKYet = _languageAndAvatarController.changeLanguageModel.value.translations?.looksLikeYouUsingAuthorizedEmailButHavenRegisteredForMarkYet ??
      "Looks like you're using an authorized email, but haven't registered for MARK yet.";

  var registerNo = _languageAndAvatarController.changeLanguageModel.value.translations?.registerNo ?? "Register now";
  var inTwoQuickStepsToLog = _languageAndAvatarController.changeLanguageModel.value.translations?.inTwoQuickStepsToLog ?? "in two quick steps to log in!";
  var firstName = _languageAndAvatarController.changeLanguageModel.value.translations?.firstName ?? "First Name";
  var egJane = _languageAndAvatarController.changeLanguageModel.value.translations?.egJane ?? "Eg. Jane ";
  var enterFirstName = _languageAndAvatarController.changeLanguageModel.value.translations?.enterFirstName ?? "Enter first name";
  var lastName = _languageAndAvatarController.changeLanguageModel.value.translations?.lastName ?? "Last Name";
  var egCopper = _languageAndAvatarController.changeLanguageModel.value.translations?.egCopper ?? "Eg. Copper";
  var enterLastName = _languageAndAvatarController.changeLanguageModel.value.translations?.enterLastName ?? "Enter last name";
  var emailAddress1 = _languageAndAvatarController.changeLanguageModel.value.translations?.emailAddress1 ?? "Email address";
  var emailVerified = _languageAndAvatarController.changeLanguageModel.value.translations?.emailVerified ?? "Email verified";
  var egYourMail = _languageAndAvatarController.changeLanguageModel.value.translations?.egYourMail ?? "Eg. yourmail@mail.com";
  var verifyYourEmail = _languageAndAvatarController.changeLanguageModel.value.translations?.verifyYourEmail ?? "Verify your email (Mandatory)";
  var mobileNumber1 = _languageAndAvatarController.changeLanguageModel.value.translations?.mobileNumber1 ?? "Mobile Number";
  var egNumber = _languageAndAvatarController.changeLanguageModel.value.translations?.egNumber ?? "Eg. (480) 555-0103";
  var invalidPhoneNumber = _languageAndAvatarController.changeLanguageModel.value.translations?.invalidPhoneNumber ?? "Invalid phone number";
  var selectCountry = _languageAndAvatarController.changeLanguageModel.value.translations?.selectCountry ?? "Select Country";
  var verifyEmail = _languageAndAvatarController.changeLanguageModel.value.translations?.verifyEmail ?? "Verify email";
  var chooseYourRole = _languageAndAvatarController.changeLanguageModel.value.translations?.chooseYourRole ?? "Choose Your Role";
  var getStartedWithMARK = _languageAndAvatarController.changeLanguageModel.value.translations?.getStartedWithMark ?? "Get Started with MARK";
  var noInternetConnection = _languageAndAvatarController.changeLanguageModel.value.translations?.noInternetConnection ?? "No internet connection";
  var backOnline = _languageAndAvatarController.changeLanguageModel.value.translations?.backOnline ?? "Back online";
  var microphonePermissionDenied = _languageAndAvatarController.changeLanguageModel.value.translations?.microphonePermissionDenied ?? "Microphone Permission Denied";
  var pleaseAllowMicrophoneAccessToUseVoiceSearch = _languageAndAvatarController.changeLanguageModel.value.translations?.pleaseAllowMicrophoneAccessToUseVoiceSearch ?? "Please allow microphone access to use voice search.";
  var microphonePermissionPermanentlyDenied = _languageAndAvatarController.changeLanguageModel.value.translations?.microphonePermissionPermanentlyDenied ?? "Microphone Permission Permanently Denied";

  var goToSettingsAndEnableMicrophoneAccess = _languageAndAvatarController.changeLanguageModel.value.translations?.goToSettingsAndEnableMicrophoneAccess ?? "Go to settings and enable microphone access.";

var noCountry=_languageAndAvatarController.changeLanguageModel.value.translations?.noCountry ?? "No Country";
var egIndia=_languageAndAvatarController.changeLanguageModel.value.translations?.egIndia ?? "Eg. India";

var worldMostPopularSoda=_languageAndAvatarController.changeLanguageModel.value.translations?.worldMostPopularSoda ?? "World's Most Popular Soda";
var soldInOverCountriesWorldwide=_languageAndAvatarController.changeLanguageModel.value.translations?.soldInOverCountriesWorldwide ?? "Sold in over 200 countries worldwide.";
var cokeRed=_languageAndAvatarController.changeLanguageModel.value.translations?.cokeRed ?? "Coke Red";
var backToTheLateCentury=_languageAndAvatarController.changeLanguageModel.value.translations?.backToTheLateCentury ?? "Its iconic red label dates back to the late 19th century.";
var dietCoke=_languageAndAvatarController.changeLanguageModel.value.translations?.dietCoke ?? "Diet Coke";

var launchedCalorieSoftDrink=_languageAndAvatarController.changeLanguageModel.value.translations?.launchedCalorieSoftDrink ?? "Launched in 1982, it became the best-selling low-calorie soft drink.";
var clickHereToVerify=_languageAndAvatarController.changeLanguageModel.value.translations?.clickHereToVerify ?? "CLICK HERE to VERIFY YOUR MAIL";
  var goBack=_languageAndAvatarController.changeLanguageModel.value.translations?.goBack ?? "Go Back";
  var countryLevel=_languageAndAvatarController.changeLanguageModel.value.translations?.countryLevel ?? "Country Level";

  var noExecutionsDoneYetDay =
      _languageAndAvatarController.changeLanguageModel.value.translations?.noExecutionsDoneYetDay ?? 'No Executions Done';

  var yetForDay =
      _languageAndAvatarController.changeLanguageModel.value.translations?.yetForDay ?? 'Yet for the Day';

  var pleaseCheckForAnyTyposOrTryDifferentKeywords =
      _languageAndAvatarController.changeLanguageModel.value.translations?.pleaseCheckForAnyTyposOrTryDifferentKeywords ?? 'Please check for any typos or try different keywords';



}
