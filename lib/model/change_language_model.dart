// To parse this JSON data, do
//
//     final changeLanguageModel = changeLanguageModelFromJson(jsonString);

import 'dart:convert';

ChangeLanguageModel changeLanguageModelFromJson(String str) =>
    ChangeLanguageModel.fromJson(json.decode(str));

String changeLanguageModelToJson(ChangeLanguageModel data) =>
    json.encode(data.toJson());

class ChangeLanguageModel {
  String? status;
  String? message;
  String? currentLang;
  Translations? translations;

  ChangeLanguageModel({
    this.status,
    this.message,
    this.currentLang,
    this.translations,
  });

  ChangeLanguageModel copyWith({
    String? status,
    String? message,
    String? currentLang,
    Translations? translations,
  }) =>
      ChangeLanguageModel(
        status: status ?? this.status,
        message: message ?? this.message,
        currentLang: currentLang ?? this.currentLang,
        translations: translations ?? this.translations,
      );

  factory ChangeLanguageModel.fromJson(Map<String, dynamic> json) =>
      ChangeLanguageModel(
        status: json["status"],
        message: json["message"],
        currentLang: json["currentLang"],
        translations: json["translations"] == null ? null : Translations
            .fromJson(json["translations"]),
      );

  Map<String, dynamic> toJson() =>
      {
        "status": status,
        "message": message,
        "currentLang": currentLang,
        "translations": translations?.toJson(),
      };
}

class Translations {
  String? home;
  String? myMark;
  String? dashboard;
  String? photos;
  String? explore;
  String? success;
  String? errorWord;
  String? internet;
  String? checkYourInternetConnection;
  String? serverError;
  String? errorStatusCode;
  String? noMoreDataAvailable;
  String? youHaveReachedTheLastPage;
  String? requestTimeOutPleaseTryAgainWithBetterConnection;
  String? unauthorisedLoginSessionExpired;
  String? tooManyAttempts;
  String? loading;
  String? pleaseWait;
  String? uploadingYouPost;
  String? verifyingYou;
  String? pinnedChat;
  String? allChats;
  String? listening;
  String? yourMicrophoneIsNowActive;
  String? microphoneDisabled;
  String? unableToStartSpeechRecognitionPleaseCheckYourDevice;
  String? speechStopped;
  String? theMicrophoneIsNowTurnedOff;
  String? welcomeTo;
  String? oneNetwork;
  String? trueText;
  String? global;
  String? impact;
  String? welcomeBack;
  String? awesome;
  String? youAreAllSetFor;
  String? trueGlobalImpact;
  String? signInToYourAccount;
  String? enterYourEmail;
  String? wrongEmail;
  String? validEmail;
  String? enterYourMobileNumber;
  String? wrongMobileNumber;
  String? validMobileNumber;
  String? iAgreeToThe;
  String? termsAndConditions;
  String? iHaveReadAndUnderstoodThe;
  String? privacyPolicy;
  String? signIn;
  String? emailAddress;
  String? mobileNumber;
  String? enterVerificationCode;
  String? verifyOtp;
  String? change;
  String? agreeAndProceed;
  String? step;
  String? languageSelection;
  String? avatarSelection;
  String? selectLanguage;
  String? selectAvatar;
  String? skipForNow;
  String? next;
  String? randomize;
  String? upload;
  String? saveAndContinue;
  String? gallery;
  String? camera;
  String? cancel;
  String? edit;
  String? tnc;
  String? support;
  String? logout;
  String? areYouSureYouWantTo;
  String? logOut1;
  String? confirmLogout;
  String? profile;
  String? termsAndCondition;
  String? language;
  String? selectedLanguage;
  String? otherLanguages;
  String? tapToChangeAvatar;
  String? enterName;
  String? saveChanges;
  String? takeAPhoto;
  String? submit;
  String? post;
  String? all;
  String? unread;
  String? read;
  String? searchByOuCountryAndHashtag;
  String? oUs;
  String? popularHastags;
  String? live;
  String? takeActionNow;
  String? execution;
  String? joinNow;
  String? getLatestUpdates;
  String? connectNow;
  String? marketActivationRecruitmentWeek;
  String? comments;
  String? showMore;
  String? showLess;
  String? showOriginal;
  String? translate;
  String? newPost;
  String? writeWhatOnYourMind;
  String? share;
  String? addMedia;
  String? noMediaSelected;
  String? pleaseSelectMediaBeforeSharing;
  String? activeUsers;
  String? activeTeams;
  String? moreOptions;
  String? delete;
  String? report;
  String? likes;
  String? whatNew;
  String? addComment;
  String? likedAlready;
  String? like;
  String? select;
  String? noMediaFound;
  String? markIsLive;
  String? executions;
  String? notification;
  String? appName;
  String? noDataFound;
  String? mobileNumberAllCaps;
  String? privacyPolicySemiColun;
  String? pleaseAcceptEndUserLicenseAgreement;
  String? pleaseAcceptPrivacyPolicy;
  String? email;
  String? codeSentTo;
  String? continueText;
  String? oneNetworkOneWeekTrueGlobalImpact;
  String? markTeam;
  String? typeAMessage;
  String? mobileNumberCaps;
  String? enterEmail;
  String? ou;
  String? privacyPolicyCaps;
  String? disclaimer;
  String? selectedOu;
  String? otherOu;
  String? noBackCameraFound;
  String? humanInFrameAndCameraIsTiltedToTheLeft;
  String? humanInFrameAndCameraIsTiltedToTheRight;
  String? humanInFrame;
  String? cameraIsTiltedToTheLeft;
  String? cameraIsTiltedToTheRight;
  String? lowLight;
  String? pleaseKeepTheCameraSteadyWeAreAnalyzingForAnyHumanDetection;
  String? noImageSelected;
  String? details;
  String? addAnotherImage;
  String? selectExecutionImage;
  String? selectChannel;
  String? enterOutletName;
  String? tapToView;
  String? task;
  String? adventure;
  String? beginsNow;
  String? spottedGreatExecution;
  String? uploadAPic;
  String? onTheGo;
  String? askYourRouteLeader;
  String? myMarkInDoubleQuotes;
  String? section;
  String? joinTeam;
  String? toParticipate;
  String? cameraPermissionDenied;
  String? grantPermissionMessage;
  String? openSettings;
  String? perfect;
  String? meetYourTeamMates;
  String? successfullyJoined;
  String? mark;
  String? team;
  String? teamS;
  String? clickToEnlarge;
  String? addNew;
  String? outlets;
  String? covered;
  String? tasks;
  String? completed;
  String? executionsCaps;
  String? achieved;
  String? teamMembers;
  String? exitTeam;
  String? summary;
  String? noOrderFound;
  String? inProgress;
  String? completedCaps;
  String? pleaseEnterOutlet;
  String? onlyNumberLetter;
  String? pleaseSelectChannel;
  String? moveToTask;
  String? pleaseAddOutletName;
  String? onlyLettersNumbersAndSpacesAreAllowed;
  String? pleaseAnswerAtLeastOneQuestion;
  String? pleaseUploadAtLeastOneImage;
  String? formSubmittedSuccessfully;
  String? errorWhileInsertingJsonData;
  String? tasksWithColon;
  String? editWithSpace;
  String? oneByFour;
  String? twoByFour;
  String? threeByFour;
  String? fourByFour;
  String? showQrcodeToTeamMembers;
  String? barcodeToTeamMembers;
  String? skip;
  String? yourTeamMembers;
  String? yourActivitySummary;
  String? orderDescription;
  String? addNewOutlet;
  String? finish;
  String? yourPostIsBeenSharing;
  String? update;
  String? limitReached;
  String? youCanOnlyPickUpTo20MediaFiles;
  String? failedToPickMediaPleaseTryAgain;
  String? fileTooLarge;
  String? videosMustBeLessThan20Mb;
  String? videoTooLong;
  String? videosMustBeLessThan10MinutesLong;
  String? image;
  String? video;
  String? chooseMediaType;
  String? pleaseAddACaptionOrMediaToPost;
  String? offlineMode;
  String? postSavedLocallyAndWillBeUploadedWhenOnline;
  String? offlinePostUploadedSuccessfully;
  String? unableToFindCommentAtThisIndex;
  String? anUnexpectedErrorOccurred;
  String? failedToCompressVideo;
  String? failedToCompressMedia;
  String? noData;
  String? noChannelDataFoundInLocalStorage;
  String? youDonHaveAnAccess;
  String? whatOnYourMind;
  String? shareItWithEveryone;
  String? editPost;
  String? executionCaps;
  String? bePartOfTheJourney;
  String? search;
  String? pleaseSelectLanguage;
  String? selectYourFavoriteAvatar;
  String? chooseFromLibrary;
  String? pleaseSelectAvatar;
  String? endUserLicenseAgreement;
  String? endUserLicenseAgreementSemiColun;
  String? heyYouAreJustTwoClickAwayFromJoinUs;
  String? loginCompletedSuccessfully;
  String? whichLanguageWouldYouLikeToUse;
  String? youCanUpdateThisLaterInProfileSettings;
  bool? wordAlign;
  String? dashboardTutorialHeading;
  String? markUpdates;
  String? stayInformed;
  String? engage;
  String? newsAndUpdates;
  String? exploreResources;
  String? photoFilter;
  String? filterImages;
  String? tapToViewNews;
  String? accessTraining;
  String? viewWorldwideExecution;
  String? scrollThrough;
  String? uploadTaskImage;
  String? referenceImage;
  String? retakePhoto;
  String? beforeImage;
  String? afterImage;
  String? pleaseUploadImageWithAnswer;
  String? thereAreNoTasksAddedInThisChannelYet;
  String? areYouSureYouWantToExitTeam;
  String? others;
  String? link;
  String? of;
  String? translating;
  String? yes;
  String? no;
  String? deleteConfirmation;
  String? confirmation;
  String? confirm;
  String? wrongEmail1;
  String? receiveOtpVia;
  String? whatsApp;
  String? sec;
  String? youSuccessfullyRegisteredForMark;
  String? updateCredential;
  String? clientIsClosed;
  String? badGateway;
  String? registered;
  String? globe;
  String? days;
  String? hashtag;
  String? live1;
  String? markParticipant;
  String? markRouteLeader;
  String? weSeeThatYouAreUsingAuthorizedEmailPleaseFillTheFormBelowToProceedFurther;
  String? selectYourRole;
  String? oneLastStepAndYouReReadyToExploreToKomark;
  String? forThoseLeadingTeamAndHostingQrCodeToLetOthersJoinTheirTeamOurBottlingPartnerSalesTeams;
  String? useTheDropdownToInteract;
  String? clickARegionOrUseTheDropdownToInteract;
  String? justNow;
  String? minAgo;
  String? hour;
  String? ago;
  String? day;
  String? week;
  String? month;
  String? year;
  String? s;
  String? topComments;
  String? registration;
  String? looksLikeYouUsingAuthorizedEmailButHavenRegisteredForMarkYet;
  String? registerNo;
  String? inTwoQuickStepsToLog;
  String? firstName;
  String? egJane;
  String? enterFirstName;
  String? lastName;
  String? egCopper;
  String? enterLastName;
  String? emailAddress1;
  String? emailVerified;
  String? egYourMail;
  String? verifyYourEmail;
  String? mobileNumber1;
  String? egNumber;
  String? invalidPhoneNumber;
  String? selectCountry;
  String? verifyEmail;
  String? chooseYourRole;
  String? getStartedWithMark;
  String? noInternetConnection;
  String? backOnline;
  String? microphonePermissionDenied;
  String? pleaseAllowMicrophoneAccessToUseVoiceSearch;
  String? microphonePermissionPermanentlyDenied;
  String? goToSettingsAndEnableMicrophoneAccess;
  String? resendOtp;
  String? resendOtpIn;
  String? noCommentFound;
  String? noCountry;
  String? egIndia;

  String? worldMostPopularSoda;
  String? soldInOverCountriesWorldwide;
  String? cokeRed;
  String? backToTheLateCentury;
  String? dietCoke;
  String? launchedCalorieSoftDrink;
  String? clickHereToVerify;
  String? goBack;
  String? countryLevel;
  String? pleaseCheckForAnyTyposOrTryDifferentKeywords;

