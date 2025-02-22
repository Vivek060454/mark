// To parse this JSON data, do
//
//     final changeLanguageModel = changeLanguageModelFromJson(jsonString);

import 'dart:convert';

ChangeLanguageModel changeLanguageModelFromJson(String str) => ChangeLanguageModel.fromJson(json.decode(str));

String changeLanguageModelToJson(ChangeLanguageModel data) => json.encode(data.toJson());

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

  factory ChangeLanguageModel.fromJson(Map<String, dynamic> json) => ChangeLanguageModel(
    status: json["status"],
    message: json["message"],
    currentLang: json["currentLang"],
    translations: json["translations"] == null ? null : Translations.fromJson(json["translations"]),
  );

  Map<String, dynamic> toJson() => {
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
  String? clickToEnlarge;
  String? addNew;
  String? executionsCaps;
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
  String? resendOtpIn;
  String? resendOtp;
  String? registered;
  String? inCompleted;
  String? completed1;
  String? teamS;
  String? myMarkInDoubleQuotes;
  String? section;
  String? outlets;
  String? covered;
  String? tasks;
  String? completed;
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
  String? pleaseAnswerAtLeastOneQuestion;
  String? pleaseUploadAtLeastOneImage;
  String? formSubmittedSuccessfully;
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
  String? translating;
  String? others;
  String? of;
  String? yes;
  String? no;
  String? deleteConfirmation;
  String? confirmation;
  String? confirm;
  String? link;
  String? afterImage;
  String? pleaseUploadImageWithAnswer;
  String? thereAreNoTasksAddedInThisChannelYet;
  String? areYouSureYouWantToExitTeam;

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
    this.clickToEnlarge,
    this.addNew,
    this.executionsCaps,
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
    this.resendOtpIn,
    this.resendOtp,
    this.registered,
    this.inCompleted,
    this.completed1,
    this.teamS,
    this.myMarkInDoubleQuotes,
    this.section,
    this.outlets,
    this.covered,
    this.tasks,
    this.completed,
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
    this.pleaseAnswerAtLeastOneQuestion,
    this.pleaseUploadAtLeastOneImage,
    this.formSubmittedSuccessfully,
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
    this.wordAlign,
    this.dashboardTutorialHeading,
    this.markUpdates,
    this.stayInformed,
    this.engage,
    this.newsAndUpdates,
    this.exploreResources,
    this.photoFilter,
    this.filterImages,
    this.others,
    this.link,
    this.of,
    this.tapToViewNews,
    this.accessTraining,
    this.translating,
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
    this.yes,
    this.no,
    this.deleteConfirmation,
    this.confirmation,
    this.confirm,
  });

  factory Translations.fromJson(Map<String, dynamic> json) => Translations(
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
    clickToEnlarge: json["clickToEnlarge"],
    addNew: json["addNew"],
    executionsCaps: json["executionsCaps"],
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
    resendOtpIn: json["resendOtpIN"],
    resendOtp: json["resendOtp"],
    registered: json["registered"],
    inCompleted: json["inCompleted"],
    completed1: json["completed1"],
    teamS: json["teamS"],
    myMarkInDoubleQuotes: json["myMarkInDoubleQuotes"],
    section: json["section"],
    outlets: json["outlets"],
    covered: json["covered"],
    tasks: json["tasks"],
    completed: json["completed"],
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
    pleaseAnswerAtLeastOneQuestion: json["pleaseAnswerAtLeastOneQuestion"],
    pleaseUploadAtLeastOneImage: json["pleaseUploadAtLeastOneImage"],
    formSubmittedSuccessfully: json["formSubmittedSuccessfully"],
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
    others: json["others"],
    link: json["link"],
    of: json["of"],
    translating: json["translating"],
    pleaseUploadImageWithAnswer: json["pleaseUploadImageWithAnswer"],
    thereAreNoTasksAddedInThisChannelYet: json["thereAreNoTasksAddedInThisChannelYet"],
    areYouSureYouWantToExitTeam: json["areYouSureYouWantToExitTeam"],
    yes: json["yes"],
    no: json["no"],
    deleteConfirmation: json["deleteConfirmation"],
    confirmation: json["confirmation"],
    confirm: json["confirm"],
  );

  Map<String, dynamic> toJson() => {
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
    "translating": translating,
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
    "clickToEnlarge": clickToEnlarge,
    "addNew": addNew,
    "executionsCaps": executionsCaps,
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
    "resendOtpIN": resendOtpIn,
    "resendOtp": resendOtp,
    "registered": registered,
    "inCompleted": inCompleted,
    "completed1": completed1,
    "teamS": teamS,
    "myMarkInDoubleQuotes": myMarkInDoubleQuotes,
    "section": section,
    "outlets": outlets,
    "covered": covered,
    "tasks": tasks,
    "completed": completed,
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
    "pleaseAnswerAtLeastOneQuestion": pleaseAnswerAtLeastOneQuestion,
    "pleaseUploadAtLeastOneImage": pleaseUploadAtLeastOneImage,
    "formSubmittedSuccessfully": formSubmittedSuccessfully,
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
    "others": others,
    "link": link,
    "of": of,
    "pleaseUploadImageWithAnswer": pleaseUploadImageWithAnswer,
    "thereAreNoTasksAddedInThisChannelYet": thereAreNoTasksAddedInThisChannelYet,
    "areYouSureYouWantToExitTeam": areYouSureYouWantToExitTeam,
    "yes": yes,
    "no": no,
    "deleteConfirmation": deleteConfirmation,
    "confirmation": confirmation,
    "confirm": confirm,
  };
}
