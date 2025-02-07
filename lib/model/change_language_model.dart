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
        checkYourInternetConnection: checkYourInternetConnection ?? this.checkYourInternetConnection,
        serverError: serverError ?? this.serverError,
        errorStatusCode: errorStatusCode ?? this.errorStatusCode,
        noMoreDataAvailable: noMoreDataAvailable ?? this.noMoreDataAvailable,
        youHaveReachedTheLastPage: youHaveReachedTheLastPage ?? this.youHaveReachedTheLastPage,
        requestTimeOutPleaseTryAgainWithBetterConnection: requestTimeOutPleaseTryAgainWithBetterConnection ?? this.requestTimeOutPleaseTryAgainWithBetterConnection,
        unauthorisedLoginSessionExpired: unauthorisedLoginSessionExpired ?? this.unauthorisedLoginSessionExpired,
        tooManyAttempts: tooManyAttempts ?? this.tooManyAttempts,
        loading: loading ?? this.loading,
        pleaseWait: pleaseWait ?? this.pleaseWait,
        uploadingYouPost: uploadingYouPost ?? this.uploadingYouPost,
        verifyingYou: verifyingYou ?? this.verifyingYou,
        pinnedChat: pinnedChat ?? this.pinnedChat,
        allChats: allChats ?? this.allChats,
        listening: listening ?? this.listening,
        yourMicrophoneIsNowActive: yourMicrophoneIsNowActive ?? this.yourMicrophoneIsNowActive,
        microphoneDisabled: microphoneDisabled ?? this.microphoneDisabled,
        unableToStartSpeechRecognitionPleaseCheckYourDevice: unableToStartSpeechRecognitionPleaseCheckYourDevice ?? this.unableToStartSpeechRecognitionPleaseCheckYourDevice,
        speechStopped: speechStopped ?? this.speechStopped,
        theMicrophoneIsNowTurnedOff: theMicrophoneIsNowTurnedOff ?? this.theMicrophoneIsNowTurnedOff,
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
        enterYourMobileNumber: enterYourMobileNumber ?? this.enterYourMobileNumber,
        wrongMobileNumber: wrongMobileNumber ?? this.wrongMobileNumber,
        validMobileNumber: validMobileNumber ?? this.validMobileNumber,
        iAgreeToThe: iAgreeToThe ?? this.iAgreeToThe,
        termsAndConditions: termsAndConditions ?? this.termsAndConditions,
        iHaveReadAndUnderstoodThe: iHaveReadAndUnderstoodThe ?? this.iHaveReadAndUnderstoodThe,
        privacyPolicy: privacyPolicy ?? this.privacyPolicy,
        signIn: signIn ?? this.signIn,
        emailAddress: emailAddress ?? this.emailAddress,
        mobileNumber: mobileNumber ?? this.mobileNumber,
        enterVerificationCode: enterVerificationCode ?? this.enterVerificationCode,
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
        searchByOuCountryAndHashtag: searchByOuCountryAndHashtag ?? this.searchByOuCountryAndHashtag,
        oUs: oUs ?? this.oUs,
        popularHastags: popularHastags ?? this.popularHastags,
        live: live ?? this.live,
        takeActionNow: takeActionNow ?? this.takeActionNow,
        execution: execution ?? this.execution,
        joinNow: joinNow ?? this.joinNow,
        getLatestUpdates: getLatestUpdates ?? this.getLatestUpdates,
        connectNow: connectNow ?? this.connectNow,
        marketActivationRecruitmentWeek: marketActivationRecruitmentWeek ?? this.marketActivationRecruitmentWeek,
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
        pleaseSelectMediaBeforeSharing: pleaseSelectMediaBeforeSharing ?? this.pleaseSelectMediaBeforeSharing,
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
      );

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
  };
}