  String? noExecutionsDoneYetDay;

String? yetForDay;
  Translations({
    this.home,
    this.myMark,
    this.dashboard,
    this.photos,
    this.explore,
    this.success,
    this.errorWord,
    this.internet,
    this.checkYourInternetConnection,
    this.serverError,
    this.errorStatusCode,
    this.noMoreDataAvailable,
    this.youHaveReachedTheLastPage,
    this.requestTimeOutPleaseTryAgainWithBetterConnection,
    this.unauthorisedLoginSessionExpired,
    this.tooManyAttempts,
    this.loading,
    this.pleaseWait,
    this.uploadingYouPost,
    this.verifyingYou,
    this.pinnedChat,
    this.allChats,
    this.listening,
    this.yourMicrophoneIsNowActive,
    this.microphoneDisabled,
    this.unableToStartSpeechRecognitionPleaseCheckYourDevice,
    this.speechStopped,
    this.theMicrophoneIsNowTurnedOff,
    this.welcomeTo,
    this.oneNetwork,
    this.trueText,
    this.global,
    this.impact,
    this.welcomeBack,
    this.awesome,
    this.youAreAllSetFor,
    this.trueGlobalImpact,
    this.signInToYourAccount,
    this.enterYourEmail,
    this.wrongEmail,
    this.validEmail,
    this.enterYourMobileNumber,
    this.wrongMobileNumber,
    this.validMobileNumber,
    this.iAgreeToThe,
    this.termsAndConditions,
    this.iHaveReadAndUnderstoodThe,
    this.privacyPolicy,
    this.signIn,
    this.emailAddress,
    this.mobileNumber,
    this.enterVerificationCode,
    this.verifyOtp,
    this.change,
    this.agreeAndProceed,
    this.step,
    this.languageSelection,
    this.avatarSelection,
    this.selectLanguage,
    this.selectAvatar,
    this.skipForNow,
    this.next,
    this.randomize,
    this.upload,
    this.saveAndContinue,
    this.gallery,
    this.camera,
    this.cancel,
    this.edit,
    this.tnc,
    this.support,
    this.logout,
    this.areYouSureYouWantTo,
    this.logOut1,
    this.confirmLogout,
    this.profile,
    this.termsAndCondition,
    this.language,
    this.selectedLanguage,
    this.otherLanguages,
    this.tapToChangeAvatar,
    this.enterName,
    this.saveChanges,
    this.takeAPhoto,
    this.submit,
    this.post,
    this.all,
    this.unread,
    this.read,
    this.searchByOuCountryAndHashtag,
    this.oUs,
    this.popularHastags,
    this.live,
    this.takeActionNow,
    this.execution,
    this.joinNow,
    this.getLatestUpdates,
    this.connectNow,
    this.marketActivationRecruitmentWeek,
    this.comments,
    this.showMore,
    this.showLess,
    this.showOriginal,
    this.translate,
    this.newPost,
    this.writeWhatOnYourMind,
    this.share,
    this.addMedia,
    this.noMediaSelected,
    this.pleaseSelectMediaBeforeSharing,
    this.activeUsers,
    this.activeTeams,
    this.moreOptions,
    this.delete,
    this.report,
    this.likes,
    this.whatNew,
    this.addComment,
    this.likedAlready,
    this.like,
    this.select,
    this.noMediaFound,
    this.markIsLive,
    this.executions,
    this.notification,
    this.appName,
    this.noDataFound,
    this.mobileNumberAllCaps,
    this.privacyPolicySemiColun,
    this.pleaseAcceptEndUserLicenseAgreement,
    this.pleaseAcceptPrivacyPolicy,
    this.email,
    this.codeSentTo,
    this.continueText,
    this.oneNetworkOneWeekTrueGlobalImpact,
    this.markTeam,
    this.typeAMessage,
    this.mobileNumberCaps,
    this.enterEmail,
    this.ou,
    this.privacyPolicyCaps,
    this.disclaimer,
    this.selectedOu,
    this.otherOu,
    this.noBackCameraFound,
    this.humanInFrameAndCameraIsTiltedToTheLeft,
    this.humanInFrameAndCameraIsTiltedToTheRight,
    this.humanInFrame,
    this.cameraIsTiltedToTheLeft,
    this.cameraIsTiltedToTheRight,
    this.lowLight,
    this.pleaseKeepTheCameraSteadyWeAreAnalyzingForAnyHumanDetection,
    this.noImageSelected,
    this.details,
    this.addAnotherImage,
    this.selectExecutionImage,
    this.selectChannel,
    this.enterOutletName,
    this.tapToView,
    this.task,
    this.adventure,
    this.beginsNow,
    this.spottedGreatExecution,
    this.uploadAPic,
    this.onTheGo,
    this.askYourRouteLeader,
    this.myMarkInDoubleQuotes,
    this.section,
    this.joinTeam,
    this.toParticipate,
    this.cameraPermissionDenied,
    this.grantPermissionMessage,
    this.openSettings,
    this.perfect,
    this.meetYourTeamMates,
    this.successfullyJoined,
    this.mark,
    this.team,
    this.teamS,
    this.clickToEnlarge,
    this.addNew,
    this.outlets,
    this.covered,
    this.tasks,
    this.completed,
    this.executionsCaps,
    this.achieved,
    this.teamMembers,
    this.exitTeam,
    this.summary,
    this.noOrderFound,
    this.inProgress,
    this.completedCaps,
    this.pleaseEnterOutlet,
    this.onlyNumberLetter,
    this.pleaseSelectChannel,
    this.moveToTask,
    this.pleaseAddOutletName,
    this.onlyLettersNumbersAndSpacesAreAllowed,
    this.pleaseAnswerAtLeastOneQuestion,
    this.pleaseUploadAtLeastOneImage,
    this.formSubmittedSuccessfully,
    this.errorWhileInsertingJsonData,
    this.tasksWithColon,
    this.editWithSpace,
    this.oneByFour,
    this.twoByFour,
    this.threeByFour,
    this.fourByFour,
    this.showQrcodeToTeamMembers,
    this.barcodeToTeamMembers,
    this.skip,
    this.yourTeamMembers,
    this.yourActivitySummary,
    this.orderDescription,
    this.addNewOutlet,
    this.finish,
    this.yourPostIsBeenSharing,
    this.update,
    this.limitReached,
    this.youCanOnlyPickUpTo20MediaFiles,
    this.failedToPickMediaPleaseTryAgain,
    this.fileTooLarge,
    this.videosMustBeLessThan20Mb,
    this.videoTooLong,
    this.videosMustBeLessThan10MinutesLong,
    this.image,
    this.video,
    this.chooseMediaType,
    this.pleaseAddACaptionOrMediaToPost,
    this.offlineMode,
    this.postSavedLocallyAndWillBeUploadedWhenOnline,
    this.offlinePostUploadedSuccessfully,
    this.unableToFindCommentAtThisIndex,
    this.anUnexpectedErrorOccurred,
    this.failedToCompressVideo,
    this.failedToCompressMedia,
    this.noData,
    this.noChannelDataFoundInLocalStorage,
    this.youDonHaveAnAccess,
    this.whatOnYourMind,
    this.shareItWithEveryone,
    this.editPost,
    this.executionCaps,
    this.bePartOfTheJourney,
    this.search,
    this.pleaseSelectLanguage,
    this.selectYourFavoriteAvatar,
    this.chooseFromLibrary,
    this.pleaseSelectAvatar,
    this.endUserLicenseAgreement,
    this.endUserLicenseAgreementSemiColun,
    this.heyYouAreJustTwoClickAwayFromJoinUs,
    this.loginCompletedSuccessfully,
    this.whichLanguageWouldYouLikeToUse,
    this.youCanUpdateThisLaterInProfileSettings,
    this.wordAlign,
    this.dashboardTutorialHeading,
    this.markUpdates,
    this.stayInformed,
    this.engage,
    this.newsAndUpdates,
    this.exploreResources,
    this.photoFilter,
    this.filterImages,
    this.tapToViewNews,
    this.accessTraining,
    this.viewWorldwideExecution,
    this.scrollThrough,
    this.uploadTaskImage,
    this.referenceImage,
    this.retakePhoto,
    this.beforeImage,
    this.afterImage,
    this.pleaseUploadImageWithAnswer,
    this.thereAreNoTasksAddedInThisChannelYet,
    this.areYouSureYouWantToExitTeam,
    this.others,
    this.link,
    this.of,
    this.translating,
    this.yes,
    this.no,
    this.deleteConfirmation,
    this.confirmation,
    this.confirm,
    this.wrongEmail1,
    this.receiveOtpVia,
    this.whatsApp,
    this.sec,
    this.youSuccessfullyRegisteredForMark,
    this.updateCredential,
    this.clientIsClosed,
    this.badGateway,
    this.registered,
    this.globe,
    this.days,
    this.hashtag,
    this.live1,
    this.markParticipant,
    this.markRouteLeader,
    this.weSeeThatYouAreUsingAuthorizedEmailPleaseFillTheFormBelowToProceedFurther,
    this.selectYourRole,
    this.oneLastStepAndYouReReadyToExploreToKomark,
    this.forThoseLeadingTeamAndHostingQrCodeToLetOthersJoinTheirTeamOurBottlingPartnerSalesTeams,
    this.useTheDropdownToInteract,
    this.clickARegionOrUseTheDropdownToInteract,
    this.justNow,
    this.minAgo,
    this.hour,
    this.ago,
    this.day,
    this.week,
    this.month,
    this.year,
    this.s,
    this.topComments,
    this.registration,
    this.looksLikeYouUsingAuthorizedEmailButHavenRegisteredForMarkYet,
    this.registerNo,
    this.inTwoQuickStepsToLog,
    this.firstName,
    this.egJane,
    this.enterFirstName,
    this.lastName,
    this.egCopper,
    this.enterLastName,
    this.emailAddress1,
    this.emailVerified,
    this.egYourMail,
    this.verifyYourEmail,
    this.mobileNumber1,
    this.egNumber,
    this.invalidPhoneNumber,
    this.selectCountry,
    this.verifyEmail,
    this.chooseYourRole,
    this.getStartedWithMark,
    this.noInternetConnection,
    this.backOnline,
    this.microphonePermissionDenied,
    this.pleaseAllowMicrophoneAccessToUseVoiceSearch,
    this.microphonePermissionPermanentlyDenied,
    this.goToSettingsAndEnableMicrophoneAccess,
    this.resendOtp,
    this.resendOtpIn,
    this.noCommentFound,
    this.noCountry,
    this.egIndia,

    this.worldMostPopularSoda,
    this.soldInOverCountriesWorldwide,
    this.cokeRed,
    this.backToTheLateCentury,
    this.dietCoke,
    this.launchedCalorieSoftDrink,
    this.clickHereToVerify,
    this.goBack,
    this.countryLevel,
    this.noExecutionsDoneYetDay,
    this.pleaseCheckForAnyTyposOrTryDifferentKeywords,

this.yetForDay
  });

  Translations copyWith({
    String? home,
    String? myMark,
    String? dashboard,
    String? photos,
    String? explore,
    String? success,
    String? errorWord,
    String? internet,
    String? checkYourInternetConnection,
    String? serverError,
    String? errorStatusCode,
    String? noMoreDataAvailable,
    String? youHaveReachedTheLastPage,
    String? requestTimeOutPleaseTryAgainWithBetterConnection,
    String? unauthorisedLoginSessionExpired,
    String? tooManyAttempts,
    String? loading,
    String? pleaseWait,
    String? uploadingYouPost,
    String? verifyingYou,
    String? pinnedChat,
    String? allChats,
    String? listening,
    String? yourMicrophoneIsNowActive,
    String? microphoneDisabled,
    String? unableToStartSpeechRecognitionPleaseCheckYourDevice,
    String? speechStopped,
    String? theMicrophoneIsNowTurnedOff,
    String? welcomeTo,
    String? oneNetwork,
    String? trueText,
    String? global,
    String? impact,
    String? welcomeBack,
    String? awesome,
    String? youAreAllSetFor,
    String? trueGlobalImpact,
    String? signInToYourAccount,
    String? enterYourEmail,
    String? wrongEmail,
    String? validEmail,
    String? enterYourMobileNumber,
    String? wrongMobileNumber,
    String? validMobileNumber,
    String? iAgreeToThe,
    String? termsAndConditions,
    String? iHaveReadAndUnderstoodThe,
    String? privacyPolicy,
    String? signIn,
    String? emailAddress,
    String? mobileNumber,
    String? enterVerificationCode,
    String? verifyOtp,
    String? change,
    String? agreeAndProceed,
    String? step,
    String? languageSelection,
    String? avatarSelection,
    String? selectLanguage,
    String? selectAvatar,
    String? skipForNow,
    String? next,
    String? randomize,
    String? upload,
    String? saveAndContinue,
    String? gallery,
    String? camera,
    String? cancel,
    String? edit,
    String? tnc,
    String? support,
    String? logout,
    String? areYouSureYouWantTo,
    String? logOut1,
    String? confirmLogout,
    String? profile,
    String? termsAndCondition,
    String? language,
    String? selectedLanguage,
    String? otherLanguages,
    String? tapToChangeAvatar,
    String? enterName,
    String? saveChanges,
    String? takeAPhoto,
    String? submit,
    String? post,
    String? all,
    String? unread,
    String? read,
    String? searchByOuCountryAndHashtag,
    String? oUs,
    String? popularHastags,
    String? live,
    String? takeActionNow,
    String? execution,
    String? joinNow,
    String? getLatestUpdates,
    String? connectNow,
    String? marketActivationRecruitmentWeek,
    String? comments,
    String? showMore,
    String? showLess,
    String? showOriginal,
    String? translate,
    String? newPost,
    String? writeWhatOnYourMind,
    String? share,
    String? addMedia,
    String? noMediaSelected,
    String? pleaseSelectMediaBeforeSharing,
    String? activeUsers,
    String? activeTeams,
    String? moreOptions,
    String? delete,
    String? report,
    String? likes,
    String? whatNew,
    String? addComment,
    String? likedAlready,
    String? like,
    String? select,
    String? noMediaFound,
    String? markIsLive,
    String? executions,
    String? notification,
    String? appName,
    String? noDataFound,
    String? mobileNumberAllCaps,
    String? privacyPolicySemiColun,
    String? pleaseAcceptEndUserLicenseAgreement,
    String? pleaseAcceptPrivacyPolicy,
    String? email,
    String? codeSentTo,
    String? continueText,
    String? oneNetworkOneWeekTrueGlobalImpact,
    String? markTeam,
    String? typeAMessage,
    String? mobileNumberCaps,
    String? enterEmail,
    String? ou,
    String? privacyPolicyCaps,
    String? disclaimer,
    String? selectedOu,
    String? otherOu,
    String? noBackCameraFound,
    String? humanInFrameAndCameraIsTiltedToTheLeft,
    String? humanInFrameAndCameraIsTiltedToTheRight,
    String? humanInFrame,
    String? cameraIsTiltedToTheLeft,
    String? cameraIsTiltedToTheRight,
    String? lowLight,
    String? pleaseKeepTheCameraSteadyWeAreAnalyzingForAnyHumanDetection,
    String? noImageSelected,
    String? details,
    String? addAnotherImage,
    String? selectExecutionImage,
    String? selectChannel,
    String? enterOutletName,
    String? tapToView,
    String? task,
    String? adventure,
    String? beginsNow,
    String? spottedGreatExecution,
    String? uploadAPic,
    String? onTheGo,
    String? askYourRouteLeader,
    String? myMarkInDoubleQuotes,
    String? section,
    String? joinTeam,
    String? toParticipate,
    String? cameraPermissionDenied,
    String? grantPermissionMessage,
    String? openSettings,
    String? perfect,
    String? meetYourTeamMates,
    String? successfullyJoined,
    String? mark,
    String? team,
    String? teamS,
    String? clickToEnlarge,
    String? addNew,
    String? outlets,
    String? covered,
    String? tasks,
    String? completed,
    String? executionsCaps,
    String? achieved,
    String? teamMembers,
    String? exitTeam,
    String? summary,
    String? noOrderFound,
    String? inProgress,
    String? completedCaps,
    String? pleaseEnterOutlet,
    String? onlyNumberLetter,
    String? pleaseSelectChannel,
    String? moveToTask,
    String? pleaseAddOutletName,
    String? onlyLettersNumbersAndSpacesAreAllowed,
    String? pleaseAnswerAtLeastOneQuestion,
    String? pleaseUploadAtLeastOneImage,
    String? formSubmittedSuccessfully,
    String? errorWhileInsertingJsonData,
    String? tasksWithColon,
    String? editWithSpace,
    String? oneByFour,
    String? twoByFour,
    String? threeByFour,
    String? fourByFour,
    String? showQrcodeToTeamMembers,
    String? barcodeToTeamMembers,
    String? skip,
    String? yourTeamMembers,
    String? yourActivitySummary,
    String? orderDescription,
    String? addNewOutlet,
    String? finish,
    String? yourPostIsBeenSharing,
    String? update,
    String? limitReached,
    String? youCanOnlyPickUpTo20MediaFiles,
    String? failedToPickMediaPleaseTryAgain,
    String? fileTooLarge,
    String? videosMustBeLessThan20Mb,
    String? videoTooLong,
    String? videosMustBeLessThan10MinutesLong,
    String? image,
    String? video,
    String? chooseMediaType,
    String? pleaseAddACaptionOrMediaToPost,
    String? offlineMode,
    String? postSavedLocallyAndWillBeUploadedWhenOnline,
    String? offlinePostUploadedSuccessfully,
    String? unableToFindCommentAtThisIndex,
    String? anUnexpectedErrorOccurred,
    String? failedToCompressVideo,
    String? failedToCompressMedia,
    String? noData,
    String? noChannelDataFoundInLocalStorage,
    String? youDonHaveAnAccess,
    String? whatOnYourMind,
    String? shareItWithEveryone,
    String? editPost,
    String? executionCaps,
    String? bePartOfTheJourney,
    String? search,
    String? pleaseSelectLanguage,
    String? selectYourFavoriteAvatar,
    String? chooseFromLibrary,
    String? pleaseSelectAvatar,
    String? endUserLicenseAgreement,
    String? endUserLicenseAgreementSemiColun,
    String? heyYouAreJustTwoClickAwayFromJoinUs,
    String? loginCompletedSuccessfully,
    String? whichLanguageWouldYouLikeToUse,
    String? youCanUpdateThisLaterInProfileSettings,
    bool? wordAlign,
    String? dashboardTutorialHeading,
    String? markUpdates,
    String? stayInformed,
    String? engage,
    String? newsAndUpdates,
    String? exploreResources,
    String? photoFilter,
    String? filterImages,
    String? tapToViewNews,
    String? accessTraining,
    String? viewWorldwideExecution,
    String? scrollThrough,
    String? uploadTaskImage,
    String? referenceImage,
    String? retakePhoto,
    String? beforeImage,
    String? afterImage,
    String? pleaseUploadImageWithAnswer,
    String? thereAreNoTasksAddedInThisChannelYet,
    String? areYouSureYouWantToExitTeam,
    String? others,
    String? link,
    String? of,
    String? translating,
    String? yes,
    String? no,
    String? deleteConfirmation,
    String? confirmation,
    String? confirm,
    String? wrongEmail1,
    String? receiveOtpVia,
    String? whatsApp,
    String? sec,
    String? youSuccessfullyRegisteredForMark,
    String? updateCredential,
    String? clientIsClosed,
    String? badGateway,
    String? registered,
    String? globe,
    String? days,
    String? hashtag,
    String? live1,
    String? markParticipant,
    String? markRouteLeader,
    String? weSeeThatYouAreUsingAuthorizedEmailPleaseFillTheFormBelowToProceedFurther,
    String? selectYourRole,
    String? oneLastStepAndYouReReadyToExploreToKomark,
    String? forThoseLeadingTeamAndHostingQrCodeToLetOthersJoinTheirTeamOurBottlingPartnerSalesTeams,
    String? useTheDropdownToInteract,
    String? clickARegionOrUseTheDropdownToInteract,
    String? justNow,
    String? minAgo,
    String? hour,
    String? ago,
    String? day,
    String? week,
    String? month,
    String? year,
    String? s,
    String? topComments,
    String? registration,
    String? looksLikeYouUsingAuthorizedEmailButHavenRegisteredForMarkYet,
    String? registerNo,
    String? inTwoQuickStepsToLog,
    String? firstName,
    String? egJane,
    String? enterFirstName,
    String? lastName,
    String? egCopper,
    String? enterLastName,
    String? emailAddress1,
    String? emailVerified,
    String? egYourMail,
    String? verifyYourEmail,
    String? mobileNumber1,
    String? egNumber,
    String? invalidPhoneNumber,
    String? selectCountry,
    String? verifyEmail,
    String? chooseYourRole,
    String? getStartedWithMark,
    String? noInternetConnection,
    String? backOnline,
    String? microphonePermissionDenied,
    String? pleaseAllowMicrophoneAccessToUseVoiceSearch,
    String? microphonePermissionPermanentlyDenied,
    String? goToSettingsAndEnableMicrophoneAccess,
    String? resendOtp,
    String? resendOtpIn,
    String? noCommentFound,
    String? noCountry,
    String? egIndia,

    String? worldMostPopularSoda,
    String? soldInOverCountriesWorldwide,
    String? cokeRed,
    String? backToTheLateCentury,
    String? dietCoke,
    String? launchedCalorieSoftDrink,
    String? clickHereToVerify,
    String? goBack,
    String? countryLevel,
    String? noExecutionsDoneYetDay,
    String? pleaseCheckForAnyTyposOrTryDifferentKeywords,

String? yetForDay
  }) =>
      Translations(
          home: home ?? this.home,
          myMark: myMark ?? this.myMark,
          dashboard: dashboard ?? this.dashboard,
          photos: photos ?? this.photos,
          explore: explore ?? this.explore,
          success: success ?? this.success,
          errorWord: errorWord ?? this.errorWord,
          internet: internet ?? this.internet,
          checkYourInternetConnection: checkYourInternetConnection ??
              this.checkYourInternetConnection,
          serverError: serverError ?? this.serverError,
          errorStatusCode: errorStatusCode ?? this.errorStatusCode,
          noMoreDataAvailable: noMoreDataAvailable ?? this.noMoreDataAvailable,
          youHaveReachedTheLastPage: youHaveReachedTheLastPage ??
              this.youHaveReachedTheLastPage,
          requestTimeOutPleaseTryAgainWithBetterConnection: requestTimeOutPleaseTryAgainWithBetterConnection ??
              this.requestTimeOutPleaseTryAgainWithBetterConnection,
          unauthorisedLoginSessionExpired: unauthorisedLoginSessionExpired ??
              this.unauthorisedLoginSessionExpired,
          tooManyAttempts: tooManyAttempts ?? this.tooManyAttempts,
          loading: loading ?? this.loading,
          pleaseWait: pleaseWait ?? this.pleaseWait,
          uploadingYouPost: uploadingYouPost ?? this.uploadingYouPost,
          verifyingYou: verifyingYou ?? this.verifyingYou,
          pinnedChat: pinnedChat ?? this.pinnedChat,
          allChats: allChats ?? this.allChats,
          listening: listening ?? this.listening,
          yourMicrophoneIsNowActive: yourMicrophoneIsNowActive ??
              this.yourMicrophoneIsNowActive,
          microphoneDisabled: microphoneDisabled ?? this.microphoneDisabled,
          unableToStartSpeechRecognitionPleaseCheckYourDevice: unableToStartSpeechRecognitionPleaseCheckYourDevice ??
              this.unableToStartSpeechRecognitionPleaseCheckYourDevice,
          speechStopped: speechStopped ?? this.speechStopped,
          theMicrophoneIsNowTurnedOff: theMicrophoneIsNowTurnedOff ??
              this.theMicrophoneIsNowTurnedOff,
          welcomeTo: welcomeTo ?? this.welcomeTo,
          oneNetwork: oneNetwork ?? this.oneNetwork,
          trueText: trueText ?? this.trueText,
          global: global ?? this.global,
          impact: impact ?? this.impact,
          welcomeBack: welcomeBack ?? this.welcomeBack,
          awesome: awesome ?? this.awesome,
          youAreAllSetFor: youAreAllSetFor ?? this.youAreAllSetFor,
          trueGlobalImpact: trueGlobalImpact ?? this.trueGlobalImpact,
          signInToYourAccount: signInToYourAccount ?? this.signInToYourAccount,
          enterYourEmail: enterYourEmail ?? this.enterYourEmail,
          wrongEmail: wrongEmail ?? this.wrongEmail,
          validEmail: validEmail ?? this.validEmail,
          enterYourMobileNumber: enterYourMobileNumber ??
              this.enterYourMobileNumber,
          wrongMobileNumber: wrongMobileNumber ?? this.wrongMobileNumber,
          validMobileNumber: validMobileNumber ?? this.validMobileNumber,
          iAgreeToThe: iAgreeToThe ?? this.iAgreeToThe,
          termsAndConditions: termsAndConditions ?? this.termsAndConditions,
          iHaveReadAndUnderstoodThe: iHaveReadAndUnderstoodThe ??
              this.iHaveReadAndUnderstoodThe,
          privacyPolicy: privacyPolicy ?? this.privacyPolicy,
          signIn: signIn ?? this.signIn,
          emailAddress: emailAddress ?? this.emailAddress,
          mobileNumber: mobileNumber ?? this.mobileNumber,
          enterVerificationCode: enterVerificationCode ??
              this.enterVerificationCode,
          verifyOtp: verifyOtp ?? this.verifyOtp,
          change: change ?? this.change,
          agreeAndProceed: agreeAndProceed ?? this.agreeAndProceed,
          step: step ?? this.step,
          languageSelection: languageSelection ?? this.languageSelection,
          avatarSelection: avatarSelection ?? this.avatarSelection,
          selectLanguage: selectLanguage ?? this.selectLanguage,
          selectAvatar: selectAvatar ?? this.selectAvatar,
          skipForNow: skipForNow ?? this.skipForNow,
          next: next ?? this.next,
          randomize: randomize ?? this.randomize,
          upload: upload ?? this.upload,
          saveAndContinue: saveAndContinue ?? this.saveAndContinue,
          gallery: gallery ?? this.gallery,
          camera: camera ?? this.camera,
          cancel: cancel ?? this.cancel,
          edit: edit ?? this.edit,
          tnc: tnc ?? this.tnc,
          support: support ?? this.support,
          logout: logout ?? this.logout,
          areYouSureYouWantTo: areYouSureYouWantTo ?? this.areYouSureYouWantTo,
          logOut1: logOut1 ?? this.logOut1,
          confirmLogout: confirmLogout ?? this.confirmLogout,
          profile: profile ?? this.profile,
          termsAndCondition: termsAndCondition ?? this.termsAndCondition,
          language: language ?? this.language,
          selectedLanguage: selectedLanguage ?? this.selectedLanguage,
          otherLanguages: otherLanguages ?? this.otherLanguages,
          tapToChangeAvatar: tapToChangeAvatar ?? this.tapToChangeAvatar,
          enterName: enterName ?? this.enterName,
          saveChanges: saveChanges ?? this.saveChanges,
          takeAPhoto: takeAPhoto ?? this.takeAPhoto,
          submit: submit ?? this.submit,
          post: post ?? this.post,
          all: all ?? this.all,
          unread: unread ?? this.unread,
          read: read ?? this.read,
          searchByOuCountryAndHashtag: searchByOuCountryAndHashtag ??
              this.searchByOuCountryAndHashtag,
          oUs: oUs ?? this.oUs,
          popularHastags: popularHastags ?? this.popularHastags,
          live: live ?? this.live,
          takeActionNow: takeActionNow ?? this.takeActionNow,
          execution: execution ?? this.execution,
          joinNow: joinNow ?? this.joinNow,
          getLatestUpdates: getLatestUpdates ?? this.getLatestUpdates,
          connectNow: connectNow ?? this.connectNow,
          marketActivationRecruitmentWeek: marketActivationRecruitmentWeek ??
              this.marketActivationRecruitmentWeek,
          comments: comments ?? this.comments,
          showMore: showMore ?? this.showMore,
          showLess: showLess ?? this.showLess,
          showOriginal: showOriginal ?? this.showOriginal,
          translate: translate ?? this.translate,
          newPost: newPost ?? this.newPost,
          writeWhatOnYourMind: writeWhatOnYourMind ?? this.writeWhatOnYourMind,
          share: share ?? this.share,
          addMedia: addMedia ?? this.addMedia,
          noMediaSelected: noMediaSelected ?? this.noMediaSelected,
          pleaseSelectMediaBeforeSharing: pleaseSelectMediaBeforeSharing ??
              this.pleaseSelectMediaBeforeSharing,
          activeUsers: activeUsers ?? this.activeUsers,
          activeTeams: activeTeams ?? this.activeTeams,
          moreOptions: moreOptions ?? this.moreOptions,
          delete: delete ?? this.delete,
          report: report ?? this.report,
          likes: likes ?? this.likes,
          whatNew: whatNew ?? this.whatNew,
          addComment: addComment ?? this.addComment,
          likedAlready: likedAlready ?? this.likedAlready,
          like: like ?? this.like,
          select: select ?? this.select,
          noMediaFound: noMediaFound ?? this.noMediaFound,
          markIsLive: markIsLive ?? this.markIsLive,
          executions: executions ?? this.executions,
          notification: notification ?? this.notification,
          appName: appName ?? this.appName,
          noDataFound: noDataFound ?? this.noDataFound,
          mobileNumberAllCaps: mobileNumberAllCaps ?? this.mobileNumberAllCaps,
          privacyPolicySemiColun: privacyPolicySemiColun ??
              this.privacyPolicySemiColun,
          pleaseAcceptEndUserLicenseAgreement: pleaseAcceptEndUserLicenseAgreement ??
              this.pleaseAcceptEndUserLicenseAgreement,
          pleaseAcceptPrivacyPolicy: pleaseAcceptPrivacyPolicy ??
              this.pleaseAcceptPrivacyPolicy,
          email: email ?? this.email,
          codeSentTo: codeSentTo ?? this.codeSentTo,
          continueText: continueText ?? this.continueText,
          oneNetworkOneWeekTrueGlobalImpact: oneNetworkOneWeekTrueGlobalImpact ??
              this.oneNetworkOneWeekTrueGlobalImpact,
          markTeam: markTeam ?? this.markTeam,
          typeAMessage: typeAMessage ?? this.typeAMessage,
          mobileNumberCaps: mobileNumberCaps ?? this.mobileNumberCaps,
          enterEmail: enterEmail ?? this.enterEmail,
          ou: ou ?? this.ou,
          privacyPolicyCaps: privacyPolicyCaps ?? this.privacyPolicyCaps,
          disclaimer: disclaimer ?? this.disclaimer,
          selectedOu: selectedOu ?? this.selectedOu,
          otherOu: otherOu ?? this.otherOu,
          noBackCameraFound: noBackCameraFound ?? this.noBackCameraFound,
          humanInFrameAndCameraIsTiltedToTheLeft: humanInFrameAndCameraIsTiltedToTheLeft ??
              this.humanInFrameAndCameraIsTiltedToTheLeft,
          humanInFrameAndCameraIsTiltedToTheRight: humanInFrameAndCameraIsTiltedToTheRight ??
              this.humanInFrameAndCameraIsTiltedToTheRight,
          humanInFrame: humanInFrame ?? this.humanInFrame,
          cameraIsTiltedToTheLeft: cameraIsTiltedToTheLeft ??
              this.cameraIsTiltedToTheLeft,
          cameraIsTiltedToTheRight: cameraIsTiltedToTheRight ??
              this.cameraIsTiltedToTheRight,
          lowLight: lowLight ?? this.lowLight,
          pleaseKeepTheCameraSteadyWeAreAnalyzingForAnyHumanDetection: pleaseKeepTheCameraSteadyWeAreAnalyzingForAnyHumanDetection ??
              this.pleaseKeepTheCameraSteadyWeAreAnalyzingForAnyHumanDetection,
          noImageSelected: noImageSelected ?? this.noImageSelected,
          details: details ?? this.details,
          addAnotherImage: addAnotherImage ?? this.addAnotherImage,
          selectExecutionImage: selectExecutionImage ??
              this.selectExecutionImage,
          selectChannel: selectChannel ?? this.selectChannel,
          enterOutletName: enterOutletName ?? this.enterOutletName,
          tapToView: tapToView ?? this.tapToView,
          task: task ?? this.task,
          adventure: adventure ?? this.adventure,
          beginsNow: beginsNow ?? this.beginsNow,
          spottedGreatExecution: spottedGreatExecution ??
              this.spottedGreatExecution,
          uploadAPic: uploadAPic ?? this.uploadAPic,
          onTheGo: onTheGo ?? this.onTheGo,
          askYourRouteLeader: askYourRouteLeader ?? this.askYourRouteLeader,
          myMarkInDoubleQuotes: myMarkInDoubleQuotes ??
              this.myMarkInDoubleQuotes,
          section: section ?? this.section,
          joinTeam: joinTeam ?? this.joinTeam,
          toParticipate: toParticipate ?? this.toParticipate,
          cameraPermissionDenied: cameraPermissionDenied ??
              this.cameraPermissionDenied,
          grantPermissionMessage: grantPermissionMessage ??
              this.grantPermissionMessage,
          openSettings: openSettings ?? this.openSettings,
          perfect: perfect ?? this.perfect,
          meetYourTeamMates: meetYourTeamMates ?? this.meetYourTeamMates,
          successfullyJoined: successfullyJoined ?? this.successfullyJoined,
          mark: mark ?? this.mark,
          team: team ?? this.team,
          teamS: teamS ?? this.teamS,
          clickToEnlarge: clickToEnlarge ?? this.clickToEnlarge,
          addNew: addNew ?? this.addNew,
          outlets: outlets ?? this.outlets,
          covered: covered ?? this.covered,
          tasks: tasks ?? this.tasks,
          completed: completed ?? this.completed,
          executionsCaps: executionsCaps ?? this.executionsCaps,
          achieved: achieved ?? this.achieved,
          teamMembers: teamMembers ?? this.teamMembers,
          exitTeam: exitTeam ?? this.exitTeam,
          summary: summary ?? this.summary,
          noOrderFound: noOrderFound ?? this.noOrderFound,
          inProgress: inProgress ?? this.inProgress,
          completedCaps: completedCaps ?? this.completedCaps,
          pleaseEnterOutlet: pleaseEnterOutlet ?? this.pleaseEnterOutlet,
          onlyNumberLetter: onlyNumberLetter ?? this.onlyNumberLetter,
          pleaseSelectChannel: pleaseSelectChannel ?? this.pleaseSelectChannel,
          moveToTask: moveToTask ?? this.moveToTask,
          pleaseAddOutletName: pleaseAddOutletName ?? this.pleaseAddOutletName,
          onlyLettersNumbersAndSpacesAreAllowed: onlyLettersNumbersAndSpacesAreAllowed ??
              this.onlyLettersNumbersAndSpacesAreAllowed,
          pleaseAnswerAtLeastOneQuestion: pleaseAnswerAtLeastOneQuestion ??
              this.pleaseAnswerAtLeastOneQuestion,
          pleaseUploadAtLeastOneImage: pleaseUploadAtLeastOneImage ??
              this.pleaseUploadAtLeastOneImage,
          formSubmittedSuccessfully: formSubmittedSuccessfully ??
              this.formSubmittedSuccessfully,
          errorWhileInsertingJsonData: errorWhileInsertingJsonData ??
              this.errorWhileInsertingJsonData,
          tasksWithColon: tasksWithColon ?? this.tasksWithColon,
          editWithSpace: editWithSpace ?? this.editWithSpace,
          oneByFour: oneByFour ?? this.oneByFour,
          twoByFour: twoByFour ?? this.twoByFour,
          threeByFour: threeByFour ?? this.threeByFour,
          fourByFour: fourByFour ?? this.fourByFour,
          showQrcodeToTeamMembers: showQrcodeToTeamMembers ??
              this.showQrcodeToTeamMembers,
          barcodeToTeamMembers: barcodeToTeamMembers ??
              this.barcodeToTeamMembers,
          skip: skip ?? this.skip,
          yourTeamMembers: yourTeamMembers ?? this.yourTeamMembers,
          yourActivitySummary: yourActivitySummary ?? this.yourActivitySummary,
          orderDescription: orderDescription ?? this.orderDescription,
          addNewOutlet: addNewOutlet ?? this.addNewOutlet,
          finish: finish ?? this.finish,
          yourPostIsBeenSharing: yourPostIsBeenSharing ??
              this.yourPostIsBeenSharing,
          update: update ?? this.update,
          limitReached: limitReached ?? this.limitReached,
          youCanOnlyPickUpTo20MediaFiles: youCanOnlyPickUpTo20MediaFiles ??
              this.youCanOnlyPickUpTo20MediaFiles,
          failedToPickMediaPleaseTryAgain: failedToPickMediaPleaseTryAgain ??
              this.failedToPickMediaPleaseTryAgain,
          fileTooLarge: fileTooLarge ?? this.fileTooLarge,
          videosMustBeLessThan20Mb: videosMustBeLessThan20Mb ??
              this.videosMustBeLessThan20Mb,
          videoTooLong: videoTooLong ?? this.videoTooLong,
          videosMustBeLessThan10MinutesLong: videosMustBeLessThan10MinutesLong ??
              this.videosMustBeLessThan10MinutesLong,
          image: image ?? this.image,
          video: video ?? this.video,
          chooseMediaType: chooseMediaType ?? this.chooseMediaType,
          pleaseAddACaptionOrMediaToPost: pleaseAddACaptionOrMediaToPost ??
              this.pleaseAddACaptionOrMediaToPost,
          offlineMode: offlineMode ?? this.offlineMode,
          postSavedLocallyAndWillBeUploadedWhenOnline: postSavedLocallyAndWillBeUploadedWhenOnline ??
              this.postSavedLocallyAndWillBeUploadedWhenOnline,
          offlinePostUploadedSuccessfully: offlinePostUploadedSuccessfully ??
              this.offlinePostUploadedSuccessfully,
          unableToFindCommentAtThisIndex: unableToFindCommentAtThisIndex ??
              this.unableToFindCommentAtThisIndex,
          anUnexpectedErrorOccurred: anUnexpectedErrorOccurred ??
              this.anUnexpectedErrorOccurred,
          failedToCompressVideo: failedToCompressVideo ??
              this.failedToCompressVideo,
          failedToCompressMedia: failedToCompressMedia ??
              this.failedToCompressMedia,
          noData: noData ?? this.noData,
          noChannelDataFoundInLocalStorage: noChannelDataFoundInLocalStorage ??
              this.noChannelDataFoundInLocalStorage,
          youDonHaveAnAccess: youDonHaveAnAccess ?? this.youDonHaveAnAccess,
          whatOnYourMind: whatOnYourMind ?? this.whatOnYourMind,
          shareItWithEveryone: shareItWithEveryone ?? this.shareItWithEveryone,
          editPost: editPost ?? this.editPost,
          executionCaps: executionCaps ?? this.executionCaps,
          bePartOfTheJourney: bePartOfTheJourney ?? this.bePartOfTheJourney,
          search: search ?? this.search,
          pleaseSelectLanguage: pleaseSelectLanguage ??
              this.pleaseSelectLanguage,
          selectYourFavoriteAvatar: selectYourFavoriteAvatar ??
              this.selectYourFavoriteAvatar,
          chooseFromLibrary: chooseFromLibrary ?? this.chooseFromLibrary,
          pleaseSelectAvatar: pleaseSelectAvatar ?? this.pleaseSelectAvatar,
          endUserLicenseAgreement: endUserLicenseAgreement ??
              this.endUserLicenseAgreement,
          endUserLicenseAgreementSemiColun: endUserLicenseAgreementSemiColun ??
              this.endUserLicenseAgreementSemiColun,
          heyYouAreJustTwoClickAwayFromJoinUs: heyYouAreJustTwoClickAwayFromJoinUs ??
              this.heyYouAreJustTwoClickAwayFromJoinUs,
          loginCompletedSuccessfully: loginCompletedSuccessfully ??
              this.loginCompletedSuccessfully,
          whichLanguageWouldYouLikeToUse: whichLanguageWouldYouLikeToUse ??
              this.whichLanguageWouldYouLikeToUse,
          youCanUpdateThisLaterInProfileSettings: youCanUpdateThisLaterInProfileSettings ??
              this.youCanUpdateThisLaterInProfileSettings,
          wordAlign: wordAlign ?? this.wordAlign,
          dashboardTutorialHeading: dashboardTutorialHeading ??
              this.dashboardTutorialHeading,
          markUpdates: markUpdates ?? this.markUpdates,
          stayInformed: stayInformed ?? this.stayInformed,
          engage: engage ?? this.engage,
          newsAndUpdates: newsAndUpdates ?? this.newsAndUpdates,
          exploreResources: exploreResources ?? this.exploreResources,
          photoFilter: photoFilter ?? this.photoFilter,
          filterImages: filterImages ?? this.filterImages,
          tapToViewNews: tapToViewNews ?? this.tapToViewNews,
          accessTraining: accessTraining ?? this.accessTraining,
          viewWorldwideExecution: viewWorldwideExecution ??
              this.viewWorldwideExecution,
          scrollThrough: scrollThrough ?? this.scrollThrough,
          uploadTaskImage: uploadTaskImage ?? this.uploadTaskImage,
          referenceImage: referenceImage ?? this.referenceImage,
          retakePhoto: retakePhoto ?? this.retakePhoto,
          beforeImage: beforeImage ?? this.beforeImage,
          afterImage: afterImage ?? this.afterImage,
          pleaseUploadImageWithAnswer: pleaseUploadImageWithAnswer ??
              this.pleaseUploadImageWithAnswer,
          thereAreNoTasksAddedInThisChannelYet: thereAreNoTasksAddedInThisChannelYet ??
              this.thereAreNoTasksAddedInThisChannelYet,
          areYouSureYouWantToExitTeam: areYouSureYouWantToExitTeam ??
              this.areYouSureYouWantToExitTeam,
          others: others ?? this.others,
          link: link ?? this.link,
          of: of ?? this.of,
          translating: translating ?? this.translating,
          yes: yes ?? this.yes,
          no: no ?? this.no,
          deleteConfirmation: deleteConfirmation ?? this.deleteConfirmation,
          confirmation: confirmation ?? this.confirmation,
          confirm: confirm ?? this.confirm,
          wrongEmail1: wrongEmail1 ?? this.wrongEmail1,
          receiveOtpVia: receiveOtpVia ?? this.receiveOtpVia,
          whatsApp: whatsApp ?? this.whatsApp,
          sec: sec ?? this.sec,
          youSuccessfullyRegisteredForMark: youSuccessfullyRegisteredForMark ??
              this.youSuccessfullyRegisteredForMark,
          updateCredential: updateCredential ?? this.updateCredential,
          clientIsClosed: clientIsClosed ?? this.clientIsClosed,
          badGateway: badGateway ?? this.badGateway,
          registered: registered ?? this.registered,
          globe: globe ?? this.globe,
          days: days ?? this.days,
          hashtag: hashtag ?? this.hashtag,
          live1: live1 ?? this.live1,
          markParticipant: markParticipant ?? this.markParticipant,
          markRouteLeader: markRouteLeader ?? this.markRouteLeader,
          weSeeThatYouAreUsingAuthorizedEmailPleaseFillTheFormBelowToProceedFurther: weSeeThatYouAreUsingAuthorizedEmailPleaseFillTheFormBelowToProceedFurther ??
              this
                  .weSeeThatYouAreUsingAuthorizedEmailPleaseFillTheFormBelowToProceedFurther,
          selectYourRole: selectYourRole ?? this.selectYourRole,
          oneLastStepAndYouReReadyToExploreToKomark: oneLastStepAndYouReReadyToExploreToKomark ??
              this.oneLastStepAndYouReReadyToExploreToKomark,
          forThoseLeadingTeamAndHostingQrCodeToLetOthersJoinTheirTeamOurBottlingPartnerSalesTeams: forThoseLeadingTeamAndHostingQrCodeToLetOthersJoinTheirTeamOurBottlingPartnerSalesTeams ??
              this
                  .forThoseLeadingTeamAndHostingQrCodeToLetOthersJoinTheirTeamOurBottlingPartnerSalesTeams,
          useTheDropdownToInteract: useTheDropdownToInteract ??
              this.useTheDropdownToInteract,
          clickARegionOrUseTheDropdownToInteract: clickARegionOrUseTheDropdownToInteract ??
              this.clickARegionOrUseTheDropdownToInteract,
          justNow: justNow ?? this.justNow,
          minAgo: minAgo ?? this.minAgo,
          hour: hour ?? this.hour,
          ago: ago ?? this.ago,
          day: day ?? this.day,
          week: week ?? this.week,
          month: month ?? this.month,
          year: year ?? this.year,
          s: s ?? this.s,
          topComments: topComments ?? this.topComments,
          registration: registration ?? this.registration,
          looksLikeYouUsingAuthorizedEmailButHavenRegisteredForMarkYet: looksLikeYouUsingAuthorizedEmailButHavenRegisteredForMarkYet ??
              this.looksLikeYouUsingAuthorizedEmailButHavenRegisteredForMarkYet,
          registerNo: registerNo ?? this.registerNo,
          inTwoQuickStepsToLog: inTwoQuickStepsToLog ??
              this.inTwoQuickStepsToLog,
          firstName: firstName ?? this.firstName,
          egJane: egJane ?? this.egJane,
          enterFirstName: enterFirstName ?? this.enterFirstName,
          lastName: lastName ?? this.lastName,
          egCopper: egCopper ?? this.egCopper,
          enterLastName: enterLastName ?? this.enterLastName,
          emailAddress1: emailAddress1 ?? this.emailAddress1,
          emailVerified: emailVerified ?? this.emailVerified,
          egYourMail: egYourMail ?? this.egYourMail,
          verifyYourEmail: verifyYourEmail ?? this.verifyYourEmail,
          mobileNumber1: mobileNumber1 ?? this.mobileNumber1,
          egNumber: egNumber ?? this.egNumber,
          invalidPhoneNumber: invalidPhoneNumber ?? this.invalidPhoneNumber,
          selectCountry: selectCountry ?? this.selectCountry,
          verifyEmail: verifyEmail ?? this.verifyEmail,
          chooseYourRole: chooseYourRole ?? this.chooseYourRole,
          getStartedWithMark: getStartedWithMark ?? this.getStartedWithMark,
          noInternetConnection: noInternetConnection ??
              this.noInternetConnection,
          backOnline: backOnline ?? this.backOnline,
          microphonePermissionDenied: microphonePermissionDenied ??
              this.microphonePermissionDenied,
          pleaseAllowMicrophoneAccessToUseVoiceSearch: pleaseAllowMicrophoneAccessToUseVoiceSearch ??
              this.pleaseAllowMicrophoneAccessToUseVoiceSearch,
          microphonePermissionPermanentlyDenied: microphonePermissionPermanentlyDenied ??
              this.microphonePermissionPermanentlyDenied,
          goToSettingsAndEnableMicrophoneAccess: goToSettingsAndEnableMicrophoneAccess ??
              this.goToSettingsAndEnableMicrophoneAccess,
          resendOtp: resendOtp ?? this.resendOtp,
          resendOtpIn: resendOtpIn ?? this.resendOtpIn,
          noCommentFound: noCommentFound ?? this.noCommentFound,
          noCountry: noCountry ?? this.noCountry,
          egIndia: egIndia ?? this.egIndia,

          worldMostPopularSoda: worldMostPopularSoda ??
              this.worldMostPopularSoda,
          soldInOverCountriesWorldwide: soldInOverCountriesWorldwide ??
              this.soldInOverCountriesWorldwide,
          cokeRed: cokeRed ?? this.cokeRed,
          backToTheLateCentury: backToTheLateCentury ??
              this.backToTheLateCentury,
          dietCoke: dietCoke ?? this.dietCoke,
          launchedCalorieSoftDrink: launchedCalorieSoftDrink ??
              this.launchedCalorieSoftDrink,
          clickHereToVerify: clickHereToVerify ?? this.clickHereToVerify,
          goBack: goBack ?? this.goBack,
          countryLevel: countryLevel ?? this.countryLevel,


          noExecutionsDoneYetDay: noExecutionsDoneYetDay ??
              this.noExecutionsDoneYetDay,
          yetForDay:yetForDay ?? this.yetForDay,
          pleaseCheckForAnyTyposOrTryDifferentKeywords:pleaseCheckForAnyTyposOrTryDifferentKeywords ?? this.pleaseCheckForAnyTyposOrTryDifferentKeywords

      );

  factory Translations.fromJson(Map<String, dynamic> json) =>
      Translations(
          home: json["home"],
          myMark: json["myMark"],
          dashboard: json["dashboard"],
          photos: json["photos"],
          explore: json["explore"],
          success: json["success"],
          errorWord: json["errorWord"],
          internet: json["internet"],
          checkYourInternetConnection: json["checkYourInternetConnection"],
          serverError: json["serverError"],
          errorStatusCode: json["errorStatusCode"],
          noMoreDataAvailable: json["noMoreDataAvailable"],
          youHaveReachedTheLastPage: json["youHaveReachedTheLastPage"],
          requestTimeOutPleaseTryAgainWithBetterConnection: json["requestTimeOutPleaseTryAgainWithBetterConnection"],
          unauthorisedLoginSessionExpired: json["unauthorisedLoginSessionExpired"],
          tooManyAttempts: json["tooManyAttempts"],
          loading: json["loading"],
          pleaseWait: json["pleaseWait"],
          uploadingYouPost: json["uploadingYouPost"],
          verifyingYou: json["verifyingYou"],
          pinnedChat: json["pinnedChat"],
          allChats: json["allChats"],
          listening: json["listening"],
          yourMicrophoneIsNowActive: json["yourMicrophoneIsNowActive"],
          microphoneDisabled: json["microphoneDisabled"],
          unableToStartSpeechRecognitionPleaseCheckYourDevice: json["unableToStartSpeechRecognitionPleaseCheckYourDevice"],
          speechStopped: json["speechStopped"],
          theMicrophoneIsNowTurnedOff: json["theMicrophoneIsNowTurnedOff"],
          welcomeTo: json["welcomeTo"],
          oneNetwork: json["oneNetwork"],
          trueText: json["trueText"],
          global: json["global"],
          impact: json["impact"],
          welcomeBack: json["welcomeBack"],
          awesome: json["awesome"],
          youAreAllSetFor: json["youAreAllSetFor"],
          trueGlobalImpact: json["trueGlobalImpact"],
          signInToYourAccount: json["signInToYourAccount"],
          enterYourEmail: json["enterYourEmail"],
          wrongEmail: json["wrongEmail"],
          validEmail: json["validEmail"],
          enterYourMobileNumber: json["enterYourMobileNumber"],
          wrongMobileNumber: json["wrongMobileNumber"],
          validMobileNumber: json["validMobileNumber"],
          iAgreeToThe: json["iAgreeToThe"],
          termsAndConditions: json["termsAndConditions"],
          iHaveReadAndUnderstoodThe: json["iHaveReadAndUnderstoodThe"],
          privacyPolicy: json["privacyPolicy"],
          signIn: json["signIn"],
          emailAddress: json["emailAddress"],
          mobileNumber: json["mobileNumber"],
          enterVerificationCode: json["enterVerificationCode"],
          verifyOtp: json["verifyOTP"],
          change: json["change"],
          agreeAndProceed: json["agreeAndProceed"],
          step: json["step"],
          languageSelection: json["languageSelection"],
          avatarSelection: json["avatarSelection"],
          selectLanguage: json["selectLanguage"],
          selectAvatar: json["selectAvatar"],
          skipForNow: json["skipForNow"],
          next: json["next"],
          randomize: json["randomize"],
          upload: json["upload"],
          saveAndContinue: json["saveAndContinue"],
          gallery: json["gallery"],
          camera: json["camera"],
          cancel: json["cancel"],
          edit: json["edit"],
          tnc: json["tnc"],
          support: json["support"],
          logout: json["logout"],
          areYouSureYouWantTo: json["areYouSureYouWantTo"],
          logOut1: json["logOut1"],
          confirmLogout: json["confirmLogout"],
          profile: json["profile"],
          termsAndCondition: json["termsAndCondition"],
          language: json["language"],
          selectedLanguage: json["selectedLanguage"],
          otherLanguages: json["otherLanguages"],
          tapToChangeAvatar: json["tapToChangeAvatar"],
          enterName: json["enterName"],
          saveChanges: json["saveChanges"],
          takeAPhoto: json["takeAPhoto"],
          submit: json["submit"],
          post: json["post"],
          all: json["all"],
          unread: json["unread"],
          read: json["read"],
          searchByOuCountryAndHashtag: json["searchByOUCountryAndHashtag"],
          oUs: json["oUs"],
          popularHastags: json["popularHastags"],
          live: json["live"],
          takeActionNow: json["takeActionNow"],
          execution: json["execution"],
          joinNow: json["joinNow"],
          getLatestUpdates: json["getLatestUpdates"],
          connectNow: json["connectNow"],
          marketActivationRecruitmentWeek: json["marketActivationRecruitmentWeek"],
          comments: json["comments"],
          showMore: json["showMore"],
          showLess: json["showLess"],
          showOriginal: json["showOriginal"],
          translate: json["translate"],
          newPost: json["newPost"],
          writeWhatOnYourMind: json["writeWhatOnYourMind"],
          share: json["share"],
          addMedia: json["addMedia"],
          noMediaSelected: json["noMediaSelected"],
          pleaseSelectMediaBeforeSharing: json["pleaseSelectMediaBeforeSharing"],
          activeUsers: json["activeUsers"],
          activeTeams: json["activeTeams"],
          moreOptions: json["moreOptions"],
          delete: json["delete"],
          report: json["report"],
          likes: json["likes"],
          whatNew: json["whatNew"],
          addComment: json["addComment"],
          likedAlready: json["likedAlready"],
          like: json["like"],
          select: json["select"],
          noMediaFound: json["noMediaFound"],
          markIsLive: json["markIsLive"],
          executions: json["executions"],
          notification: json["notification"],
          appName: json["appName"],
          noDataFound: json["noDataFound"],
          mobileNumberAllCaps: json["mobileNumberAllCaps"],
          privacyPolicySemiColun: json["privacyPolicySemiColun"],
          pleaseAcceptEndUserLicenseAgreement: json["pleaseAcceptEndUserLicenseAgreement"],
          pleaseAcceptPrivacyPolicy: json["pleaseAcceptPrivacyPolicy"],
          email: json["email"],
          codeSentTo: json["codeSentTO"],
          continueText: json["continueText"],
          oneNetworkOneWeekTrueGlobalImpact: json["oneNetworkOneWeekTrueGlobalImpact"],
          markTeam: json["markTeam"],
          typeAMessage: json["typeAMessage"],
          mobileNumberCaps: json["mobileNumberCaps"],
          enterEmail: json["enterEmail"],
          ou: json["ou"],
          privacyPolicyCaps: json["privacyPolicyCaps"],
          disclaimer: json["disclaimer"],
          selectedOu: json["selectedOu"],
          otherOu: json["otherOu"],
          noBackCameraFound: json["noBackCameraFound"],
          humanInFrameAndCameraIsTiltedToTheLeft: json["humanInFrameAndCameraIsTiltedToTheLeft"],
          humanInFrameAndCameraIsTiltedToTheRight: json["humanInFrameAndCameraIsTiltedToTheRight"],
          humanInFrame: json["humanInFrame"],
          cameraIsTiltedToTheLeft: json["cameraIsTiltedToTheLeft"],
          cameraIsTiltedToTheRight: json["cameraIsTiltedToTheRight"],
          lowLight: json["lowLight"],
          pleaseKeepTheCameraSteadyWeAreAnalyzingForAnyHumanDetection: json["pleaseKeepTheCameraSteadyWeAreAnalyzingForAnyHumanDetection"],
          noImageSelected: json["noImageSelected"],
          details: json["details"],
          addAnotherImage: json["addAnotherImage"],
          selectExecutionImage: json["selectExecutionImage"],
          selectChannel: json["selectChannel"],
          enterOutletName: json["enterOutletName"],
          tapToView: json["tapToView"],
          task: json["task"],
          adventure: json["adventure"],
          beginsNow: json["beginsNow"],
          spottedGreatExecution: json["spottedGreatExecution"],
          uploadAPic: json["uploadAPic"],
          onTheGo: json["onTheGo"],
          askYourRouteLeader: json["askYourRouteLeader"],
          myMarkInDoubleQuotes: json["myMarkInDoubleQuotes"],
          section: json["section"],
          joinTeam: json["joinTeam"],
          toParticipate: json["toParticipate"],
          cameraPermissionDenied: json["cameraPermissionDenied"],
          grantPermissionMessage: json["grantPermissionMessage"],
          openSettings: json["openSettings"],
          perfect: json["perfect"],
          meetYourTeamMates: json["meetYourTeamMates"],
          successfullyJoined: json["successfullyJoined"],
          mark: json["mark"],
          team: json["team"],
          teamS: json["teamS"],
          clickToEnlarge: json["clickToEnlarge"],
          addNew: json["addNew"],
          outlets: json["outlets"],
          covered: json["covered"],
          tasks: json["tasks"],
          completed: json["completed"],
          executionsCaps: json["executionsCaps"],
          achieved: json["achieved"],
          teamMembers: json["teamMembers"],
          exitTeam: json["exitTeam"],
          summary: json["summary"],
          noOrderFound: json["noOrderFound"],
          inProgress: json["inProgress"],
          completedCaps: json["completedCaps"],
          pleaseEnterOutlet: json["pleaseEnterOutlet"],
          onlyNumberLetter: json["onlyNumberLetter"],
          pleaseSelectChannel: json["pleaseSelectChannel"],
          moveToTask: json["moveToTask"],
          pleaseAddOutletName: json["pleaseAddOutletName"],
          onlyLettersNumbersAndSpacesAreAllowed: json["onlyLettersNumbersAndSpacesAreAllowed"],
          pleaseAnswerAtLeastOneQuestion: json["pleaseAnswerAtLeastOneQuestion"],
          pleaseUploadAtLeastOneImage: json["pleaseUploadAtLeastOneImage"],
          formSubmittedSuccessfully: json["formSubmittedSuccessfully"],
          errorWhileInsertingJsonData: json["errorWhileInsertingJSONData"],
          tasksWithColon: json["tasksWithColon"],
          editWithSpace: json["editWithSpace"],
          oneByFour: json["oneByFour"],
          twoByFour: json["twoByFour"],
          threeByFour: json["threeByFour"],
          fourByFour: json["fourByFour"],
          showQrcodeToTeamMembers: json["showQrcodeToTeamMembers"],
          barcodeToTeamMembers: json["barcodeToTeamMembers"],
          skip: json["skip"],
          yourTeamMembers: json["yourTeamMembers"],
          yourActivitySummary: json["yourActivitySummary"],
          orderDescription: json["orderDescription"],
          addNewOutlet: json["addNewOutlet"],
          finish: json["finish"],
          yourPostIsBeenSharing: json["yourPostIsBeenSharing"],
          update: json["update"],
          limitReached: json["limitReached"],
          youCanOnlyPickUpTo20MediaFiles: json["youCanOnlyPickUpTo20MediaFiles"],
          failedToPickMediaPleaseTryAgain: json["failedToPickMediaPleaseTryAgain"],
          fileTooLarge: json["fileTooLarge"],
          videosMustBeLessThan20Mb: json["videosMustBeLessThan20MB"],
          videoTooLong: json["videoTooLong"],
          videosMustBeLessThan10MinutesLong: json["videosMustBeLessThan10MinutesLong"],
          image: json["image"],
          video: json["video"],
          chooseMediaType: json["chooseMediaType"],
          pleaseAddACaptionOrMediaToPost: json["pleaseAddACaptionOrMediaToPost"],
          offlineMode: json["offlineMode"],
          postSavedLocallyAndWillBeUploadedWhenOnline: json["postSavedLocallyAndWillBeUploadedWhenOnline"],
          offlinePostUploadedSuccessfully: json["offlinePostUploadedSuccessfully"],
          unableToFindCommentAtThisIndex: json["unableToFindCommentAtThisIndex"],
          anUnexpectedErrorOccurred: json["anUnexpectedErrorOccurred"],
          failedToCompressVideo: json["failedToCompressVideo"],
          failedToCompressMedia: json["failedToCompressMedia"],
          noData: json["noData"],
          noChannelDataFoundInLocalStorage: json["noChannelDataFoundInLocalStorage"],
          youDonHaveAnAccess: json["youDonHaveAnAccess"],
          whatOnYourMind: json["whatOnYourMind"],
          shareItWithEveryone: json["shareItWithEveryone"],
          editPost: json["editPost"],
          executionCaps: json["executionCaps"],
          bePartOfTheJourney: json["bePartOfTheJourney"],
          search: json["search"],
          pleaseSelectLanguage: json["pleaseSelectLanguage"],
          selectYourFavoriteAvatar: json["selectYourFavoriteAvatar"],
          chooseFromLibrary: json["chooseFromLibrary"],
          pleaseSelectAvatar: json["pleaseSelectAvatar"],
          endUserLicenseAgreement: json["endUserLicenseAgreement"],
          endUserLicenseAgreementSemiColun: json["endUserLicenseAgreementSemiColun"],
          heyYouAreJustTwoClickAwayFromJoinUs: json["heyYouAreJustTwoClickAwayFromJoinUs"],
          loginCompletedSuccessfully: json["loginCompletedSuccessfully"],
          whichLanguageWouldYouLikeToUse: json["whichLanguageWouldYouLikeToUse"],
          youCanUpdateThisLaterInProfileSettings: json["youCanUpdateThisLaterInProfileSettings"],
          wordAlign: json["Word_align"],
          dashboardTutorialHeading: json["dashboardTutorialHeading"],
          markUpdates: json["markUpdates"],
          stayInformed: json["stayInformed"],
          engage: json["engage"],
          newsAndUpdates: json["newsAndUpdates"],
          exploreResources: json["exploreResources"],
          photoFilter: json["photoFilter"],
          filterImages: json["filterImages"],
          tapToViewNews: json["tapToViewNews"],
          accessTraining: json["accessTraining"],
          viewWorldwideExecution: json["viewWorldwideExecution"],
          scrollThrough: json["scrollThrough"],
          uploadTaskImage: json["uploadTaskImage"],
          referenceImage: json["referenceImage"],
          retakePhoto: json["retakePhoto"],
          beforeImage: json["beforeImage"],
          afterImage: json["afterImage"],
          pleaseUploadImageWithAnswer: json["pleaseUploadImageWithAnswer"],
          thereAreNoTasksAddedInThisChannelYet: json["thereAreNoTasksAddedInThisChannelYet"],
          areYouSureYouWantToExitTeam: json["areYouSureYouWantToExitTeam"],
          others: json["others"],
          link: json["link"],
          of: json["of"],
          translating: json["translating"],
          yes: json["yes"],
          no: json["no"],
          deleteConfirmation: json["deleteConfirmation"],
          confirmation: json["confirmation"],
          confirm: json["confirm"],
          wrongEmail1: json["wrongEmail1"],
          receiveOtpVia: json["receiveOTPVia"],
          whatsApp: json["whatsApp"],
          sec: json["sec"],
          youSuccessfullyRegisteredForMark: json["youSuccessfullyRegisteredForMARK"],
          updateCredential: json["updateCredential"],
          clientIsClosed: json["clientIsClosed"],
          badGateway: json["badGateway"],
          registered: json["registered"],
          globe: json["globe"],
          days: json["days"],
          hashtag: json["hashtag"],
          live1: json["live1"],
          markParticipant: json["markParticipant"],
          markRouteLeader: json["markRouteLeader"],
          weSeeThatYouAreUsingAuthorizedEmailPleaseFillTheFormBelowToProceedFurther: json["weSeeThatYouAreUsingAuthorizedEmailPleaseFillTheFormBelowToProceedFurther"],
          selectYourRole: json["selectYourRole"],
          oneLastStepAndYouReReadyToExploreToKomark: json["oneLastStepAndYouReReadyToExploreToKOMARK"],
          forThoseLeadingTeamAndHostingQrCodeToLetOthersJoinTheirTeamOurBottlingPartnerSalesTeams: json["forThoseLeadingTeamAndHostingQRCodeToLetOthersJoinTheirTeamOurBottlingPartnerSalesTeams"],
          useTheDropdownToInteract: json["useTheDropdownToInteract"],
          clickARegionOrUseTheDropdownToInteract: json["clickARegionOrUseTheDropdownToInteract"],
          justNow: json["justNow"],
          minAgo: json["minAgo"],
          hour: json["hour"],
          ago: json["ago"],
          day: json["day"],
          week: json["week"],
          month: json["month"],
          year: json["year"],
          s: json["s"],
          topComments: json["topComments"],
          registration: json["registration"],
          looksLikeYouUsingAuthorizedEmailButHavenRegisteredForMarkYet: json["looksLikeYouUsingAuthorizedEmailButHavenRegisteredForMARKYet"],
          registerNo: json["registerNo"],
          inTwoQuickStepsToLog: json["inTwoQuickStepsToLog"],
          firstName: json["firstName"],
          egJane: json["egJane"],
          enterFirstName: json["enterFirstName"],
          lastName: json["lastName"],
          egCopper: json["egCopper"],
          enterLastName: json["enterLastName"],
          emailAddress1: json["emailAddress1"],
          emailVerified: json["emailVerified"],
          egYourMail: json["egYourMail"],
          verifyYourEmail: json["verifyYourEmail"],
          mobileNumber1: json["mobileNumber1"],
          egNumber: json["egNumber"],
          invalidPhoneNumber: json["invalidPhoneNumber"],
          selectCountry: json["selectCountry"],
          verifyEmail: json["verifyEmail"],
          chooseYourRole: json["chooseYourRole"],
          getStartedWithMark: json["getStartedWithMARK"],
          noInternetConnection: json["noInternetConnection"],
          backOnline: json["backOnline"],
          microphonePermissionDenied: json["microphonePermissionDenied"],
          pleaseAllowMicrophoneAccessToUseVoiceSearch: json["pleaseAllowMicrophoneAccessToUseVoiceSearch"],
          microphonePermissionPermanentlyDenied: json["microphonePermissionPermanentlyDenied"],
          goToSettingsAndEnableMicrophoneAccess: json["goToSettingsAndEnableMicrophoneAccess"],
          resendOtp: json["resendOtp"],
          resendOtpIn: json["resendOtpIN"],
          noCommentFound: json["noCommentFound"],
          noCountry: json["noCountry"],
          egIndia: json["egIndia"],

          worldMostPopularSoda: json["worldMostPopularSoda"],
          soldInOverCountriesWorldwide: json["soldInOverCountriesWorldwide"],
          cokeRed: json["cokeRed"],
          backToTheLateCentury: json["backToTheLateCentury"],
          dietCoke: json["dietCoke"],
          launchedCalorieSoftDrink: json["launchedCalorieSoftDrink"],
          clickHereToVerify: json["clickHereToVerify"],
          goBack: json["goBack"],
          countryLevel: json["countryLevel"],

          noExecutionsDoneYetDay: json["noExecutionsDoneYetDay"],
          yetForDay:json["yetForDay"],
          pleaseCheckForAnyTyposOrTryDifferentKeywords:json["pleaseCheckForAnyTyposOrTryDifferentKeywords"]

      );

  Map<String, dynamic> toJson() =>
      {
        "home": home,
        "myMark": myMark,
        "dashboard": dashboard,
        "photos": photos,
        "explore": explore,
        "success": success,
        "errorWord": errorWord,
        "internet": internet,
        "checkYourInternetConnection": checkYourInternetConnection,
        "serverError": serverError,
        "errorStatusCode": errorStatusCode,
        "noMoreDataAvailable": noMoreDataAvailable,
        "youHaveReachedTheLastPage": youHaveReachedTheLastPage,
        "requestTimeOutPleaseTryAgainWithBetterConnection": requestTimeOutPleaseTryAgainWithBetterConnection,
        "unauthorisedLoginSessionExpired": unauthorisedLoginSessionExpired,
        "tooManyAttempts": tooManyAttempts,
        "loading": loading,
        "pleaseWait": pleaseWait,
        "uploadingYouPost": uploadingYouPost,
        "verifyingYou": verifyingYou,
        "pinnedChat": pinnedChat,
        "allChats": allChats,
        "listening": listening,
        "yourMicrophoneIsNowActive": yourMicrophoneIsNowActive,
        "microphoneDisabled": microphoneDisabled,
        "unableToStartSpeechRecognitionPleaseCheckYourDevice": unableToStartSpeechRecognitionPleaseCheckYourDevice,
        "speechStopped": speechStopped,
        "theMicrophoneIsNowTurnedOff": theMicrophoneIsNowTurnedOff,
        "welcomeTo": welcomeTo,
        "oneNetwork": oneNetwork,
        "trueText": trueText,
        "global": global,
        "impact": impact,
        "welcomeBack": welcomeBack,
        "awesome": awesome,
        "youAreAllSetFor": youAreAllSetFor,
        "trueGlobalImpact": trueGlobalImpact,
        "signInToYourAccount": signInToYourAccount,
        "enterYourEmail": enterYourEmail,
        "wrongEmail": wrongEmail,
        "validEmail": validEmail,
        "enterYourMobileNumber": enterYourMobileNumber,
        "wrongMobileNumber": wrongMobileNumber,
        "validMobileNumber": validMobileNumber,
        "iAgreeToThe": iAgreeToThe,
        "termsAndConditions": termsAndConditions,
        "iHaveReadAndUnderstoodThe": iHaveReadAndUnderstoodThe,
        "privacyPolicy": privacyPolicy,
        "signIn": signIn,
        "emailAddress": emailAddress,
        "mobileNumber": mobileNumber,
        "enterVerificationCode": enterVerificationCode,
        "verifyOTP": verifyOtp,
        "change": change,
        "agreeAndProceed": agreeAndProceed,
        "step": step,
        "languageSelection": languageSelection,
        "avatarSelection": avatarSelection,
        "selectLanguage": selectLanguage,
        "selectAvatar": selectAvatar,
        "skipForNow": skipForNow,
        "next": next,
        "randomize": randomize,
        "upload": upload,
        "saveAndContinue": saveAndContinue,
        "gallery": gallery,
        "camera": camera,
        "cancel": cancel,
        "edit": edit,
        "tnc": tnc,
        "support": support,
        "logout": logout,
        "areYouSureYouWantTo": areYouSureYouWantTo,
        "logOut1": logOut1,
        "confirmLogout": confirmLogout,
        "profile": profile,
        "termsAndCondition": termsAndCondition,
        "language": language,
        "selectedLanguage": selectedLanguage,
        "otherLanguages": otherLanguages,
        "tapToChangeAvatar": tapToChangeAvatar,
        "enterName": enterName,
        "saveChanges": saveChanges,
        "takeAPhoto": takeAPhoto,
        "submit": submit,
        "post": post,
        "all": all,
        "unread": unread,
        "read": read,
        "searchByOUCountryAndHashtag": searchByOuCountryAndHashtag,
        "oUs": oUs,
        "popularHastags": popularHastags,
        "live": live,
        "takeActionNow": takeActionNow,
        "execution": execution,
        "joinNow": joinNow,
        "getLatestUpdates": getLatestUpdates,
        "connectNow": connectNow,
        "marketActivationRecruitmentWeek": marketActivationRecruitmentWeek,
        "comments": comments,
        "showMore": showMore,
        "showLess": showLess,
        "showOriginal": showOriginal,
        "translate": translate,
        "newPost": newPost,
        "writeWhatOnYourMind": writeWhatOnYourMind,
        "share": share,
        "addMedia": addMedia,
        "noMediaSelected": noMediaSelected,
        "pleaseSelectMediaBeforeSharing": pleaseSelectMediaBeforeSharing,
        "activeUsers": activeUsers,
        "activeTeams": activeTeams,
        "moreOptions": moreOptions,
        "delete": delete,
        "report": report,
        "likes": likes,
        "whatNew": whatNew,
        "addComment": addComment,
        "likedAlready": likedAlready,
        "like": like,
        "select": select,
        "noMediaFound": noMediaFound,
        "markIsLive": markIsLive,
        "executions": executions,
        "notification": notification,
        "appName": appName,
        "noDataFound": noDataFound,
        "mobileNumberAllCaps": mobileNumberAllCaps,
        "privacyPolicySemiColun": privacyPolicySemiColun,
        "pleaseAcceptEndUserLicenseAgreement": pleaseAcceptEndUserLicenseAgreement,
        "pleaseAcceptPrivacyPolicy": pleaseAcceptPrivacyPolicy,
        "email": email,
        "codeSentTO": codeSentTo,
        "continueText": continueText,
        "oneNetworkOneWeekTrueGlobalImpact": oneNetworkOneWeekTrueGlobalImpact,
        "markTeam": markTeam,
        "typeAMessage": typeAMessage,
        "mobileNumberCaps": mobileNumberCaps,
        "enterEmail": enterEmail,
        "ou": ou,
        "privacyPolicyCaps": privacyPolicyCaps,
        "disclaimer": disclaimer,
        "selectedOu": selectedOu,
        "otherOu": otherOu,
        "noBackCameraFound": noBackCameraFound,
        "humanInFrameAndCameraIsTiltedToTheLeft": humanInFrameAndCameraIsTiltedToTheLeft,
        "humanInFrameAndCameraIsTiltedToTheRight": humanInFrameAndCameraIsTiltedToTheRight,
        "humanInFrame": humanInFrame,
        "cameraIsTiltedToTheLeft": cameraIsTiltedToTheLeft,
        "cameraIsTiltedToTheRight": cameraIsTiltedToTheRight,
        "lowLight": lowLight,
        "pleaseKeepTheCameraSteadyWeAreAnalyzingForAnyHumanDetection": pleaseKeepTheCameraSteadyWeAreAnalyzingForAnyHumanDetection,
        "noImageSelected": noImageSelected,
        "details": details,
        "addAnotherImage": addAnotherImage,
        "selectExecutionImage": selectExecutionImage,
        "selectChannel": selectChannel,
        "enterOutletName": enterOutletName,
        "tapToView": tapToView,
        "task": task,
        "adventure": adventure,
        "beginsNow": beginsNow,
        "spottedGreatExecution": spottedGreatExecution,
        "uploadAPic": uploadAPic,
        "onTheGo": onTheGo,
        "askYourRouteLeader": askYourRouteLeader,
        "myMarkInDoubleQuotes": myMarkInDoubleQuotes,
        "section": section,
        "joinTeam": joinTeam,
        "toParticipate": toParticipate,
        "cameraPermissionDenied": cameraPermissionDenied,
        "grantPermissionMessage": grantPermissionMessage,
        "openSettings": openSettings,
        "perfect": perfect,
        "meetYourTeamMates": meetYourTeamMates,
        "successfullyJoined": successfullyJoined,
        "mark": mark,
        "team": team,
        "teamS": teamS,
        "clickToEnlarge": clickToEnlarge,
        "addNew": addNew,
        "outlets": outlets,
        "covered": covered,
        "tasks": tasks,
        "completed": completed,
        "executionsCaps": executionsCaps,
        "achieved": achieved,
        "teamMembers": teamMembers,
        "exitTeam": exitTeam,
        "summary": summary,
        "noOrderFound": noOrderFound,
        "inProgress": inProgress,
        "completedCaps": completedCaps,
        "pleaseEnterOutlet": pleaseEnterOutlet,
        "onlyNumberLetter": onlyNumberLetter,
        "pleaseSelectChannel": pleaseSelectChannel,
        "moveToTask": moveToTask,
        "pleaseAddOutletName": pleaseAddOutletName,
        "onlyLettersNumbersAndSpacesAreAllowed": onlyLettersNumbersAndSpacesAreAllowed,
        "pleaseAnswerAtLeastOneQuestion": pleaseAnswerAtLeastOneQuestion,
        "pleaseUploadAtLeastOneImage": pleaseUploadAtLeastOneImage,
        "formSubmittedSuccessfully": formSubmittedSuccessfully,
        "errorWhileInsertingJSONData": errorWhileInsertingJsonData,
        "tasksWithColon": tasksWithColon,
        "editWithSpace": editWithSpace,
        "oneByFour": oneByFour,
        "twoByFour": twoByFour,
        "threeByFour": threeByFour,
        "fourByFour": fourByFour,
        "showQrcodeToTeamMembers": showQrcodeToTeamMembers,
        "barcodeToTeamMembers": barcodeToTeamMembers,
        "skip": skip,
        "yourTeamMembers": yourTeamMembers,
        "yourActivitySummary": yourActivitySummary,
        "orderDescription": orderDescription,
        "addNewOutlet": addNewOutlet,
        "finish": finish,
        "yourPostIsBeenSharing": yourPostIsBeenSharing,
        "update": update,
        "limitReached": limitReached,
        "youCanOnlyPickUpTo20MediaFiles": youCanOnlyPickUpTo20MediaFiles,
        "failedToPickMediaPleaseTryAgain": failedToPickMediaPleaseTryAgain,
        "fileTooLarge": fileTooLarge,
        "videosMustBeLessThan20MB": videosMustBeLessThan20Mb,
        "videoTooLong": videoTooLong,
        "videosMustBeLessThan10MinutesLong": videosMustBeLessThan10MinutesLong,
        "image": image,
        "video": video,
        "chooseMediaType": chooseMediaType,
        "pleaseAddACaptionOrMediaToPost": pleaseAddACaptionOrMediaToPost,
        "offlineMode": offlineMode,
        "postSavedLocallyAndWillBeUploadedWhenOnline": postSavedLocallyAndWillBeUploadedWhenOnline,
        "offlinePostUploadedSuccessfully": offlinePostUploadedSuccessfully,
        "unableToFindCommentAtThisIndex": unableToFindCommentAtThisIndex,
        "anUnexpectedErrorOccurred": anUnexpectedErrorOccurred,
        "failedToCompressVideo": failedToCompressVideo,
        "failedToCompressMedia": failedToCompressMedia,
        "noData": noData,
        "noChannelDataFoundInLocalStorage": noChannelDataFoundInLocalStorage,
        "youDonHaveAnAccess": youDonHaveAnAccess,
        "whatOnYourMind": whatOnYourMind,
        "shareItWithEveryone": shareItWithEveryone,
        "editPost": editPost,
        "executionCaps": executionCaps,
        "bePartOfTheJourney": bePartOfTheJourney,
        "search": search,
        "pleaseSelectLanguage": pleaseSelectLanguage,
        "selectYourFavoriteAvatar": selectYourFavoriteAvatar,
        "chooseFromLibrary": chooseFromLibrary,
        "pleaseSelectAvatar": pleaseSelectAvatar,
        "endUserLicenseAgreement": endUserLicenseAgreement,
        "endUserLicenseAgreementSemiColun": endUserLicenseAgreementSemiColun,
        "heyYouAreJustTwoClickAwayFromJoinUs": heyYouAreJustTwoClickAwayFromJoinUs,
        "loginCompletedSuccessfully": loginCompletedSuccessfully,
        "whichLanguageWouldYouLikeToUse": whichLanguageWouldYouLikeToUse,
        "youCanUpdateThisLaterInProfileSettings": youCanUpdateThisLaterInProfileSettings,
        "Word_align": wordAlign,
        "dashboardTutorialHeading": dashboardTutorialHeading,
        "markUpdates": markUpdates,
        "stayInformed": stayInformed,
        "engage": engage,
        "newsAndUpdates": newsAndUpdates,
        "exploreResources": exploreResources,
        "photoFilter": photoFilter,
        "filterImages": filterImages,
        "tapToViewNews": tapToViewNews,
        "accessTraining": accessTraining,
        "viewWorldwideExecution": viewWorldwideExecution,
        "scrollThrough": scrollThrough,
        "uploadTaskImage": uploadTaskImage,
        "referenceImage": referenceImage,
        "retakePhoto": retakePhoto,
        "beforeImage": beforeImage,
        "afterImage": afterImage,
        "pleaseUploadImageWithAnswer": pleaseUploadImageWithAnswer,
        "thereAreNoTasksAddedInThisChannelYet": thereAreNoTasksAddedInThisChannelYet,
        "areYouSureYouWantToExitTeam": areYouSureYouWantToExitTeam,
        "others": others,
        "link": link,
        "of": of,
        "translating": translating,
        "yes": yes,
        "no": no,
        "deleteConfirmation": deleteConfirmation,
        "confirmation": confirmation,
        "confirm": confirm,
        "wrongEmail1": wrongEmail1,
        "receiveOTPVia": receiveOtpVia,
        "whatsApp": whatsApp,
        "sec": sec,
        "youSuccessfullyRegisteredForMARK": youSuccessfullyRegisteredForMark,
        "updateCredential": updateCredential,
        "clientIsClosed": clientIsClosed,
        "badGateway": badGateway,
        "registered": registered,
        "globe": globe,
        "days": days,
        "hashtag": hashtag,
        "live1": live1,
        "markParticipant": markParticipant,
        "markRouteLeader": markRouteLeader,
        "weSeeThatYouAreUsingAuthorizedEmailPleaseFillTheFormBelowToProceedFurther": weSeeThatYouAreUsingAuthorizedEmailPleaseFillTheFormBelowToProceedFurther,
        "selectYourRole": selectYourRole,
        "oneLastStepAndYouReReadyToExploreToKOMARK": oneLastStepAndYouReReadyToExploreToKomark,
        "forThoseLeadingTeamAndHostingQRCodeToLetOthersJoinTheirTeamOurBottlingPartnerSalesTeams": forThoseLeadingTeamAndHostingQrCodeToLetOthersJoinTheirTeamOurBottlingPartnerSalesTeams,
        "useTheDropdownToInteract": useTheDropdownToInteract,
        "clickARegionOrUseTheDropdownToInteract": clickARegionOrUseTheDropdownToInteract,
        "justNow": justNow,
        "minAgo": minAgo,
        "hour": hour,
        "ago": ago,
        "day": day,
        "week": week,
        "month": month,
        "year": year,
        "s": s,
        "topComments": topComments,
        "registration": registration,
        "looksLikeYouUsingAuthorizedEmailButHavenRegisteredForMARKYet": looksLikeYouUsingAuthorizedEmailButHavenRegisteredForMarkYet,
        "registerNo": registerNo,
        "inTwoQuickStepsToLog": inTwoQuickStepsToLog,
        "firstName": firstName,
        "egJane": egJane,
        "enterFirstName": enterFirstName,
        "lastName": lastName,
        "egCopper": egCopper,
        "enterLastName": enterLastName,
        "emailAddress1": emailAddress1,
        "emailVerified": emailVerified,
        "egYourMail": egYourMail,
        "verifyYourEmail": verifyYourEmail,
        "mobileNumber1": mobileNumber1,
        "egNumber": egNumber,
        "invalidPhoneNumber": invalidPhoneNumber,
        "selectCountry": selectCountry,
        "verifyEmail": verifyEmail,
        "chooseYourRole": chooseYourRole,
        "getStartedWithMARK": getStartedWithMark,
        "noInternetConnection": noInternetConnection,
        "backOnline": backOnline,
        "microphonePermissionDenied": microphonePermissionDenied,
        "pleaseAllowMicrophoneAccessToUseVoiceSearch": pleaseAllowMicrophoneAccessToUseVoiceSearch,
        "microphonePermissionPermanentlyDenied": microphonePermissionPermanentlyDenied,
        "goToSettingsAndEnableMicrophoneAccess": goToSettingsAndEnableMicrophoneAccess,
        "resendOtp": resendOtp,
        "resendOtpIN": resendOtpIn,
        "noCommentFound": noCommentFound,

        "noCountry": noCountry,
        "egIndia": egIndia,

        "worldMostPopularSoda": worldMostPopularSoda,
        "soldInOverCountriesWorldwide": soldInOverCountriesWorldwide,
        "cokeRed": cokeRed,
        "backToTheLateCentury": backToTheLateCentury,
        "dietCoke": dietCoke,
        "launchedCalorieSoftDrink": launchedCalorieSoftDrink,
        "clickHereToVerify": clickHereToVerify,
        "goBack": goBack,
        "countryLevel": countryLevel,

        "noExecutionsDoneYetDay": noExecutionsDoneYetDay,
        "yetForDay":yetForDay,
        "pleaseCheckForAnyTyposOrTryDifferentKeywords":pleaseCheckForAnyTyposOrTryDifferentKeywords
      };
}
