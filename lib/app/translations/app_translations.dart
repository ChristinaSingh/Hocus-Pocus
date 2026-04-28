// ignore_for_file: equal_keys_in_map
import 'package:get/get.dart';
import '../data/constants/string_constants.dart';

class AppTranslations extends Translations {
  static final Map<String, String> _enUs = {
    // ── General ───────────────────────────────
    StringConstants.history: 'History',
    StringConstants.skip: 'Skip',

    StringConstants.yes: 'Yes',
    StringConstants.no: 'No',
    StringConstants.wouldYouLikeToLogout: 'Would you like to logout?',
    StringConstants.logOut: 'Log out',
    StringConstants.logout: 'Logout',
    StringConstants.home: 'Home',
    StringConstants.selectImage: 'Select Image',
    StringConstants.chooseImageFromTheOptionsBelow:
        'Choose image from the options below',
    StringConstants.gallery: 'Gallery',
    StringConstants.camera: 'Camera',
    StringConstants.notifications: 'Notifications',
    StringConstants.setting: 'Setting',
    StringConstants.tokens: 'Tokens',
    StringConstants.language: 'Language',
    StringConstants.mysticalAmbienceguage: 'Mystical Ambience',
    StringConstants.english: 'English',
    StringConstants.turkish: 'Türkçe',
    StringConstants.hindi: 'Hindi',
    StringConstants.generalNotification: 'General Notification',
    StringConstants.sound: 'Sound',
    StringConstants.vibrate: 'Vibrate',
    StringConstants.servicesUsage: 'Services Usage',
    StringConstants.appUpdates: 'App Updates',
    'turkish': 'Turkish',

    // ── Home Screen ───────────────────────────
    StringConstants.noCategoriesAvailable: 'No categories available',
    StringConstants.insufficientTokens: 'Insufficient Tokens',
    StringConstants.youNeedTokensToAccess:
        'You need {cost} tokens to access {name}',
    StringConstants.error: 'Error',
    StringConstants.failedToLoadHomeData:
        'Failed to load home data. Pull down to refresh.',
    StringConstants.user: 'User',

    // ── History Screen ────────────────────────
    StringConstants.failedToLoadHistory: 'Failed to load history',
    StringConstants.retry: 'Retry',
    StringConstants.noReadingsFound: 'No readings found',
    StringConstants.startNewReadingToSeeItHere:
        'Start a new reading to see it here.',
    StringConstants.today: 'TODAY',
    StringConstants.yesterday: 'YESTERDAY',
    StringConstants.earlier: 'EARLIER',

    // ── History Filters ───────────────────────
    StringConstants.filterAll: 'All',
    StringConstants.filterTarot: 'Tarot',
    StringConstants.filterCoffee: 'Coffee',
    StringConstants.filterKatina: 'Katina',
    StringConstants.filterDream: 'Dream',

    // ── Tokens Screen ─────────────────────────
    StringConstants.tokensSubtitle: 'Tokens unlock AI fortune readings ✨',
    StringConstants.availableTokens: 'Available Tokens',
    StringConstants.validUntil: 'Valid until',
    StringConstants.earnTokens: 'Earn Tokens',
    StringConstants.buyTokens: 'Buy Tokens',
    StringConstants.watchAd: 'Watch Ad',
    StringConstants.getFreeTokens: 'Get +10 Tokens Free',
    StringConstants.loadingAd: 'Loading Ad...',
    StringConstants.showingAd: 'Showing Ad...',
    StringConstants.watchNow: 'Watch Now',
    StringConstants.mostPopular: '⭐ Most Popular',
    StringConstants.tokensSuffix: 'Tokens',
    StringConstants.readingsSuffix: 'readings',
    StringConstants.paymentSuccessful: '🎉 Payment Successful!',
    StringConstants.tokensAddedSuffix: 'Tokens Added',
    StringConstants.startReading: 'Start Reading ✨',
    StringConstants.paymentProcessing: 'Payment Processing',
    StringConstants.paymentPendingMsg:
        'Your payment is being processed. Tokens for {name} will be credited to your account shortly.',
    StringConstants.gotIt: 'Got it',

    // ── Tokens Screen — Snackbars ─────────────
    StringConstants.adLoadingTitle: 'Ad Loading',
    StringConstants.adStillLoadingMsg:
        'The ad is still loading. Please try again in a moment.',
    StringConstants.tokensEarnedTitle: '🎉 Tokens Earned!',
    StringConstants.couldNotProcessReward:
        'Could not process reward. Please contact support.',
    StringConstants.networkErrorTokens:
        'Network error. Your tokens will be credited shortly.',
    StringConstants.couldNotShowAd: 'Could not show ad. Please try again.',
    StringConstants.failedToLoadPackages:
        'Failed to load token packages. Please try again.',
    StringConstants.failedToCreatePayment:
        'Failed to create payment. Please try again.',
    StringConstants.somethingWentWrong:
        'Something went wrong. Please try again.',

    // ── Settings Screen ───────────────────────
    StringConstants.settingsTitle: 'Settings',
    StringConstants.userNameFallback: 'User Name',
    StringConstants.usernameFallback: '@username',
    StringConstants.privacyPolicy: 'Privacy Policy',
    StringConstants.helpCenter: 'Help Center',
    StringConstants.areYouSureLogout: 'Are you sure you want to logout?',
    StringConstants.cancel: 'Cancel',
    StringConstants.failedToLogout: 'Failed to logout. Please try again.',

    // ── Agree Terms ───────────────────────────
    StringConstants.agreeTermsTitle: 'The Cosmic ',
    StringConstants.agreeTermsTitleHighlight: 'Fine Print',
    StringConstants.agreeTermsDescription:
        'Welcome to our AI-powered mystical Journey. Before we peer into the digital stars, please read and understand the following',
    StringConstants.agreeTermsEntertainmentTitle: 'Entertainment Only:',
    StringConstants.agreeTermsEntertainmentDesc:
        'This experience is designed for entertainment purposes only. Our mystical algorithms provide tarot and coffee readings based on patterns and symbols.',
    StringConstants.agreeTermsAdviceTitle: 'Not Professional Advice:',
    StringConstants.agreeTermsAdviceDesc:
        'Interpretations do not constitute professional, legal, medical, or financial advice. We do not guarantee accuracy or outcomes.',
    StringConstants.agreeTermsReadFull: 'Read Full Terms of Service',
    StringConstants.agreeTermsCheckboxLabel:
        'I understand and agree to the terms',
    StringConstants.agreeTermsGetStarted: 'Get Started',
    StringConstants.agreeTermsSnackRequired: 'Required',
    StringConstants.agreeTermsSnackRequiredMsg:
        'Please agree to the terms to continue',
    StringConstants.agreeTermsSnackTerms: 'Terms of Service',
    StringConstants.agreeTermsSnackTermsMsg: 'Opening full terms...',

    StringConstants.history: 'History',
    StringConstants.skip: 'Skip',
    StringConstants.logOut: 'Log out',
    StringConstants.logout: 'Logout',

    // ── Login Screen ───────────────────────────────
    StringConstants.login: 'Login',
    StringConstants.alreadyHaveAccount: 'Already have an account? Login',
    StringConstants.email: 'Email',
    StringConstants.emailHint: 'example@gmail.com',
    StringConstants.password: 'Password',
    StringConstants.passwordHint: '••••••••',
    StringConstants.forgotPassword: 'Forgot Password?',
    StringConstants.rememberMe: 'Remember Me',
    StringConstants.or: 'OR',
    StringConstants.dontHaveAccount: "Don't have an account? ",
    StringConstants.signUp: 'Sign Up',

    // ── Validation Messages ───────────────────────────────
    StringConstants.pleaseEnterEmail: 'Please enter your email',
    StringConstants.pleaseEnterValidEmail: 'Please enter a valid email',
    StringConstants.pleaseEnterPassword: 'Please enter your password',
    StringConstants.passwordMinLength: 'Password must be at least 6 characters',

    // ── Success & Error Messages ───────────────────────────────
    StringConstants.welcomeBack: 'Welcome Back!',
    StringConstants.loginSuccessful: 'Login successful.',
    StringConstants.loginFailed: 'Login Failed',
    StringConstants.invalidCredentials:
        'Invalid credentials. Please try again.',
    // ── SignUp Screen ───────────────────────────────
    StringConstants.createAccount: 'Create Account',
    StringConstants.signUpSubtitle:
        'Sign up and take the first step towards your goals.',
    StringConstants.name: 'Name',
    StringConstants.nameHint: 'Name',
    StringConstants.phoneNumber: 'Phone Number',
    StringConstants.phoneNumberHint: 'Phone Number',
    StringConstants.gender: 'Gender',
    StringConstants.male: 'Male',
    StringConstants.female: 'Female',
    StringConstants.other: 'Other',
    StringConstants.iAgreeToThe: 'I agree to the WOT ',
    StringConstants.termsOfService: 'Terms of Service',
    StringConstants.and: ' and\n',
    StringConstants.privacyPolicy: 'Privacy Policy',
    StringConstants.alreadyHaveAccountLogin: 'Already have an account? ',

    // ── SignUp Validation Messages ───────────────────────────────
    StringConstants.pleaseEnterName: 'Please enter your name',
    StringConstants.nameMinLength: 'Name must be at least 2 characters',
    StringConstants.pleaseEnterPhone: 'Please enter your phone number',
    StringConstants.pleaseEnterValidPhone: 'Please enter a valid phone number',
    StringConstants.passwordMinLength8:
        'Password must be at least 8 characters',

    // ── SignUp Success & Error Messages ───────────────────────────────
    StringConstants.termsRequired: 'Terms Required',
    StringConstants.pleaseAgreeTerms:
        'Please agree to the Terms of Service and Privacy Policy',
    StringConstants.signupSuccessful: 'Signup successful!',
    StringConstants.signupFailed: 'Signup Failed',
    StringConstants.somethingWentWrong:
        'Something went wrong. Please try again.',

    // ── Verify Account Screen ───────────────────────────────
    StringConstants.verifyAccount: 'Verify Account',
    StringConstants.verifyAccountSubtitle:
        'Enter the code sent to your email to verify',
    StringConstants.didntReceiveCode: "Didn't receive code? ",
    StringConstants.resendNow: 'Resend Now',
    StringConstants.send: 'Send',
    StringConstants.verify: 'Verify',

    // ── Verify Account Validation Messages ───────────────────────────────
    StringConstants.invalidOtp: 'Invalid OTP',
    StringConstants.pleaseEnterCompleteOtp: 'Please enter the complete OTP.',

    // ── Verify Account Success & Error Messages ───────────────────────────────
    StringConstants.verified: 'Verified!',
    StringConstants.accountVerifiedSuccessfully:
        'Account verified successfully.',
    StringConstants.verificationFailed: 'Verification Failed',
    StringConstants.invalidOtpTryAgain: 'Invalid OTP. Please try again.',
    StringConstants.otpVerified: 'OTP Verified!',
    StringConstants.otpVerifiedMessage: 'OTP verified.',
    StringConstants.emailNotFound: 'Email Not Found',
    StringConstants.emailNotFoundMessage:
        'Email not found. Please go back and retry.',
    StringConstants.otpSent: 'OTP Sent',
    StringConstants.newOtpSentTo: 'A new OTP has been sent to',

    // ── Password Reset Screen ───────────────────────────────
    StringConstants.passwordReset: 'Password Reset',
    StringConstants.passwordResetSubtitle:
        'Please put your email to reset your password',

    // ── Password Reset Success & Error Messages ───────────────────────────────
    StringConstants.otpSentToEmail: 'OTP has been sent to your email.',
    StringConstants.requestFailed: 'Request Failed',

    // ── Create New Password Screen ───────────────────────────────
    StringConstants.createPassword: 'Create Password',
    StringConstants.createPasswordSubtitle:
        'Set a strong password to secure your account',
    StringConstants.newPassword: 'New Password',
    StringConstants.confirmPassword: 'Confirm Password',

    // ── Create New Password Validation Messages ───────────────────────────────
    StringConstants.pleaseConfirmPassword: 'Please confirm your password',
    StringConstants.passwordsDoNotMatch: 'Passwords do not match',

    // ── Create New Password Success & Error Messages ───────────────────────────────
    StringConstants.mismatch: 'Mismatch',
    StringConstants.emailNotFoundRestart:
        'Email not found. Please restart the process.',
    StringConstants.passwordUpdated: 'Password Updated!',
    StringConstants.passwordUpdatedSuccessfully:
        'Your password has been updated successfully.',
    StringConstants.updateFailed: 'Update Failed',

    // ── Reading Focus Screen ───────────────────────────────
    StringConstants.readingFocusTitle:
        'What would you like this\nreading to focus on?',
    StringConstants.chooseYourPath: 'Choose Your Path',
    StringConstants.uploadCoffeeCupPhotos: 'Upload Coffee Cup Photos',
    StringConstants.tapSlotToAddPhoto:
        'Tap a slot to add a photo. Tap again to replace it.',
    StringConstants.continueText: 'Continue',
    StringConstants.add: 'Add',

    // ── Category Names ───────────────────────────────
    StringConstants.love: 'Love',
    StringConstants.loveSubtitle: 'Relationships, emotions,\nconnections',
    StringConstants.career: 'Career',
    StringConstants.careerSubtitle: 'Work, growth, direction',
    StringConstants.money: 'Money',
    StringConstants.moneySubtitle: 'Finances, stability,\nabundance',
    StringConstants.general: 'General',
    StringConstants.generalSubtitle: 'Overall guidance',

    // ── Photo Picker ───────────────────────────────
    StringConstants.choosePhotoSource: 'Choose Photo Source',
    StringConstants.camera: 'Camera',
    StringConstants.gallery: 'Gallery',
    StringConstants.cancel: 'Cancel',

    // ── Permissions ───────────────────────────────
    StringConstants.photoLibrary: 'Photo Library',
    StringConstants.permissionRequired: 'Permission Required',
    StringConstants.enablePermissionInSettings:
        'Please enable access in your device settings to upload photos.',
    StringConstants.openSettings: 'Open Settings',
    StringConstants.cameraPermissionDenied: 'Camera permission was denied.',
    StringConstants.galleryPermissionDenied: 'Gallery permission was denied.',

    // ── Reading Focus Error Messages ───────────────────────────────
    StringConstants.couldNotTakePhoto: 'Could not take photo',
    StringConstants.couldNotPickPhoto: 'Could not pick photo',
    StringConstants.selectionRequired: 'Please select exactly 6 cards',
    StringConstants.pleaseSelectCategory:
        'Please select a category to continue',
    StringConstants.imagesRequired: 'Images Required',
    StringConstants.pleaseUploadAtLeastOnePhoto:
        'Please upload at least one coffee cup photo',

    // ── Tarot Fortune Screen ───────────────────────────────
    StringConstants.tarotFortune: 'Tarot Fortune',
    StringConstants.focusYourEnergy: 'Focus your energy\nand draw a card',
    StringConstants.selectUpToCards:
        'Select up to @count cards that call to your intuition',
    StringConstants.cardsAreShuffled:
        'Cards are shuffled! Tap any card to select up to @count.',
    StringConstants.shuffle: '↺ Shuffle',
    StringConstants.selected: 'selected',
    StringConstants.clearAll: 'Clear all',
    StringConstants.loadingCards: 'Loading cards...',
    StringConstants.noCardsAvailable: 'No cards available',
    StringConstants.retry: 'Retry',
    StringConstants.shufflingCards: 'Shuffling cards...',
    StringConstants.focusYourEnergyShort: 'Focus your energy',
    StringConstants.selectCardsToContinue: 'Select cards to continue',
    StringConstants.revealCards: 'Reveal @count Card@plural ✨',
    StringConstants.gettingYourReading: 'Getting your reading...',
    StringConstants.selectedBadge: '✓ Selected',

    // ── Tarot Selection Messages ───────────────────────────────
    StringConstants.maximumReached: 'Maximum Reached',
    StringConstants.canOnlySelectCards: 'You can only select @count cards',
    StringConstants.pleaseSelectAtLeastOneCard:
        'Please select at least 1 card to continue',

    // ── Complete Profile Dialog ───────────────────────────────
    StringConstants.completeYourProfile: 'Complete Your Profile',
    StringConstants.completeProfileMessage:
        'Please complete your profile before requesting a tarot reading. Add your date of birth so we can provide an accurate reading.',
    StringConstants.updateProfile: 'Update Profile',
    StringConstants.maybeLater: 'Maybe Later',

    // ── Ask Question Dialog ───────────────────────────────
    StringConstants.askYourQuestion: 'Ask Your Question',
    StringConstants.whatWouldCardsReveal:
        'What would you like the cards to reveal?',
    StringConstants.typeYourQuestionHere: 'Type your question here...',
    StringConstants.reveal: 'Reveal ✨',
    StringConstants.questionRequired: 'Question Required',
    StringConstants.pleaseEnterYourQuestion: 'Please enter your question',
    StringConstants.failedToGetReading:
        'Failed to get reading. Please try again.',

    // ── Tarot Reading Result ───────────────────────────────
    StringConstants.noCards: 'No cards',
    StringConstants.cardOf: 'Card',
    StringConstants.ofText: 'of',
    StringConstants.tapToReveal: 'Tap to Reveal',
    StringConstants.reversed: 'Reversed',
    StringConstants.position: 'Position',
    StringConstants.description: 'Description',
    StringConstants.reversedMeaning: 'Reversed Meaning',
    StringConstants.uprightMeaning: 'Upright Meaning',
    StringConstants.keywords: 'Keywords',
    StringConstants.nextCard: 'Next Card →',
    StringConstants.viewFullReading: 'View Full Reading ✨',
    StringConstants.completeReading: '✨ Complete Reading',
    StringConstants.remainingTokens: 'Remaining Tokens',
    StringConstants.fullInterpretation: '🔮 Full Interpretation',
    StringConstants.yourCards: 'Your Cards',
    StringConstants.done: 'Done ✨',

    // ── Katrina Fortune Screen ───────────────────────────────
    StringConstants.katrinaFortune: 'Katrina Fortune',
    StringConstants.gazeIntoCrystalBall: 'Gaze into Katrina\'s\ncrystal ball',
    StringConstants.selectKatrinaCards:
        'Select @count cards that call to your intuition',
    StringConstants.cardsShuffledKatrina:
        'Cards shuffled! Select @count cards.',
    StringConstants.selectKatrinaCardsCount: 'Select @count cards to continue',
    StringConstants.revealYourFortune: 'Reveal Your Fortune ✨',
    StringConstants.whatWouldKatrinaReveal:
        'What would you like Katrina to reveal?',
    StringConstants.tapCardToReveal: 'Tap card to reveal',

    // ── Katrina Complete Profile Message ───────────────────────────────
    StringConstants.completeProfileKatrina:
        'Please complete your profile before requesting a katina reading. Add your date of birth so we can provide an accurate reading.',

    // ── Katrina Reading Result ───────────────────────────────
    StringConstants.yourKatrinaReading: '✨ Your Katrina Reading',
    StringConstants.remainingTokensSymbol: '🪙 Remaining Tokens:',
    StringConstants.fullInterpretationBook: '📖 Full Interpretation',
    StringConstants.yourCardsCard: '🃏 Your Cards',
    StringConstants.meaning: 'Meaning',

    // ── Dreams Screen ───────────────────────────────
    StringConstants.dreamInterpretation: 'Dream Interpretation',
    StringConstants.whatDidYouDreamAbout: 'What did you dream about?',
    StringConstants.dreamDescriptionSubtitle:
        'Describe your dream and unlock its hidden meaning\nthrough mystical AI interpretation',
    StringConstants.yourDream: 'Your Dream',
    StringConstants.words: 'words',
    StringConstants.dreamPlaceholder:
        'I was flying over a city at night, the buildings were glowing and I felt completely free...',
    StringConstants.yourDreamIsPrivate: 'Your dream is private and secure',
    StringConstants.interpretMyDream: 'Interpret My Dream',
    StringConstants.readingYourDream: 'Reading your dream...',

    // ── Tips ───────────────────────────────
    StringConstants.tipsForBetterInterpretation:
        'TIPS FOR BETTER INTERPRETATION',
    StringConstants.beSpecific: 'Be specific',
    StringConstants.beSpecificDesc:
        'Mention feelings, colors, people & locations',
    StringConstants.includeEmotions: 'Include emotions',
    StringConstants.includeEmotionsDesc: 'Describe how the dream made you feel',
    StringConstants.noteKeySymbols: 'Note key symbols',
    StringConstants.noteKeySymbolsDesc:
        'Animals, objects & settings all carry meaning',

    // ── Result ───────────────────────────────
    StringConstants.yourDreamInterpretation: 'Your Dream Interpretation',
    StringConstants.tokensRemaining: 'tokens remaining',
    StringConstants.newDream: 'New Dream',
    StringConstants.share: 'Share',

    // ── Loading Phases ───────────────────────────────
    StringConstants.preparingMysticChamber: 'Preparing the mystic chamber...',
    StringConstants.consultingDreamOracle: 'Consulting the dream oracle...',
    StringConstants.weavingInterpretation: 'Weaving your interpretation...',
    StringConstants.almostReady: 'Almost ready...',
    StringConstants.universeDecoding:
        'The universe is decoding the symbols\nand patterns hidden in your dream',
    StringConstants.analyzingDreamSymbols: '✦  Analyzing dream symbols',
    StringConstants.connectingSpiritualPatterns:
        '✦  Connecting spiritual patterns',
    StringConstants.craftingInterpretation: '✦  Crafting your interpretation',

    // ── Validation Messages ───────────────────────────────
    StringConstants.dreamRequired: 'Dream Required',
    StringConstants.describeDreamFirst:
        'Please describe your dream before continuing',
    StringConstants.moreDetailNeeded: 'More Detail Needed',
    StringConstants.describeInMoreDetail:
        'Please describe your dream in more detail (at least 5 words)',

    // ── Error Messages ───────────────────────────────
    StringConstants.userNotAuthenticated:
        'User not authenticated. Please login again.',
    StringConstants.pleaseLoginAgain: 'Please log in again.',
    StringConstants.sessionExpired: 'Session expired. Please log in again.',
    StringConstants.sessionExpiredLoginAgain:
        'Session expired. Please log in again.',
    StringConstants.completeProfileBeforeDream:
        'Please complete your profile before requesting a reading.',
    StringConstants.requestTimedOut:
        'Request timed out. Please check your connection.',
    StringConstants.checkConnection: 'Please check your connection.',
    StringConstants.connectionError: 'Connection error. Please try again.',
    StringConstants.connectionErrorTryAgain:
        'Connection error. Please try again.',
    StringConstants.unableToInterpretDream: 'Unable to interpret your dream.',
    StringConstants.serverError: 'Server error',

    // ── Complete Profile Dream Message ───────────────────────────────
    StringConstants.completeProfileDreamMessage:
        'Please complete your profile before requesting a Dream interpretation. \nAdd your date of birth so we can provide an accurate reading.',

    // ── Update Profile Screen ───────────────────────────────
    StringConstants.updateProfileTitle: 'Update Profile',
    StringConstants.fullName: 'Full Name',
    StringConstants.enterYourFullName: 'Enter your full name',
    StringConstants.dateOfBirth: 'Date of Birth',
    StringConstants.selectDateOfBirth: 'DD/MM/YYYY',
    StringConstants.autoGeneratedFromDob:
        'Auto-generated from your date of birth',
    StringConstants.autoLabel: 'Auto ✨',
    StringConstants.relationshipStatus: 'Relationship Status',
    StringConstants.saveChanges: 'Save Changes',

    // ── Zodiac Info ───────────────────────────────
    StringConstants.selectDobForZodiac:
        'Select your date of birth and we\'ll automatically determine your zodiac sign!',

    // ── Gender Options ───────────────────────────────
    StringConstants.genderMale: 'Male',
    StringConstants.genderFemale: 'Female',
    StringConstants.genderOther: 'Other',

    // ── Relationship Options ───────────────────────────────
    StringConstants.single: 'Single',
    StringConstants.inRelationship: 'In a Relationship',
    StringConstants.married: 'Married',
    StringConstants.divorced: 'Divorced',
    StringConstants.widowed: 'Widowed',
    StringConstants.itsComplicated: 'It\'s Complicated',

    // ── Image Picker ───────────────────────────────
    StringConstants.photoLibrary: 'Photo Library',
    StringConstants.cameraOption: 'Camera',
    StringConstants.failedToPickImage: 'Failed to pick image',

    // ── Validation Messages ───────────────────────────────
    StringConstants.nameIsRequired: 'Name is required',
    StringConstants.required: 'Required',
    StringConstants.pleaseSelectDob: 'Please select your date of birth.',

    // ── Success & Error Messages ───────────────────────────────
    StringConstants.profileUpdated: 'Profile Updated!',
    StringConstants.profileUpdatedSuccess:
        'Your profile has been updated successfully.',
    StringConstants.updateFailed: 'Update Failed',
    StringConstants.uploadWarning: 'Upload Warning',
    StringConstants.profilePictureNotUploaded:
        'Profile picture could not be uploaded.',

    // ── Zodiac Signs ───────────────────────────────
    StringConstants.aries: 'Aries',
    StringConstants.taurus: 'Taurus',
    StringConstants.gemini: 'Gemini',
    StringConstants.cancer: 'Cancer',
    StringConstants.leo: 'Leo',
    StringConstants.virgo: 'Virgo',
    StringConstants.libra: 'Libra',
    StringConstants.scorpio: 'Scorpio',
    StringConstants.sagittarius: 'Sagittarius',
    StringConstants.capricorn: 'Capricorn',
    StringConstants.aquarius: 'Aquarius',
    StringConstants.pisces: 'Pisces',

    // ── Help Center Screen ───────────────────────────────
    StringConstants.helpCenter: 'Help Center',
    StringConstants.contactUs: 'Contact Us',
    StringConstants.getInTouch: 'Get in Touch',
    StringConstants.getInTouchDescription:
        'If you have any inquiries get in touch with us\nWe\'ll be happy to help you.',
    StringConstants.previousMessages: 'Previous Messages',
    StringConstants.total: 'total',
    StringConstants.noMessagesYet: 'No messages yet',

    // ── Contact Bottom Sheet ───────────────────────────────
    StringConstants.contactSupport: 'Contact Support',
    StringConstants.contactSupportDescription:
        'Fill in the details and we\'ll get back to you shortly.',
    StringConstants.subject: 'Subject',
    StringConstants.enterSubject: 'Enter subject',
    StringConstants.message: 'Message',
    StringConstants.describeYourIssue: 'Describe your issue...',
    StringConstants.submit: 'Submit',

    // ── Validation Messages ───────────────────────────────
    StringConstants.pleaseEnterSubject: 'Please enter a subject',
    StringConstants.pleaseEnterMessage: 'Please enter a message',

    // ── Language Screen ───────────────────────────────
    StringConstants.selectLanguage: 'Select Language',
    StringConstants.searchLanguages: 'Search Languages',
    StringConstants.allLanguages: 'All Languages',
    StringConstants.noLanguageFound: 'No language found',
    StringConstants.continueBtn: 'Continue',

    // ── Notifications ─────────────────────────────────────
    StringConstants.notifications: 'Notifications',
    StringConstants.noNotificationsYet: 'No Notifications Yet',
    StringConstants.noNotificationsSubtitle:
        "When you get notifications, they'll show up here.",
    StringConstants.notificationsDisabled: 'Notifications Disabled',
    StringConstants.notificationsDisabledSub:
        'You have disabled notifications in settings.',
    StringConstants.failedToFetch: 'Failed to fetch notifications',
    StringConstants.goBack: 'Go Back',
    StringConstants.unreadOnly: 'Unread Only',
    StringConstants.markAllRead: 'Mark all as read',
    StringConstants.markAsRead: 'Mark as read',
    StringConstants.deleteNotification: 'Delete Notification',
    StringConstants.deleteNotificationConfirm:
        'Are you sure you want to delete this notification?',
    StringConstants.deleteAllNotifications: 'Delete All',
    StringConstants.deleteAllNotificationsConfirm:
        'Are you sure you want to delete all notifications?',

    StringConstants.confirm: 'Confirm',
    StringConstants.delete: 'Delete',

    // ── Success & Error Messages ───────────────────────────────
    StringConstants.supportRequestSuccess:
        'Support request submitted successfully',

    // ── Coffee Ritual Screen ───────────────────────────────
    StringConstants.coffeeRitual: 'Coffee Ritual',
    StringConstants.gentlySwirlCup: 'Gently swirl the cup and\ntap to continue',
    StringConstants.analyzingCosmicPatterns: 'Analyzing cosmic patterns',
    StringConstants.readingMysticalSigns: 'Reading the mystical signs',
    StringConstants.revealingYourDestiny: 'Revealing your destiny',
    StringConstants.completeYourProfile: 'Complete Your Profile',
    StringConstants.completeProfileCoffeeReadingMessage:
        'Please complete your profile before requesting a coffee reading. Add your date of birth so we can provide an accurate reading.',
    StringConstants.updateProfile: 'Update Profile',
    StringConstants.maybeLater: 'Maybe Later',
    StringConstants.videoInitTimeout: 'Video initialization timeout',
    StringConstants.general: 'general',

    // ── Fortune Screen ───────────────────────────────
    StringConstants.coffeeReading: 'Coffee Reading',
    StringConstants.yourReading: 'Your Reading',
    StringConstants.symbolsDetected: 'Symbols Detected',
    StringConstants.getAnotherReading: 'Get Another Reading',
    StringConstants.save: 'Save',
    StringConstants.learnMore: 'Learn More',
    StringConstants.saved: 'Saved',
    StringConstants.yourReadingHasBeenSaved: 'Your reading has been saved',
    StringConstants.openingDetailedInfo: 'Opening detailed information...',
    StringConstants.couldNotLoadReading:
        'Could not load your reading. Please try again.',

    // ── Reading Categories ───────────────────────────────
    StringConstants.loveReading: '❤️ Love Reading',
    StringConstants.careerReading: '💼 Career Reading',
    StringConstants.moneyReading: '💰 Money Reading',
    StringConstants.generalReading: '🔮 General Reading',
    StringConstants.love: 'Love',
    StringConstants.career: 'Career',
    StringConstants.money: 'Money',
    StringConstants.healthReading: '🏥 Health Reading',
    StringConstants.health: 'Health',
    StringConstants.familyReading: '👨‍👩‍👧‍👦 Family Reading',
    StringConstants.family: 'Family',

    'accountBlocked': 'Account Blocked',
    'accountBlockedMessage':
        'Your account has been blocked. Please contact our support team for assistance.',
    'contactSupport': 'Contact Support',
    'logoutAndExit': 'Logout & Exit',
    'emailCopied': 'Email Copied',
    'emailCopiedMessage':
        'Support email copied to clipboard. Please send us an email.',

    'deleteAccount':         'Delete Account',
    'deleteAccountWarning':  'This action is permanent and cannot be undone. All your data, readings, and tokens will be permanently removed.',
    'enterYourPassword':     'Enter your password to confirm',
    'passwordRequired':      'Password is required',
    'accountDeleted':        'Account Deleted',
    'accountDeletedMessage': 'Your account has been successfully deleted.',
    'deleteAccountFailed':   'Failed to delete account. Please try again.',

    // Category Names
    'tarotReading': 'Tarot Reading',
    'coffeeReading': 'Coffee Reading',
    'katinaFortune': 'Katina Fortune',
    'dreamInterpretation': 'Dream Interpretation',

    // Category Subtitles
    'tarotSubtitle': 'Draw 6 cards for guidance',
    'coffeeSubtitle': 'Upload your coffee cup',
    'katinaSubtitle': 'Crystal ball insights',
    'dreamSubtitle': 'Understand your dreams',

    // Category Descriptions
    'tarotDescription':
        'Receive divine guidance through the ancient art of tarot. Six cards are drawn in a Celtic Cross spread to reveal your past, present, and future.',
    'coffeeDescription':
        'Ancient Turkish coffee cup fortune telling. Upload a photo of your coffee cup and Madame Katina will read the symbols left by the grounds.',
    'katinaDescription':
        'Gaze into Madame Katina\'s mystical crystal ball. Five sacred cards are revealed to divine your past, present, and future.',
    'dreamDescription':
        'Unlock the hidden messages in your dreams. Madame Katina combines ancient mysticism with deep psychological insight to interpret your dream symbols.',

    // Category Labels
    'freeDailyReading': '1 free reading daily',
    'tokensRequired': '{count} tokens',

    // Notifications
    'notifications': 'Notifications',
    'noNotifications': 'No notifications yet',

    // Profile
    'profile': 'Profile',
    'updateProfile': 'Update Profile',
    'settings': 'Settings',

    // Errors
    'somethingWentWrong': 'Something went wrong',
    'networkError': 'Network error. Please check your connection.',
    'sessionExpired': 'Session expired. Please login again.',

    StringConstants.privacyPolicyEN: '''
Privacy Policy – Hocus-Pocus

This Privacy Policy describes Our policies and procedures on the collection, use, and disclosure of Your information when You use the Service and explains Your privacy rights.

By using Hocus-Pocus, You agree to the collection and use of information in accordance with this Privacy Policy.

1. Information We Collect
We may collect the following types of data:
- Personal Information (Email address for authentication)
- Usage Data (App interactions, feature usage)
- Device Information (Device type, OS version)

2. How We Use Your Data
We use Your data to:
- Provide and maintain the Service
- Improve user experience
- Manage Your account
- Monitor usage and performance

3. AI-Generated Content
All fortune readings are generated by AI and are for entertainment and self-reflection purposes only. We do not provide professional advice (medical, legal, financial).

4. Data Sharing
We do not sell or share Your personal data with third parties, except:
- To comply with legal obligations
- To protect app security and users

5. Data Security
We take reasonable steps to protect Your personal data, but no method of transmission over the Internet is 100% secure.

6. Your Rights
You have the right to:
- Access Your data
- Request deletion of Your data
- Stop using the Service at any time

7. Cookies and Tracking
We may use analytics tools to improve the app experience.

8. Children's Privacy
Our Service is not intended for users under the age of 13.

9. Changes to This Policy
We may update this Privacy Policy from time to time. Changes will be posted within the app.

10. Contact Us
If You have any questions, please contact us at:
support@hocuspocus.app
''',
  };

  static final Map<String, String> _trTr = {
    // ── General ───────────────────────────────
    StringConstants.history: 'Geçmiş',
    StringConstants.skip: 'Geç',
    StringConstants.yes: 'Evet',
    StringConstants.no: 'Hayır',
    StringConstants.wouldYouLikeToLogout: 'Çıkış yapmak istiyor musunuz?',
    StringConstants.logOut: 'Çıkış Yap',
    StringConstants.logout: 'Çıkış Yap',
    StringConstants.home: 'Ana Sayfa',
    StringConstants.selectImage: 'Resim Seç',
    StringConstants.chooseImageFromTheOptionsBelow:
        'Aşağıdaki seçeneklerden bir resim seçin',
    StringConstants.gallery: 'Galeri',
    StringConstants.camera: 'Kamera',
    StringConstants.notifications: 'Bildirimler',
    StringConstants.setting: 'Ayarlar',
    StringConstants.tokens: 'Jetonlar',
    StringConstants.language: 'Dil',
    StringConstants.mysticalAmbienceguage: 'Mistik Atmosfer',
    StringConstants.english: 'İngilizce',
    StringConstants.turkish: 'Türkçe',
    StringConstants.hindi: 'Hintçe',
    StringConstants.generalNotification: 'Genel Bildirim',
    StringConstants.sound: 'Ses',
    StringConstants.vibrate: 'Titreşim',
    StringConstants.appUpdates: 'Uygulama Güncellemeleri',
    'turkish': 'Türkçe',

    // ── Home Screen ───────────────────────────
    StringConstants.noCategoriesAvailable: 'Kategori mevcut değil',
    StringConstants.insufficientTokens: 'Yetersiz Jeton',
    StringConstants.youNeedTokensToAccess:
        '{name} özelliğine erişmek için {cost} jetona ihtiyacınız var',
    StringConstants.error: 'Hata',
    StringConstants.failedToLoadHomeData:
        'Ana sayfa verileri yüklenemedi. Yenilemek için aşağı çekin.',
    StringConstants.user: 'Kullanıcı',

    // ── History Screen ────────────────────────
    StringConstants.failedToLoadHistory: 'Geçmiş yüklenemedi',
    StringConstants.retry: 'Tekrar Dene',
    StringConstants.noReadingsFound: 'Okuma bulunamadı',
    StringConstants.startNewReadingToSeeItHere:
        'Burada görmek için yeni bir okuma başlatın.',
    StringConstants.today: 'BUGÜN',
    StringConstants.yesterday: 'DÜN',
    StringConstants.earlier: 'DAHA ÖNCE',

    // ── History Filters (API keys stay English) ───────────────────────
    StringConstants.filterAll: 'All',
    StringConstants.filterTarot: 'Tarot',
    StringConstants.filterCoffee: 'Coffee',
    StringConstants.filterKatina: 'Katina',
    StringConstants.filterDream: 'Dream',

    // ── Tokens Screen ─────────────────────────
    StringConstants.tokensSubtitle:
        'Jetonlar, yapay zeka kehanet okumalarının kilidini açar ✨',
    StringConstants.availableTokens: 'Mevcut Jetonlar',
    StringConstants.validUntil: 'Geçerlilik tarihi',
    StringConstants.earnTokens: 'Jeton Kazan',
    StringConstants.buyTokens: 'Jeton Satın Al',
    StringConstants.watchAd: 'Reklam İzle',
    StringConstants.getFreeTokens: '+10 Jeton Ücretsiz Al',
    StringConstants.loadingAd: 'Reklam Yükleniyor...',
    StringConstants.showingAd: 'Reklam Gösteriliyor...',
    StringConstants.watchNow: 'Şimdi İzle',
    StringConstants.mostPopular: '⭐ En Popüler',
    StringConstants.tokensSuffix: 'Jeton',
    StringConstants.readingsSuffix: 'okuma',
    StringConstants.paymentSuccessful: '🎉 Ödeme Başarılı!',
    StringConstants.tokensAddedSuffix: 'Jeton Eklendi',
    StringConstants.startReading: 'Okumaya Başla ✨',
    StringConstants.paymentProcessing: 'Ödeme İşleniyor',
    StringConstants.paymentPendingMsg:
        'Ödemeniz işleniyor. {name} için jetonlar kısa süre içinde hesabınıza yüklenecektir.',
    StringConstants.gotIt: 'Anladım',

    // ── Tokens Screen — Snackbars ─────────────
    StringConstants.adLoadingTitle: 'Reklam Yükleniyor',
    StringConstants.adStillLoadingMsg:
        'Reklam hâlâ yükleniyor. Lütfen bir süre sonra tekrar deneyin.',
    StringConstants.tokensEarnedTitle: '🎉 Jeton Kazanıldı!',
    StringConstants.couldNotProcessReward:
        'Ödül işlenemedi. Lütfen destek ile iletişime geçin.',
    StringConstants.networkErrorTokens:
        'Ağ hatası. Jetonlarınız kısa süre içinde yüklenecektir.',
    StringConstants.couldNotShowAd:
        'Reklam gösterilemedi. Lütfen tekrar deneyin.',
    StringConstants.failedToLoadPackages:
        'Jeton paketleri yüklenemedi. Lütfen tekrar deneyin.',
    StringConstants.failedToCreatePayment:
        'Ödeme oluşturulamadı. Lütfen tekrar deneyin.',
    StringConstants.somethingWentWrong:
        'Bir şeyler yanlış gitti. Lütfen tekrar deneyin.',

    // ── Settings Screen ───────────────────────
    StringConstants.settingsTitle: 'Ayarlar',
    StringConstants.userNameFallback: 'Kullanıcı Adı',
    StringConstants.usernameFallback: '@kullanıcı',
    StringConstants.privacyPolicy: 'Gizlilik Politikası',
    StringConstants.helpCenter: 'Yardım Merkezi',
    StringConstants.areYouSureLogout:
        'Çıkış yapmak istediğinizden emin misiniz?',
    StringConstants.cancel: 'İptal',
    StringConstants.failedToLogout: 'Çıkış yapılamadı. Lütfen tekrar deneyin.',

    // ── Login Screen ───────────────────────────────
    StringConstants.login: 'Giriş Yap',
    StringConstants.alreadyHaveAccount: 'Zaten hesabınız var mı? Giriş yapın',
    StringConstants.email: 'E-posta',
    StringConstants.emailHint: 'ornek@gmail.com',
    StringConstants.password: 'Şifre',
    StringConstants.passwordHint: '••••••••',
    StringConstants.forgotPassword: 'Şifremi Unuttum?',
    StringConstants.rememberMe: 'Beni Hatırla',
    StringConstants.or: 'VEYA',
    StringConstants.dontHaveAccount: 'Hesabınız yok mu? ',
    StringConstants.signUp: 'Kayıt Ol',

    // ── Validation Messages ───────────────────────────────
    StringConstants.pleaseEnterEmail: 'Lütfen e-posta adresinizi girin',
    StringConstants.pleaseEnterValidEmail:
        'Lütfen geçerli bir e-posta adresi girin',
    StringConstants.pleaseEnterPassword: 'Lütfen şifrenizi girin',
    StringConstants.passwordMinLength: 'Şifre en az 6 karakter olmalıdır',

    // ── Success & Error Messages ───────────────────────────────
    StringConstants.welcomeBack: 'Tekrar Hoş Geldiniz!',
    StringConstants.loginSuccessful: 'Giriş başarılı.',
    StringConstants.loginFailed: 'Giriş Başarısız',
    StringConstants.invalidCredentials:
        'Geçersiz kimlik bilgileri. Lütfen tekrar deneyin.',

    // ── Agree Terms ───────────────────────────
    StringConstants.agreeTermsTitle: 'Kozmik ',
    StringConstants.agreeTermsTitleHighlight: 'Küçük Yazı',
    StringConstants.agreeTermsDescription:
        'Yapay zeka destekli mistik yolculuğumuza hoş geldiniz. Dijital yıldızlara bakmadan önce lütfen aşağıdakileri okuyup anlayın',
    StringConstants.agreeTermsEntertainmentTitle: 'Yalnızca Eğlence:',
    StringConstants.agreeTermsEntertainmentDesc:
        'Bu deneyim yalnızca eğlence amaçlı tasarlanmıştır. Mistik algoritmalarımız, desenlere ve sembollere dayalı tarot ve kahve falı okumaları sağlar.',
    StringConstants.agreeTermsAdviceTitle: 'Profesyonel Tavsiye Değildir:',
    StringConstants.agreeTermsAdviceDesc:
        'Yorumlar; profesyonel, hukuki, tıbbi veya finansal tavsiye niteliği taşımaz. Doğruluk veya sonuçları garanti etmiyoruz.',
    StringConstants.agreeTermsReadFull: 'Tam Hizmet Şartlarını Oku',
    StringConstants.agreeTermsCheckboxLabel:
        'Şartları anlıyor ve kabul ediyorum',
    StringConstants.agreeTermsGetStarted: 'Başla',
    StringConstants.agreeTermsSnackRequired: 'Gerekli',
    StringConstants.agreeTermsSnackRequiredMsg:
        'Devam etmek için şartları kabul etmelisiniz',
    StringConstants.agreeTermsSnackTerms: 'Hizmet Şartları',
    StringConstants.agreeTermsSnackTermsMsg: 'Tam şartlar açılıyor...',

    // ── SignUp Screen ───────────────────────────────
    StringConstants.createAccount: 'Hesap Oluştur',
    StringConstants.signUpSubtitle:
        'Kaydolun ve hedeflerinize doğru ilk adımı atın.',
    StringConstants.name: 'İsim',
    StringConstants.nameHint: 'İsim',
    StringConstants.phoneNumber: 'Telefon Numarası',
    StringConstants.phoneNumberHint: 'Telefon Numarası',
    StringConstants.gender: 'Cinsiyet',
    StringConstants.male: 'Erkek',
    StringConstants.female: 'Kadın',
    StringConstants.other: 'Diğer',
    StringConstants.iAgreeToThe: 'WOT ',
    StringConstants.termsOfService: 'Hizmet Şartları',
    StringConstants.and: ' ve\n',
    StringConstants.privacyPolicy: 'Gizlilik Politikası',
    StringConstants.alreadyHaveAccountLogin: 'Zaten hesabınız var mı? ',

    // ── SignUp Validation Messages ───────────────────────────────
    StringConstants.pleaseEnterName: 'Lütfen adınızı girin',
    StringConstants.nameMinLength: 'İsim en az 2 karakter olmalıdır',
    StringConstants.pleaseEnterPhone: 'Lütfen telefon numaranızı girin',
    StringConstants.pleaseEnterValidPhone:
        'Lütfen geçerli bir telefon numarası girin',
    StringConstants.passwordMinLength8: 'Şifre en az 8 karakter olmalıdır',

    // ── SignUp Success & Error Messages ───────────────────────────────
    StringConstants.termsRequired: 'Şartlar Gerekli',
    StringConstants.pleaseAgreeTerms:
        'Lütfen Hizmet Şartları ve Gizlilik Politikasını kabul edin',
    StringConstants.signupSuccessful: 'Kayıt başarılı!',
    StringConstants.signupFailed: 'Kayıt Başarısız',
    StringConstants.somethingWentWrong:
        'Bir şeyler ters gitti. Lütfen tekrar deneyin.',

    // ── Verify Account Screen ───────────────────────────────
    StringConstants.verifyAccount: 'Hesabı Doğrula',
    StringConstants.verifyAccountSubtitle:
        'Doğrulamak için e-postanıza gönderilen kodu girin',
    StringConstants.didntReceiveCode: 'Kod almadınız mı? ',
    StringConstants.resendNow: 'Şimdi Tekrar Gönder',
    StringConstants.send: 'Gönder',
    StringConstants.verify: 'Doğrula',

    // ── Verify Account Validation Messages ───────────────────────────────
    StringConstants.invalidOtp: 'Geçersiz OTP',
    StringConstants.pleaseEnterCompleteOtp: 'Lütfen tam OTP kodunu girin.',

    // ── Password Reset Screen ───────────────────────────────
    StringConstants.passwordReset: 'Şifre Sıfırlama',
    StringConstants.passwordResetSubtitle:
        'Şifrenizi sıfırlamak için lütfen e-postanızı girin',

    // ── Password Reset Success & Error Messages ───────────────────────────────
    StringConstants.otpSentToEmail: 'OTP e-postanıza gönderildi.',
    StringConstants.requestFailed: 'İstek Başarısız',

    // ── Verify Account Success & Error Messages ───────────────────────────────
    StringConstants.verified: 'Doğrulandı!',
    StringConstants.accountVerifiedSuccessfully: 'Hesap başarıyla doğrulandı.',
    StringConstants.verificationFailed: 'Doğrulama Başarısız',
    StringConstants.invalidOtpTryAgain: 'Geçersiz OTP. Lütfen tekrar deneyin.',
    StringConstants.otpVerified: 'OTP Doğrulandı!',
    StringConstants.otpVerifiedMessage: 'OTP doğrulandı.',
    StringConstants.emailNotFound: 'E-posta Bulunamadı',
    StringConstants.emailNotFoundMessage:
        'E-posta bulunamadı. Lütfen geri dönüp tekrar deneyin.',
    StringConstants.otpSent: 'OTP Gönderildi',
    StringConstants.newOtpSentTo: 'Yeni bir OTP gönderildi:',

    // ── Create New Password Screen ───────────────────────────────
    StringConstants.createPassword: 'Şifre Oluştur',
    StringConstants.createPasswordSubtitle:
        'Hesabınızı güvence altına almak için güçlü bir şifre belirleyin',
    StringConstants.newPassword: 'Yeni Şifre',
    StringConstants.confirmPassword: 'Şifreyi Onayla',

    // ── Create New Password Validation Messages ───────────────────────────────
    StringConstants.pleaseConfirmPassword: 'Lütfen şifrenizi onaylayın',
    StringConstants.passwordsDoNotMatch: 'Şifreler eşleşmiyor',

    // ── Create New Password Success & Error Messages ───────────────────────────────
    StringConstants.mismatch: 'Uyumsuzluk',
    StringConstants.emailNotFoundRestart:
        'E-posta bulunamadı. Lütfen işlemi yeniden başlatın.',
    StringConstants.passwordUpdated: 'Şifre Güncellendi!',
    StringConstants.passwordUpdatedSuccessfully:
        'Şifreniz başarıyla güncellendi.',
    StringConstants.updateFailed: 'Güncelleme Başarısız',

    // ── Reading Focus Screen ───────────────────────────────
    StringConstants.readingFocusTitle:
        'Bu okumanın neye\nodaklanmasını istersiniz?',
    StringConstants.chooseYourPath: 'Yolunuzu Seçin',
    StringConstants.uploadCoffeeCupPhotos: 'Kahve Fincanı Fotoğrafları Yükle',
    StringConstants.tapSlotToAddPhoto:
        'Fotoğraf eklemek için bir alana dokunun. Değiştirmek için tekrar dokunun.',
    StringConstants.continueText: 'Devam Et',
    StringConstants.add: 'Ekle',

    // ── Category Names ───────────────────────────────
    StringConstants.love: 'Aşk',
    StringConstants.loveSubtitle: 'İlişkiler, duygular,\nbağlantılar',
    StringConstants.career: 'Kariyer',
    StringConstants.careerSubtitle: 'İş, gelişim, yön',
    StringConstants.money: 'Para',
    StringConstants.moneySubtitle: 'Finans, istikrar,\nbolluk',
    StringConstants.general: 'Genel',
    StringConstants.generalSubtitle: 'Genel rehberlik',

    // ── Photo Picker ───────────────────────────────
    StringConstants.choosePhotoSource: 'Fotoğraf Kaynağı Seçin',
    StringConstants.camera: 'Kamera',
    StringConstants.gallery: 'Galeri',
    StringConstants.cancel: 'İptal',

    // ── Permissions ───────────────────────────────
    StringConstants.photoLibrary: 'Fotoğraf Kütüphanesi',
    StringConstants.permissionRequired: 'İzin Gerekli',
    StringConstants.enablePermissionInSettings:
        'Fotoğraf yüklemek için lütfen cihaz ayarlarından erişimi etkinleştirin.',
    StringConstants.openSettings: 'Ayarları Aç',
    StringConstants.cameraPermissionDenied: 'Kamera izni reddedildi.',
    StringConstants.galleryPermissionDenied: 'Galeri izni reddedildi.',

    // ── Reading Focus Error Messages ───────────────────────────────
    StringConstants.couldNotTakePhoto: 'Fotoğraf çekilemedi',
    StringConstants.couldNotPickPhoto: 'Fotoğraf seçilemedi',
    StringConstants.selectionRequired: 'Lütfen tam olarak 6 kart seçin',
    StringConstants.pleaseSelectCategory:
        'Devam etmek için lütfen bir kategori seçin',
    StringConstants.imagesRequired: 'Fotoğraflar Gerekli',
    StringConstants.pleaseUploadAtLeastOnePhoto:
        'Lütfen en az bir kahve fincanı fotoğrafı yükleyin',

    // ── Tarot Fortune Screen ───────────────────────────────
    StringConstants.tarotFortune: 'Tarot Falı',
    StringConstants.focusYourEnergy: 'Enerjinizi odaklayın\nve bir kart çekin',
    StringConstants.selectUpToCards:
        'Sezgilerinize hitap eden @count karta kadar seçin',
    StringConstants.cardsAreShuffled:
        'Kartlar karıştırıldı! @count karta kadar seçmek için herhangi bir karta dokunun.',
    StringConstants.shuffle: '↺ Karıştır',
    StringConstants.selected: 'seçildi',
    StringConstants.clearAll: 'Tümünü temizle',
    StringConstants.loadingCards: 'Kartlar yükleniyor...',
    StringConstants.noCardsAvailable: 'Kart mevcut değil',
    StringConstants.retry: 'Tekrar Dene',
    StringConstants.shufflingCards: 'Kartlar karıştırılıyor...',
    StringConstants.focusYourEnergyShort: 'Enerjinizi odaklayın',
    StringConstants.selectCardsToContinue: 'Devam etmek için kart seçin',
    StringConstants.revealCards: '@count Kart@plural Göster ✨',
    StringConstants.gettingYourReading: 'Okuma alınıyor...',
    StringConstants.selectedBadge: '✓ Seçildi',

    // ── Tarot Selection Messages ───────────────────────────────
    StringConstants.maximumReached: 'Maksimuma Ulaşıldı',
    StringConstants.canOnlySelectCards: 'Sadece @count kart seçebilirsiniz',
    StringConstants.pleaseSelectAtLeastOneCard:
        'Devam etmek için en az 1 kart seçin',

    // ── Complete Profile Dialog ───────────────────────────────
    StringConstants.completeYourProfile: 'Profilinizi Tamamlayın',
    StringConstants.completeProfileMessage:
        'Tarot okuması istemeden önce lütfen profilinizi tamamlayın. Doğru bir okuma sağlayabilmemiz için doğum tarihinizi ekleyin.',
    StringConstants.updateProfile: 'Profili Güncelle',
    StringConstants.maybeLater: 'Belki Daha Sonra',

    // ── Ask Question Dialog ───────────────────────────────
    StringConstants.askYourQuestion: 'Sorunuzu Sorun',
    StringConstants.whatWouldCardsReveal:
        'Kartların size ne göstermesini istersiniz?',
    StringConstants.typeYourQuestionHere: 'Sorunuzu buraya yazın...',
    StringConstants.reveal: 'Göster ✨',
    StringConstants.questionRequired: 'Soru Gerekli',
    StringConstants.pleaseEnterYourQuestion: 'Lütfen sorunuzu girin',
    StringConstants.failedToGetReading:
        'Okuma alınamadı. Lütfen tekrar deneyin.',

    // ── Tarot Reading Result ───────────────────────────────
    StringConstants.noCards: 'Kart yok',
    StringConstants.cardOf: 'Kart',
    StringConstants.ofText: '/',
    StringConstants.tapToReveal: 'Görmek için Dokun',
    StringConstants.reversed: 'Ters',
    StringConstants.position: 'Pozisyon',
    StringConstants.description: 'Açıklama',
    StringConstants.reversedMeaning: 'Ters Anlam',
    StringConstants.uprightMeaning: 'Düz Anlam',
    StringConstants.keywords: 'Anahtar Kelimeler',
    StringConstants.nextCard: 'Sonraki Kart →',
    StringConstants.viewFullReading: 'Tam Okumayı Gör ✨',
    StringConstants.completeReading: '✨ Tam Okuma',
    StringConstants.remainingTokens: 'Kalan Jeton',
    StringConstants.fullInterpretation: '🔮 Tam Yorum',
    StringConstants.yourCards: 'Kartlarınız',
    StringConstants.done: 'Bitti ✨',

    // ── Katrina Fortune Screen ───────────────────────────────
    StringConstants.katrinaFortune: 'Katrina Falı',
    StringConstants.gazeIntoCrystalBall: 'Katrina\'nın\nkristal küresine bakın',
    StringConstants.selectKatrinaCards:
        'Sezgilerinize hitap eden @count kart seçin',
    StringConstants.cardsShuffledKatrina:
        'Kartlar karıştırıldı! @count kart seçin.',
    StringConstants.selectKatrinaCardsCount:
        'Devam etmek için @count kart seçin',
    StringConstants.revealYourFortune: 'Kaderinizi Ortaya Çıkarın ✨',
    StringConstants.whatWouldKatrinaReveal:
        'Katrina\'nın size ne göstermesini istersiniz?',
    StringConstants.tapCardToReveal: 'Görmek için karta dokunun',

    // ── Katrina Complete Profile Message ───────────────────────────────
    StringConstants.completeProfileKatrina:
        'Katrina okuması istemeden önce lütfen profilinizi tamamlayın. Doğru bir okuma sağlayabilmemiz için doğum tarihinizi ekleyin.',

    // ── Katrina Reading Result ───────────────────────────────
    StringConstants.yourKatrinaReading: '✨ Katrina Okumanız',
    StringConstants.remainingTokensSymbol: '🪙 Kalan Jeton:',
    StringConstants.fullInterpretationBook: '📖 Tam Yorum',
    StringConstants.yourCardsCard: '🃏 Kartlarınız',
    StringConstants.meaning: 'Anlam',

    // ── Dreams Screen ───────────────────────────────
    StringConstants.dreamInterpretation: 'Rüya Yorumu',
    StringConstants.whatDidYouDreamAbout: 'Ne rüya gördünüz?',
    StringConstants.dreamDescriptionSubtitle:
        'Rüyanızı tanımlayın ve gizli anlamını\nmistik yapay zeka yorumu ile keşfedin',
    StringConstants.yourDream: 'Rüyanız',
    StringConstants.words: 'kelime',
    StringConstants.dreamPlaceholder:
        'Gece bir şehrin üzerinde uçuyordum, binalar parlıyordu ve kendimi tamamen özgür hissediyordum...',
    StringConstants.yourDreamIsPrivate: 'Rüyanız özel ve güvenlidir',
    StringConstants.interpretMyDream: 'Rüyamı Yorumla',
    StringConstants.readingYourDream: 'Rüyanız okunuyor...',

    // ── Tips ───────────────────────────────
    StringConstants.tipsForBetterInterpretation: 'DAHA İYİ YORUM İÇİN İPUÇLARI',
    StringConstants.beSpecific: 'Spesifik olun',
    StringConstants.beSpecificDesc:
        'Duyguları, renkleri, insanları ve yerleri belirtin',
    StringConstants.includeEmotions: 'Duyguları dahil edin',
    StringConstants.includeEmotionsDesc:
        'Rüyanın size nasıl hissettirdiğini açıklayın',
    StringConstants.noteKeySymbols: 'Anahtar sembolleri not edin',
    StringConstants.noteKeySymbolsDesc:
        'Hayvanlar, nesneler ve ortamların hepsi anlam taşır',

    // ── Result ───────────────────────────────
    StringConstants.yourDreamInterpretation: 'Rüya Yorumunuz',
    StringConstants.tokensRemaining: 'jeton kaldı',
    StringConstants.newDream: 'Yeni Rüya',
    StringConstants.share: 'Paylaş',

    // ── Loading Phases ───────────────────────────────
    StringConstants.preparingMysticChamber: 'Mistik oda hazırlanıyor...',
    StringConstants.consultingDreamOracle: 'Rüya kâhinine danışılıyor...',
    StringConstants.weavingInterpretation: 'Yorumunuz hazırlanıyor...',
    StringConstants.almostReady: 'Neredeyse hazır...',
    StringConstants.universeDecoding:
        'Evren, rüyanızda gizli sembolleri\nve desenleri çözüyor',
    StringConstants.analyzingDreamSymbols: '✦  Rüya sembolleri analiz ediliyor',
    StringConstants.connectingSpiritualPatterns:
        '✦  Ruhani desenler bağlanıyor',
    StringConstants.craftingInterpretation: '✦  Yorumunuz hazırlanıyor',

    // ── Validation Messages ───────────────────────────────
    StringConstants.dreamRequired: 'Rüya Gerekli',
    StringConstants.describeDreamFirst:
        'Devam etmeden önce lütfen rüyanızı açıklayın',
    StringConstants.moreDetailNeeded: 'Daha Fazla Detay Gerekli',
    StringConstants.describeInMoreDetail:
        'Lütfen rüyanızı daha detaylı açıklayın (en az 5 kelime)',

    // ── Error Messages ───────────────────────────────
    StringConstants.userNotAuthenticated:
        'Kullanıcı kimliği doğrulanmadı. Lütfen tekrar giriş yapın.',
    StringConstants.pleaseLoginAgain: 'Lütfen tekrar giriş yapın.',
    StringConstants.sessionExpired:
        'Oturum süresi doldu. Lütfen tekrar giriş yapın.',
    StringConstants.sessionExpiredLoginAgain:
        'Oturum süresi doldu. Lütfen tekrar giriş yapın.',
    StringConstants.completeProfileBeforeDream:
        'Okuma istemeden önce lütfen profilinizi tamamlayın.',
    StringConstants.requestTimedOut:
        'İstek zaman aşımına uğradı. Lütfen bağlantınızı kontrol edin.',
    StringConstants.checkConnection: 'Lütfen bağlantınızı kontrol edin.',
    StringConstants.connectionError: 'Bağlantı hatası. Lütfen tekrar deneyin.',
    StringConstants.connectionErrorTryAgain:
        'Bağlantı hatası. Lütfen tekrar deneyin.',
    StringConstants.unableToInterpretDream: 'Rüyanız yorumlanamadı.',
    StringConstants.serverError: 'Sunucu hatası',

    // ── Complete Profile Dream Message ───────────────────────────────
    StringConstants.completeProfileDreamMessage:
        'Rüya yorumu istemeden önce lütfen profilinizi tamamlayın. \nDoğru bir yorum sağlayabilmemiz için doğum tarihinizi ekleyin.',
    // ── Update Profile Screen ───────────────────────────────
    StringConstants.updateProfileTitle: 'Profili Güncelle',
    StringConstants.fullName: 'Ad Soyad',
    StringConstants.enterYourFullName: 'Adınızı ve soyadınızı girin',
    StringConstants.dateOfBirth: 'Doğum Tarihi',
    StringConstants.selectDateOfBirth: 'GG/AA/YYYY',
    StringConstants.autoGeneratedFromDob:
        'Doğum tarihinizden otomatik oluşturuldu',
    StringConstants.autoLabel: 'Oto ✨',
    StringConstants.relationshipStatus: 'İlişki Durumu',
    StringConstants.saveChanges: 'Değişiklikleri Kaydet',

    // ── Zodiac Info ───────────────────────────────
    StringConstants.selectDobForZodiac:
        'Doğum tarihinizi seçin ve burç işaretinizi otomatik olarak belirleyelim!',

    // ── Gender Options ───────────────────────────────
    StringConstants.genderMale: 'Erkek',
    StringConstants.genderFemale: 'Kadın',
    StringConstants.genderOther: 'Diğer',

    // ── Relationship Options ───────────────────────────────
    StringConstants.single: 'Bekar',
    StringConstants.inRelationship: 'İlişkide',
    StringConstants.married: 'Evli',
    StringConstants.divorced: 'Boşanmış',
    StringConstants.widowed: 'Dul',
    StringConstants.itsComplicated: 'Karışık',

    // ── Image Picker ───────────────────────────────
    StringConstants.photoLibrary: 'Fotoğraf Kütüphanesi',
    StringConstants.cameraOption: 'Kamera',
    StringConstants.failedToPickImage: 'Fotoğraf seçilemedi',

    // ── Validation Messages ───────────────────────────────
    StringConstants.nameIsRequired: 'İsim gerekli',
    StringConstants.required: 'Gerekli',
    StringConstants.pleaseSelectDob: 'Lütfen doğum tarihinizi seçin.',

    // ── Success & Error Messages ───────────────────────────────
    StringConstants.profileUpdated: 'Profil Güncellendi!',
    StringConstants.profileUpdatedSuccess: 'Profiliniz başarıyla güncellendi.',
    StringConstants.updateFailed: 'Güncelleme Başarısız',
    StringConstants.uploadWarning: 'Yükleme Uyarısı',
    StringConstants.profilePictureNotUploaded: 'Profil fotoğrafı yüklenemedi.',

    // ── Zodiac Signs ───────────────────────────────
    StringConstants.aries: 'Koç',
    StringConstants.taurus: 'Boğa',
    StringConstants.gemini: 'İkizler',
    StringConstants.cancer: 'Yengeç',
    StringConstants.leo: 'Aslan',
    StringConstants.virgo: 'Başak',
    StringConstants.libra: 'Terazi',
    StringConstants.scorpio: 'Akrep',
    StringConstants.sagittarius: 'Yay',
    StringConstants.capricorn: 'Oğlak',
    StringConstants.aquarius: 'Kova',
    StringConstants.pisces: 'Balık',

    // ── Help Center Screen ───────────────────────────────
    StringConstants.helpCenter: 'Yardım Merkezi',
    StringConstants.contactUs: 'Bize Ulaşın',
    StringConstants.getInTouch: 'İletişime Geçin',
    StringConstants.getInTouchDescription:
        'Herhangi bir sorunuz varsa bizimle iletişime geçin\nSize yardımcı olmaktan mutluluk duyarız.',
    StringConstants.previousMessages: 'Önceki Mesajlar',
    StringConstants.total: 'toplam',
    StringConstants.noMessagesYet: 'Henüz mesaj yok',

    // ── Contact Bottom Sheet ───────────────────────────────
    StringConstants.contactSupport: 'Destek ile İletişim',
    StringConstants.contactSupportDescription:
        'Detayları doldurun, en kısa sürede size geri döneceğiz.',
    StringConstants.subject: 'Konu',
    StringConstants.enterSubject: 'Konu girin',
    StringConstants.message: 'Mesaj',
    StringConstants.describeYourIssue: 'Sorununuzu açıklayın...',
    StringConstants.submit: 'Gönder',

    // ── Validation Messages ───────────────────────────────
    StringConstants.pleaseEnterSubject: 'Lütfen bir konu girin',
    StringConstants.pleaseEnterMessage: 'Lütfen bir mesaj girin',

    // ── Language Screen ───────────────────────────────
    StringConstants.selectLanguage: 'Dil Seçin',
    StringConstants.searchLanguages: 'Dil Ara',
    StringConstants.allLanguages: 'Tüm Diller',
    StringConstants.noLanguageFound: 'Dil bulunamadı',
    StringConstants.continueBtn: 'Devam Et',

    // ── Notifications ─────────────────────────────────────
    StringConstants.notifications: 'Bildirimler',
    StringConstants.noNotificationsYet: 'Henüz Bildirim Yok',
    StringConstants.noNotificationsSubtitle:
        'Bildirim aldığınızda burada görünecek.',
    StringConstants.notificationsDisabled: 'Bildirimler Devre Dışı',
    StringConstants.notificationsDisabledSub:
        'Ayarlardan bildirimleri devre dışı bıraktınız.',
    StringConstants.failedToFetch: 'Bildirimler alınamadı',
    StringConstants.goBack: 'Geri Dön',
    StringConstants.unreadOnly: 'Sadece Okunmamış',
    StringConstants.markAllRead: 'Tümünü okundu işaretle',
    StringConstants.markAsRead: 'Okundu işaretle',
    StringConstants.deleteNotification: 'Bildirimi Sil',
    StringConstants.deleteNotificationConfirm:
        'Bu bildirimi silmek istediğinizden emin misiniz?',
    StringConstants.deleteAllNotifications: 'Tümünü Sil',
    StringConstants.deleteAllNotificationsConfirm:
        'Tüm bildirimleri silmek istediğinizden emin misiniz?',
    StringConstants.confirm: 'Onayla',
    StringConstants.delete: 'Sil',
    StringConstants.servicesUsage: 'Hizmetlerin Kullanımı',

    // ── Success & Error Messages ───────────────────────────────
    StringConstants.supportRequestSuccess: 'Destek talebi başarıyla gönderildi',

    // ── Coffee Ritual Screen ───────────────────────────────
    StringConstants.coffeeRitual: 'Kahve Ritüeli',
    StringConstants.gentlySwirlCup:
        'Fincanı yavaşça çevirin ve\ndevam etmek için dokunun',
    StringConstants.analyzingCosmicPatterns: 'Kozmik desenler analiz ediliyor',
    StringConstants.readingMysticalSigns: 'Mistik işaretler okunuyor',
    StringConstants.revealingYourDestiny: 'Kaderiniz açığa çıkıyor',
    StringConstants.completeYourProfile: 'Profilinizi Tamamlayın',
    StringConstants.completeProfileCoffeeReadingMessage:
        'Kahve falı talep etmeden önce lütfen profilinizi tamamlayın. Doğru bir yorum sunabilmemiz için doğum tarihinizi ekleyin.',
    StringConstants.updateProfile: 'Profili Güncelle',
    StringConstants.maybeLater: 'Belki Daha Sonra',
    StringConstants.videoInitTimeout: 'Video başlatma zaman aşımı',
    StringConstants.general: 'genel',

    // ── Fortune Screen ───────────────────────────────
    StringConstants.coffeeReading: 'Kahve Falı',
    StringConstants.yourReading: 'Falınız',
    StringConstants.symbolsDetected: 'Tespit Edilen Semboller',
    StringConstants.getAnotherReading: 'Başka Bir Fal Al',
    StringConstants.save: 'Kaydet',
    StringConstants.learnMore: 'Daha Fazla',
    StringConstants.saved: 'Kaydedildi',
    StringConstants.yourReadingHasBeenSaved: 'Falınız kaydedildi',
    StringConstants.openingDetailedInfo: 'Detaylı bilgi açılıyor...',
    StringConstants.couldNotLoadReading:
        'Falınız yüklenemedi. Lütfen tekrar deneyin.',

    // ── Reading Categories ───────────────────────────────
    StringConstants.loveReading: '❤️ Aşk Falı',
    StringConstants.careerReading: '💼 Kariyer Falı',
    StringConstants.moneyReading: '💰 Para Falı',
    StringConstants.generalReading: '🔮 Genel Fal',
    StringConstants.love: 'Aşk',
    StringConstants.career: 'Kariyer',
    StringConstants.money: 'Para',
    StringConstants.healthReading: '🏥 Sağlık Falı',
    StringConstants.health: 'Sağlık',
    StringConstants.familyReading: '👨‍👩‍👧‍👦 Aile Falı',
    StringConstants.family: 'Aile',

    // Category Names
    'tarotReading': 'Tarot Falı',
    'coffeeReading': 'Kahve Falı',
    'katinaFortune': 'Katina Falı',
    'dreamInterpretation': 'Rüya Yorumu',

    // Category Subtitles
    'tarotSubtitle': 'Rehberlik için 6 kart çek',
    'coffeeSubtitle': 'Kahve fincanını yükle',
    'katinaSubtitle': 'Kristal küre içgörüleri',
    'dreamSubtitle': 'Rüyalarını anla',

    // Category Descriptions
    'tarotDescription':
        'Kadim tarot sanatı aracılığıyla ilahi rehberlik alın. Geçmişinizi, şimdiki zamanınızı ve geleceğinizi ortaya çıkarmak için Kelt Haçı düzeninde altı kart çekilir.',
    'coffeeDescription':
        'Kadim Türk kahve falı. Kahve fincanınızın fotoğrafını yükleyin ve Madame Katina telveden kalan sembolleri okuyacak.',
    'katinaDescription':
        'Madame Katina\'nın mistik kristal küresine bakın. Geçmişinizi, şimdiki zamanınızı ve geleceğinizi keşfetmek için beş kutsal kart açığa çıkarılır.',
    'dreamDescription':
        'Rüyalarınızdaki gizli mesajları açığa çıkarın. Madame Katina, rüya sembollerinizi yorumlamak için kadim mistisizmi derin psikolojik içgörüyle birleştirir.',

    // Category Labels
    'freeDailyReading': 'Günde 1 ücretsiz fal',
    'tokensRequired': '{count} jeton',

    // Notifications
    'notifications': 'Bildirimler',
    'noNotifications': 'Henüz bildirim yok',

    // Profile
    'profile': 'Profil',
    'updateProfile': 'Profili Güncelle',
    'settings': 'Ayarlar',

    'accountBlocked': 'Hesap Engellendi',
    'accountBlockedMessage':
        'Hesabınız engellendi. Lütfen yardım için destek ekibimizle iletişime geçin.',
    'contactSupport': 'Destek ile İletişime Geç',
    'logoutAndExit': 'Çıkış Yap',
    'emailCopied': 'E-posta Kopyalandı',
    'emailCopiedMessage':
        'Destek e-postası panoya kopyalandı. Lütfen bize e-posta gönderin.',

    'deleteAccount':         'Hesabı Sil',
    'deleteAccountWarning':  'Bu işlem kalıcıdır ve geri alınamaz. Tüm verileriniz, okumalarınız ve tokenlarınız kalıcı olarak silinecektir.',
    'enterYourPassword':     'Onaylamak için şifrenizi girin',
    'passwordRequired':      'Şifre gereklidir',
    'accountDeleted':        'Hesap Silindi',
    'accountDeletedMessage': 'Hesabınız başarıyla silindi.',
    'deleteAccountFailed':   'Hesap silinemedi. Lütfen tekrar deneyin.',


    // Errors
    'somethingWentWrong': 'Bir şeyler yanlış gitti',
    'networkError': 'Ağ hatası. Lütfen bağlantınızı kontrol edin.',
    'sessionExpired': 'Oturum süresi doldu. Lütfen tekrar giriş yapın.',

    StringConstants.privacyPolicyEN: '''
Gizlilik Politikası – Hocus-Pocus

Bu Gizlilik Politikası, Hizmeti kullandığınızda bilgilerinizin nasıl toplandığını, kullanıldığını ve korunduğunu açıklar.

Hocus-Pocus uygulamasını kullanarak, bu politikaya uygun olarak veri toplanmasını kabul etmiş olursunuz.

1. Toplanan Bilgiler
Aşağıdaki verileri toplayabiliriz:
- Kişisel Bilgiler (E-posta adresi)
- Kullanım Verileri (Uygulama etkileşimleri)
- Cihaz Bilgileri (Cihaz türü, işletim sistemi)

2. Verilerin Kullanımı
Verilerinizi şu amaçlarla kullanırız:
- Hizmeti sağlamak ve sürdürmek
- Kullanıcı deneyimini geliştirmek
- Hesabınızı yönetmek
- Performansı analiz etmek

3. Yapay Zeka İçeriği
Tüm fal yorumları yapay zeka tarafından oluşturulur ve sadece eğlence ve kişisel farkındalık amaçlıdır. Tıbbi, hukuki veya finansal danışmanlık verilmez.

4. Veri Paylaşımı
Kişisel verilerinizi satmayız veya üçüncü taraflarla paylaşmayız, ancak:
- Yasal zorunluluklar
- Güvenlik nedenleri

5. Veri Güvenliği
Verilerinizi korumak için gerekli önlemleri alıyoruz, ancak internet üzerinden veri aktarımı %100 güvenli değildir.

6. Haklarınız
Şu haklara sahipsiniz:
- Verilerinize erişim
- Verilerin silinmesini talep etme
- Hizmeti kullanmayı durdurma

7. Çerezler ve Takip
Uygulama deneyimini geliştirmek için analiz araçları kullanılabilir.

8. Çocukların Gizliliği
Bu hizmet 13 yaş altı kullanıcılar için uygun değildir.

9. Politika Değişiklikleri
Bu politika zaman zaman güncellenebilir. Güncellemeler uygulama içinde yayınlanır.

10. İletişim
Sorularınız için bizimle iletişime geçin:
support@hocuspocus.app
''',
  };

  static final Map<String, String> _hiIn = {
    // ── General ───────────────────────────────
    StringConstants.history: 'इतिहास',
    StringConstants.skip: 'छोड़ें',
    StringConstants.yes: 'हाँ',
    StringConstants.no: 'नहीं',
    StringConstants.wouldYouLikeToLogout: 'क्या आप लॉग आउट करना चाहते हैं?',
    StringConstants.logOut: 'लॉग आउट',
    StringConstants.logout: 'लॉग आउट',
    StringConstants.home: 'होम',
    StringConstants.selectImage: 'छवि चुनें',
    StringConstants.chooseImageFromTheOptionsBelow:
        'नीचे दिए विकल्पों में से एक छवि चुनें',
    StringConstants.gallery: 'गैलरी',
    StringConstants.camera: 'कैमरा',
    StringConstants.notifications: 'सूचनाएँ',
    StringConstants.setting: 'सेटिंग',
    StringConstants.tokens: 'टोकन',
    StringConstants.language: 'भाषा',
    StringConstants.mysticalAmbienceguage: 'रहस्यमयी माहौल',
    StringConstants.english: 'अंग्रेज़ी',
    StringConstants.turkish: 'तुर्की',
    StringConstants.hindi: 'हिन्दी',
    StringConstants.generalNotification: 'सामान्य सूचनाएँ',
    StringConstants.sound: 'ध्वनि',
    StringConstants.vibrate: 'वाइब्रेट',
    StringConstants.servicesUsage: 'सेवाओं का उपयोग',
    StringConstants.appUpdates: 'ऐप अपडेट',
    'turkish': 'तुर्की',

    // ── Home Screen ───────────────────────────
    StringConstants.noCategoriesAvailable: 'कोई श्रेणियाँ उपलब्ध नहीं हैं',
    StringConstants.insufficientTokens: 'अपर्याप्त टोकन',
    StringConstants.youNeedTokensToAccess:
        '{name} एक्सेस करने के लिए आपको {cost} टोकन चाहिए',
    StringConstants.error: 'त्रुटि',
    StringConstants.failedToLoadHomeData:
        'होम डेटा लोड नहीं हो पाया। रिफ्रेश करने के लिए नीचे खींचें।',
    StringConstants.user: 'उपयोगकर्ता',

    // ── History Screen ────────────────────────
    StringConstants.failedToLoadHistory: 'इतिहास लोड नहीं हो पाया',
    StringConstants.retry: 'पुनः प्रयास करें',
    StringConstants.noReadingsFound: 'कोई रीडिंग नहीं मिली',
    StringConstants.startNewReadingToSeeItHere:
        'यहाँ देखने के लिए नई रीडिंग शुरू करें।',
    StringConstants.today: 'आज',
    StringConstants.yesterday: 'कल',
    StringConstants.earlier: 'पहले',

    // ── History Filters (keep as-is if used as API keys) ─────
    StringConstants.filterAll: 'All',
    StringConstants.filterTarot: 'Tarot',
    StringConstants.filterCoffee: 'Coffee',
    StringConstants.filterKatina: 'Katina',
    StringConstants.filterDream: 'Dream',

    // ── Tokens Screen ─────────────────────────
    StringConstants.tokensSubtitle:
        'टोकन AI फ़ॉर्च्यून रीडिंग अनलॉक करते हैं ✨',
    StringConstants.availableTokens: 'उपलब्ध टोकन',
    StringConstants.validUntil: 'वैधता तक',
    StringConstants.earnTokens: 'टोकन कमाएँ',
    StringConstants.buyTokens: 'टोकन खरीदें',
    StringConstants.watchAd: 'विज्ञापन देखें',
    StringConstants.getFreeTokens: '+10 टोकन मुफ़्त पाएँ',
    StringConstants.loadingAd: 'विज्ञापन लोड हो रहा है...',
    StringConstants.showingAd: 'विज्ञापन दिखाया जा रहा है...',
    StringConstants.watchNow: 'अभी देखें',
    StringConstants.mostPopular: '⭐ सबसे लोकप्रिय',
    StringConstants.tokensSuffix: 'टोकन',
    StringConstants.readingsSuffix: 'रीडिंग',
    StringConstants.paymentSuccessful: '🎉 भुगतान सफल!',
    StringConstants.tokensAddedSuffix: 'टोकन जोड़े गए',
    StringConstants.startReading: 'रीडिंग शुरू करें ✨',
    StringConstants.paymentProcessing: 'भुगतान प्रक्रिया में',
    StringConstants.paymentPendingMsg:
        'आपका भुगतान प्रोसेस हो रहा है। {name} के टोकन जल्द ही आपके खाते में जोड़ दिए जाएँगे।',
    StringConstants.gotIt: 'ठीक है',

    // ── Tokens Screen — Snackbars ─────────────
    StringConstants.adLoadingTitle: 'विज्ञापन लोड हो रहा है',
    StringConstants.adStillLoadingMsg:
        'विज्ञापन अभी भी लोड हो रहा है। कृपया थोड़ी देर बाद फिर कोशिश करें।',
    StringConstants.tokensEarnedTitle: '🎉 टोकन मिल गए!',
    StringConstants.couldNotProcessReward:
        'रिवॉर्ड प्रोसेस नहीं हो पाया। कृपया सपोर्ट से संपर्क करें।',
    StringConstants.networkErrorTokens:
        'नेटवर्क त्रुटि। आपके टोकन जल्द ही जोड़ दिए जाएँगे।',
    StringConstants.couldNotShowAd:
        'विज्ञापन नहीं दिखाया जा सका। कृपया पुनः प्रयास करें।',
    StringConstants.failedToLoadPackages:
        'टोकन पैकेज लोड नहीं हो पाए। कृपया पुनः प्रयास करें।',
    StringConstants.failedToCreatePayment:
        'भुगतान बन नहीं पाया। कृपया पुनः प्रयास करें।',
    StringConstants.somethingWentWrong:
        'कुछ गलत हो गया। कृपया पुनः प्रयास करें।',

    // ── Settings Screen ───────────────────────
    StringConstants.settingsTitle: 'सेटिंग्स',
    StringConstants.userNameFallback: 'उपयोगकर्ता नाम',
    StringConstants.usernameFallback: '@username',
    StringConstants.privacyPolicy: 'गोपनीयता नीति',
    StringConstants.helpCenter: 'सहायता केंद्र',
    StringConstants.areYouSureLogout: 'क्या आप वाकई लॉग आउट करना चाहते हैं?',
    StringConstants.cancel: 'रद्द करें',
    StringConstants.failedToLogout:
        'लॉग आउट नहीं हो पाया। कृपया पुनः प्रयास करें।',

    // ── Agree Terms ───────────────────────────
    StringConstants.agreeTermsTitle: 'कॉस्मिक ',
    StringConstants.agreeTermsTitleHighlight: 'फाइन प्रिंट',
    StringConstants.agreeTermsDescription:
        'हमारी AI-संचालित रहस्यमयी यात्रा में आपका स्वागत है। डिजिटल सितारों में झाँकने से पहले कृपया नीचे दी गई बातें पढ़ें और समझें।',
    StringConstants.agreeTermsEntertainmentTitle: 'केवल मनोरंजन के लिए:',
    StringConstants.agreeTermsEntertainmentDesc:
        'यह अनुभव केवल मनोरंजन के उद्देश्य से बनाया गया है। हमारे रहस्यमयी एल्गोरिद्म पैटर्न और प्रतीकों के आधार पर टैरो और कॉफी रीडिंग प्रदान करते हैं।',
    StringConstants.agreeTermsAdviceTitle: 'पेशेवर सलाह नहीं:',
    StringConstants.agreeTermsAdviceDesc:
        'ये व्याख्याएँ पेशेवर, कानूनी, चिकित्सीय या वित्तीय सलाह नहीं हैं। हम सटीकता या परिणामों की गारंटी नहीं देते।',
    StringConstants.agreeTermsReadFull: 'सेवा की पूरी शर्तें पढ़ें',
    StringConstants.agreeTermsCheckboxLabel:
        'मैं शर्तें समझता/समझती हूँ और सहमत हूँ',
    StringConstants.agreeTermsGetStarted: 'शुरू करें',
    StringConstants.agreeTermsSnackRequired: 'आवश्यक',
    StringConstants.agreeTermsSnackRequiredMsg:
        'जारी रखने के लिए कृपया शर्तों से सहमत हों',
    StringConstants.agreeTermsSnackTerms: 'सेवा की शर्तें',
    StringConstants.agreeTermsSnackTermsMsg: 'पूरी शर्तें खोली जा रही हैं...',

    // ── Login Screen ───────────────────────────────
    StringConstants.login: 'लॉगिन',
    StringConstants.alreadyHaveAccount: 'पहले से खाता है? लॉगिन करें',
    StringConstants.email: 'ईमेल',
    StringConstants.emailHint: 'example@gmail.com',
    StringConstants.password: 'पासवर्ड',
    StringConstants.passwordHint: '••••••••',
    StringConstants.forgotPassword: 'पासवर्ड भूल गए?',
    StringConstants.rememberMe: 'मुझे याद रखें',
    StringConstants.or: 'या',
    StringConstants.dontHaveAccount: 'खाता नहीं है? ',
    StringConstants.signUp: 'साइन अप',

    // ── Validation Messages ───────────────────────────────
    StringConstants.pleaseEnterEmail: 'कृपया अपना ईमेल दर्ज करें',
    StringConstants.pleaseEnterValidEmail: 'कृपया एक मान्य ईमेल दर्ज करें',
    StringConstants.pleaseEnterPassword: 'कृपया अपना पासवर्ड दर्ज करें',
    StringConstants.passwordMinLength:
        'पासवर्ड कम से कम 6 अक्षरों का होना चाहिए',

    // ── Success & Error Messages ───────────────────────────────
    StringConstants.welcomeBack: 'वापसी पर स्वागत है!',
    StringConstants.loginSuccessful: 'लॉगिन सफल हुआ।',
    StringConstants.loginFailed: 'लॉगिन विफल',
    StringConstants.invalidCredentials: 'गलत जानकारी। कृपया पुनः प्रयास करें।',

    // ── SignUp Screen ───────────────────────────────
    StringConstants.createAccount: 'खाता बनाएँ',
    StringConstants.signUpSubtitle:
        'साइन अप करें और अपने लक्ष्यों की ओर पहला कदम बढ़ाएँ।',
    StringConstants.name: 'नाम',
    StringConstants.nameHint: 'नाम',
    StringConstants.phoneNumber: 'फोन नंबर',
    StringConstants.phoneNumberHint: 'फोन नंबर',
    StringConstants.gender: 'लिंग',
    StringConstants.male: 'पुरुष',
    StringConstants.female: 'महिला',
    StringConstants.other: 'अन्य',
    StringConstants.iAgreeToThe: 'मैं WOT ',
    StringConstants.termsOfService: 'सेवा की शर्तों',
    StringConstants.and: ' और\n',
    StringConstants.alreadyHaveAccountLogin: 'पहले से खाता है? ',

    // ── SignUp Validation Messages ───────────────────────────────
    StringConstants.pleaseEnterName: 'कृपया अपना नाम दर्ज करें',
    StringConstants.nameMinLength: 'नाम कम से कम 2 अक्षरों का होना चाहिए',
    StringConstants.pleaseEnterPhone: 'कृपया अपना फोन नंबर दर्ज करें',
    StringConstants.pleaseEnterValidPhone: 'कृपया एक मान्य फोन नंबर दर्ज करें',
    StringConstants.passwordMinLength8:
        'पासवर्ड कम से कम 8 अक्षरों का होना चाहिए',

    // ── SignUp Success & Error Messages ───────────────────────────────
    StringConstants.termsRequired: 'शर्तें आवश्यक हैं',
    StringConstants.pleaseAgreeTerms:
        'कृपया सेवा की शर्तों और गोपनीयता नीति से सहमत हों',
    StringConstants.signupSuccessful: 'साइन अप सफल!',
    StringConstants.signupFailed: 'साइन अप विफल',
    // (already translated above) somethingWentWrong

    // ── Verify Account Screen ───────────────────────────────
    StringConstants.verifyAccount: 'खाता सत्यापित करें',
    StringConstants.verifyAccountSubtitle:
        'सत्यापन के लिए ईमेल पर भेजा गया कोड दर्ज करें',
    StringConstants.didntReceiveCode: 'कोड नहीं मिला? ',
    StringConstants.resendNow: 'अभी दोबारा भेजें',
    StringConstants.send: 'भेजें',
    StringConstants.verify: 'सत्यापित करें',

    // ── Verify Account Validation Messages ───────────────────────────────
    StringConstants.invalidOtp: 'अमान्य OTP',
    StringConstants.pleaseEnterCompleteOtp: 'कृपया पूरा OTP दर्ज करें।',

    // ── Verify Account Success & Error Messages ───────────────────────────────
    StringConstants.verified: 'सत्यापित!',
    StringConstants.accountVerifiedSuccessfully:
        'खाता सफलतापूर्वक सत्यापित हुआ।',
    StringConstants.verificationFailed: 'सत्यापन विफल',
    StringConstants.invalidOtpTryAgain: 'अमान्य OTP। कृपया पुनः प्रयास करें।',
    StringConstants.otpVerified: 'OTP सत्यापित!',
    StringConstants.otpVerifiedMessage: 'OTP सत्यापित हो गया।',
    StringConstants.emailNotFound: 'ईमेल नहीं मिला',
    StringConstants.emailNotFoundMessage:
        'ईमेल नहीं मिला। कृपया वापस जाएँ और फिर कोशिश करें।',
    StringConstants.otpSent: 'OTP भेजा गया',
    StringConstants.newOtpSentTo: 'नया OTP भेजा गया:',

    // ── Password Reset Screen ───────────────────────────────
    StringConstants.passwordReset: 'पासवर्ड रीसेट',
    StringConstants.passwordResetSubtitle:
        'पासवर्ड रीसेट करने के लिए कृपया अपना ईमेल दर्ज करें',

    // ── Password Reset Success & Error Messages ───────────────────────────────
    StringConstants.otpSentToEmail: 'OTP आपके ईमेल पर भेज दिया गया है।',
    StringConstants.requestFailed: 'अनुरोध विफल',

    // ── Create New Password Screen ───────────────────────────────
    StringConstants.createPassword: 'नया पासवर्ड बनाएँ',
    StringConstants.createPasswordSubtitle:
        'अपने खाते को सुरक्षित रखने के लिए मजबूत पासवर्ड सेट करें',
    StringConstants.newPassword: 'नया पासवर्ड',
    StringConstants.confirmPassword: 'पासवर्ड की पुष्टि करें',

    // ── Create New Password Validation Messages ───────────────────────────────
    StringConstants.pleaseConfirmPassword: 'कृपया पासवर्ड की पुष्टि करें',
    StringConstants.passwordsDoNotMatch: 'पासवर्ड मेल नहीं खा रहे हैं',

    // ── Create New Password Success & Error Messages ───────────────────────────────
    StringConstants.mismatch: 'मेल नहीं खाता',
    StringConstants.emailNotFoundRestart:
        'ईमेल नहीं मिला। कृपया प्रक्रिया फिर से शुरू करें।',
    StringConstants.passwordUpdated: 'पासवर्ड अपडेट हुआ!',
    StringConstants.passwordUpdatedSuccessfully:
        'आपका पासवर्ड सफलतापूर्वक अपडेट हो गया है।',
    StringConstants.updateFailed: 'अपडेट विफल',

    // ── Reading Focus Screen ───────────────────────────────
    StringConstants.readingFocusTitle:
        'आप इस\nरीडिंग का फोकस किस पर चाहते हैं?',
    StringConstants.chooseYourPath: 'अपना रास्ता चुनें',
    StringConstants.uploadCoffeeCupPhotos: 'कॉफी कप की फ़ोटो अपलोड करें',
    StringConstants.tapSlotToAddPhoto:
        'फ़ोटो जोड़ने के लिए किसी स्लॉट पर टैप करें। बदलने के लिए फिर टैप करें।',
    StringConstants.continueText: 'जारी रखें',
    StringConstants.add: 'जोड़ें',

    // ── Category Names ───────────────────────────────
    StringConstants.love: 'प्रेम',
    StringConstants.loveSubtitle: 'रिश्ते, भावनाएँ,\nजुड़ाव',
    StringConstants.career: 'करियर',
    StringConstants.careerSubtitle: 'काम, विकास, दिशा',
    StringConstants.money: 'धन',
    StringConstants.moneySubtitle: 'वित्त, स्थिरता,\nसमृद्धि',
    StringConstants.general: 'सामान्य',
    StringConstants.generalSubtitle: 'समग्र मार्गदर्शन',

    // ── Photo Picker ───────────────────────────────
    StringConstants.choosePhotoSource: 'फ़ोटो स्रोत चुनें',
    // camera/gallery already translated above
    // cancel already translated above

    // ── Permissions ───────────────────────────────
    StringConstants.photoLibrary: 'फ़ोटो लाइब्रेरी',
    StringConstants.permissionRequired: 'अनुमति आवश्यक',
    StringConstants.enablePermissionInSettings:
        'फ़ोटो अपलोड करने के लिए कृपया डिवाइस सेटिंग्स में अनुमति सक्षम करें।',
    StringConstants.openSettings: 'सेटिंग्स खोलें',
    StringConstants.cameraPermissionDenied: 'कैमरा अनुमति अस्वीकृत की गई।',
    StringConstants.galleryPermissionDenied: 'गैलरी अनुमति अस्वीकृत की गई।',

    // ── Reading Focus Error Messages ───────────────────────────────
    StringConstants.couldNotTakePhoto: 'फ़ोटो नहीं ली जा सकी',
    StringConstants.couldNotPickPhoto: 'फ़ोटो नहीं चुनी जा सकी',
    StringConstants.selectionRequired: 'कृपया ठीक 6 कार्ड चुनें',
    StringConstants.pleaseSelectCategory: 'जारी रखने के लिए कृपया श्रेणी चुनें',
    StringConstants.imagesRequired: 'फ़ोटो आवश्यक हैं',
    StringConstants.pleaseUploadAtLeastOnePhoto:
        'कृपया कम से कम एक कॉफी कप की फ़ोटो अपलोड करें',

    // ── Tarot Fortune Screen ───────────────────────────────
    StringConstants.tarotFortune: 'टैरो फ़ॉर्च्यून',
    StringConstants.focusYourEnergy:
        'अपनी ऊर्जा पर ध्यान दें\nऔर एक कार्ड चुनें',
    StringConstants.selectUpToCards:
        'अपनी अंतर्ज्ञान के अनुसार @count कार्ड तक चुनें',
    StringConstants.cardsAreShuffled:
        'कार्ड शफल हो गए! @count तक चुनने के लिए किसी भी कार्ड पर टैप करें।',
    StringConstants.shuffle: '↺ शफल',
    StringConstants.selected: 'चुने गए',
    StringConstants.clearAll: 'सब हटाएँ',
    StringConstants.loadingCards: 'कार्ड लोड हो रहे हैं...',
    StringConstants.noCardsAvailable: 'कोई कार्ड उपलब्ध नहीं',
    StringConstants.shufflingCards: 'कार्ड शफल हो रहे हैं...',
    StringConstants.focusYourEnergyShort: 'अपनी ऊर्जा पर ध्यान दें',
    StringConstants.selectCardsToContinue: 'जारी रखने के लिए कार्ड चुनें',
    StringConstants.revealCards: '@count कार्ड@plural प्रकट करें ✨',
    StringConstants.gettingYourReading: 'आपकी रीडिंग लाई जा रही है...',
    StringConstants.selectedBadge: '✓ चुना गया',

    // ── Tarot Selection Messages ───────────────────────────────
    StringConstants.maximumReached: 'अधिकतम सीमा',
    StringConstants.canOnlySelectCards: 'आप केवल @count कार्ड चुन सकते हैं',
    StringConstants.pleaseSelectAtLeastOneCard:
        'जारी रखने के लिए कम से कम 1 कार्ड चुनें',

    // ── Complete Profile Dialog ───────────────────────────────
    StringConstants.completeYourProfile: 'अपना प्रोफ़ाइल पूरा करें',
    StringConstants.completeProfileMessage:
        'टैरो रीडिंग माँगने से पहले कृपया अपना प्रोफ़ाइल पूरा करें। सही रीडिंग के लिए जन्मतिथि जोड़ें।',
    StringConstants.updateProfile: 'प्रोफ़ाइल अपडेट करें',
    StringConstants.maybeLater: 'बाद में',

    // ── Ask Question Dialog ───────────────────────────────
    StringConstants.askYourQuestion: 'अपना सवाल पूछें',
    StringConstants.whatWouldCardsReveal: 'आप कार्ड से क्या जानना चाहते हैं?',
    StringConstants.typeYourQuestionHere: 'अपना सवाल यहाँ लिखें...',
    StringConstants.reveal: 'प्रकट करें ✨',
    StringConstants.questionRequired: 'सवाल आवश्यक है',
    StringConstants.pleaseEnterYourQuestion: 'कृपया अपना सवाल दर्ज करें',
    StringConstants.failedToGetReading:
        'रीडिंग नहीं मिल सकी। कृपया पुनः प्रयास करें।',

    // ── Tarot Reading Result ───────────────────────────────
    StringConstants.noCards: 'कोई कार्ड नहीं',
    StringConstants.cardOf: 'कार्ड',
    StringConstants.ofText: 'में से',
    StringConstants.tapToReveal: 'देखने के लिए टैप करें',
    StringConstants.reversed: 'उल्टा',
    StringConstants.position: 'स्थिति',
    StringConstants.description: 'विवरण',
    StringConstants.reversedMeaning: 'उल्टा अर्थ',
    StringConstants.uprightMeaning: 'सीधा अर्थ',
    StringConstants.keywords: 'कीवर्ड्स',
    StringConstants.nextCard: 'अगला कार्ड →',
    StringConstants.viewFullReading: 'पूरी रीडिंग देखें ✨',
    StringConstants.completeReading: '✨ पूरी रीडिंग',
    StringConstants.remainingTokens: 'शेष टोकन',
    StringConstants.fullInterpretation: '🔮 पूर्ण व्याख्या',
    StringConstants.yourCards: 'आपके कार्ड',
    StringConstants.done: 'पूरा हुआ ✨',

    // ── Katrina Fortune Screen ───────────────────────────────
    StringConstants.katrinaFortune: 'कैटरीना फ़ॉर्च्यून',
    StringConstants.gazeIntoCrystalBall: 'कैटरीना के\nक्रिस्टल बॉल में देखें',
    StringConstants.selectKatrinaCards:
        'अपनी अंतर्ज्ञान के अनुसार @count कार्ड चुनें',
    StringConstants.cardsShuffledKatrina:
        'कार्ड शफल हो गए! @count कार्ड चुनें।',
    StringConstants.selectKatrinaCardsCount:
        'जारी रखने के लिए @count कार्ड चुनें',
    StringConstants.revealYourFortune: 'अपना फ़ॉर्च्यून प्रकट करें ✨',
    StringConstants.whatWouldKatrinaReveal:
        'कैटरीना से आप क्या जानना चाहते हैं?',
    StringConstants.tapCardToReveal: 'कार्ड देखने के लिए टैप करें',

    // ── Katrina Complete Profile Message ───────────────────────────────
    StringConstants.completeProfileKatrina:
        'कैटरीना रीडिंग से पहले कृपया अपना प्रोफ़ाइल पूरा करें। सही रीडिंग के लिए जन्मतिथि जोड़ें।',

    // ── Katrina Reading Result ───────────────────────────────
    StringConstants.yourKatrinaReading: '✨ आपकी कैटरीना रीडिंग',
    StringConstants.remainingTokensSymbol: '🪙 शेष टोकन:',
    StringConstants.fullInterpretationBook: '📖 पूर्ण व्याख्या',
    StringConstants.yourCardsCard: '🃏 आपके कार्ड',
    StringConstants.meaning: 'अर्थ',

    // ── Dreams Screen ───────────────────────────────
    StringConstants.dreamInterpretation: 'सपनों की व्याख्या',
    StringConstants.whatDidYouDreamAbout: 'आपने क्या सपना देखा?',
    StringConstants.dreamDescriptionSubtitle:
        'अपने सपने का वर्णन करें और\nरहस्यमयी AI व्याख्या से उसका छिपा अर्थ जानें',
    StringConstants.yourDream: 'आपका सपना',
    StringConstants.words: 'शब्द',
    StringConstants.dreamPlaceholder:
        'मैं रात में शहर के ऊपर उड़ रहा/रही था, इमारतें चमक रही थीं और मुझे पूरी तरह आज़ाद महसूस हो रहा था...',
    StringConstants.yourDreamIsPrivate: 'आपका सपना निजी और सुरक्षित है',
    StringConstants.interpretMyDream: 'मेरे सपने की व्याख्या करें',
    StringConstants.readingYourDream: 'आपका सपना पढ़ा जा रहा है...',

    // ── Tips ───────────────────────────────
    StringConstants.tipsForBetterInterpretation: 'बेहतर व्याख्या के लिए टिप्स',
    StringConstants.beSpecific: 'विशिष्ट रहें',
    StringConstants.beSpecificDesc: 'भावनाएँ, रंग, लोग और स्थान बताएँ',
    StringConstants.includeEmotions: 'भावनाएँ शामिल करें',
    StringConstants.includeEmotionsDesc: 'बताएँ कि सपना देखकर कैसा लगा',
    StringConstants.noteKeySymbols: 'मुख्य प्रतीक लिखें',
    StringConstants.noteKeySymbolsDesc:
        'जानवर, वस्तुएँ और सेटिंग — सबका अर्थ होता है',

    // ── Result ───────────────────────────────
    StringConstants.yourDreamInterpretation: 'आपके सपने की व्याख्या',
    StringConstants.tokensRemaining: 'टोकन शेष',
    StringConstants.newDream: 'नया सपना',
    StringConstants.share: 'शेयर करें',

    // ── Loading Phases ───────────────────────────────
    StringConstants.preparingMysticChamber: 'रहस्यमयी कक्ष तैयार हो रहा है...',
    StringConstants.consultingDreamOracle:
        'ड्रीम ऑरेकल से परामर्श हो रहा है...',
    StringConstants.weavingInterpretation: 'आपकी व्याख्या बुनी जा रही है...',
    StringConstants.almostReady: 'लगभग तैयार...',
    StringConstants.universeDecoding:
        'ब्रह्मांड आपके सपने में छिपे\nप्रतीकों और पैटर्न को डिकोड कर रहा है',
    StringConstants.analyzingDreamSymbols:
        '✦  सपने के प्रतीक विश्लेषित किए जा रहे हैं',
    StringConstants.connectingSpiritualPatterns:
        '✦  आध्यात्मिक पैटर्न जोड़े जा रहे हैं',
    StringConstants.craftingInterpretation:
        '✦  आपकी व्याख्या तैयार की जा रही है',

    // ── Validation Messages ───────────────────────────────
    StringConstants.dreamRequired: 'सपना आवश्यक है',
    StringConstants.describeDreamFirst:
        'कृपया आगे बढ़ने से पहले अपना सपना लिखें',
    StringConstants.moreDetailNeeded: 'और विवरण चाहिए',
    StringConstants.describeInMoreDetail:
        'कृपया अपने सपने का अधिक विवरण लिखें (कम से कम 5 शब्द)',

    // ── Error Messages ───────────────────────────────
    StringConstants.userNotAuthenticated:
        'उपयोगकर्ता प्रमाणित नहीं है। कृपया फिर से लॉगिन करें।',
    StringConstants.pleaseLoginAgain: 'कृपया फिर से लॉगिन करें।',
    StringConstants.sessionExpired:
        'सत्र समाप्त हो गया। कृपया फिर से लॉगिन करें।',
    StringConstants.sessionExpiredLoginAgain:
        'सत्र समाप्त हो गया। कृपया फिर से लॉगिन करें।',
    StringConstants.completeProfileBeforeDream:
        'रीडिंग माँगने से पहले कृपया अपना प्रोफ़ाइल पूरा करें।',
    StringConstants.requestTimedOut:
        'अनुरोध का समय समाप्त हो गया। कृपया अपना कनेक्शन जाँचें।',
    StringConstants.checkConnection: 'कृपया अपना कनेक्शन जाँचें।',
    StringConstants.connectionError: 'कनेक्शन त्रुटि। कृपया पुनः प्रयास करें।',
    StringConstants.connectionErrorTryAgain:
        'कनेक्शन त्रुटि। कृपया पुनः प्रयास करें।',
    StringConstants.unableToInterpretDream:
        'आपके सपने की व्याख्या नहीं हो सकी।',
    StringConstants.serverError: 'सर्वर त्रुटि',

    // ── Complete Profile Dream Message ───────────────────────────────
    StringConstants.completeProfileDreamMessage:
        'सपनों की व्याख्या से पहले कृपया अपना प्रोफ़ाइल पूरा करें।\nसही रीडिंग के लिए जन्मतिथि जोड़ें।',

    // ── Update Profile Screen ───────────────────────────────
    StringConstants.updateProfileTitle: 'प्रोफ़ाइल अपडेट करें',
    StringConstants.fullName: 'पूरा नाम',
    StringConstants.enterYourFullName: 'अपना पूरा नाम दर्ज करें',
    StringConstants.dateOfBirth: 'जन्मतिथि',
    StringConstants.selectDateOfBirth: 'DD/MM/YYYY',
    StringConstants.autoGeneratedFromDob: 'आपकी जन्मतिथि से स्वतः बनाया गया',
    StringConstants.autoLabel: 'ऑटो ✨',
    StringConstants.relationshipStatus: 'रिलेशनशिप स्टेटस',
    StringConstants.saveChanges: 'परिवर्तन सहेजें',

    // ── Zodiac Info ───────────────────────────────
    StringConstants.selectDobForZodiac:
        'जन्मतिथि चुनें और हम आपका राशि चिन्ह स्वतः निर्धारित करेंगे!',

    // ── Gender Options ───────────────────────────────
    StringConstants.genderMale: 'पुरुष',
    StringConstants.genderFemale: 'महिला',
    StringConstants.genderOther: 'अन्य',

    // ── Relationship Options ───────────────────────────────
    StringConstants.single: 'अविवाहित',
    StringConstants.inRelationship: 'रिलेशनशिप में',
    StringConstants.married: 'विवाहित',
    StringConstants.divorced: 'तलाकशुदा',
    StringConstants.widowed: 'विधवा/विधुर',
    StringConstants.itsComplicated: 'जटिल',

    // ── Image Picker ───────────────────────────────
    StringConstants.cameraOption: 'कैमरा',
    StringConstants.failedToPickImage: 'छवि चुनने में विफल',

    // ── Validation Messages ───────────────────────────────
    StringConstants.nameIsRequired: 'नाम आवश्यक है',
    StringConstants.required: 'आवश्यक',
    StringConstants.pleaseSelectDob: 'कृपया अपनी जन्मतिथि चुनें।',

    // ── Success & Error Messages ───────────────────────────────
    StringConstants.profileUpdated: 'प्रोफ़ाइल अपडेट हुई!',
    StringConstants.profileUpdatedSuccess:
        'आपकी प्रोफ़ाइल सफलतापूर्वक अपडेट हो गई है।',
    StringConstants.uploadWarning: 'अपलोड चेतावनी',
    StringConstants.profilePictureNotUploaded:
        'प्रोफ़ाइल फोटो अपलोड नहीं हो सका।',

    // ── Zodiac Signs ───────────────────────────────
    StringConstants.aries: 'मेष',
    StringConstants.taurus: 'वृषभ',
    StringConstants.gemini: 'मिथुन',
    StringConstants.cancer: 'कर्क',
    StringConstants.leo: 'सिंह',
    StringConstants.virgo: 'कन्या',
    StringConstants.libra: 'तुला',
    StringConstants.scorpio: 'वृश्चिक',
    StringConstants.sagittarius: 'धनु',
    StringConstants.capricorn: 'मकर',
    StringConstants.aquarius: 'कुंभ',
    StringConstants.pisces: 'मीन',

    // ── Help Center Screen ───────────────────────────────
    StringConstants.contactUs: 'संपर्क करें',
    StringConstants.getInTouch: 'संपर्क में रहें',
    StringConstants.getInTouchDescription:
        'यदि आपके कोई प्रश्न हैं तो हमसे संपर्क करें\nहम आपकी मदद करके खुश होंगे।',
    StringConstants.previousMessages: 'पिछले संदेश',
    StringConstants.total: 'कुल',
    StringConstants.noMessagesYet: 'अभी तक कोई संदेश नहीं',

    // ── Contact Bottom Sheet ───────────────────────────────
    StringConstants.contactSupport: 'सपोर्ट से संपर्क करें',
    StringConstants.contactSupportDescription:
        'विवरण भरें और हम जल्द ही आपसे संपर्क करेंगे।',
    StringConstants.subject: 'विषय',
    StringConstants.enterSubject: 'विषय दर्ज करें',
    StringConstants.message: 'संदेश',
    StringConstants.describeYourIssue: 'अपनी समस्या लिखें...',
    StringConstants.submit: 'सबमिट करें',

    // ── Validation Messages ───────────────────────────────
    StringConstants.pleaseEnterSubject: 'कृपया विषय दर्ज करें',
    StringConstants.pleaseEnterMessage: 'कृपया संदेश दर्ज करें',

    // ── Language Screen ───────────────────────────────
    StringConstants.selectLanguage: 'भाषा चुनें',
    StringConstants.searchLanguages: 'भाषाएँ खोजें',
    StringConstants.allLanguages: 'सभी भाषाएँ',
    StringConstants.noLanguageFound: 'कोई भाषा नहीं मिली',
    StringConstants.continueBtn: 'जारी रखें',

    // ── Notifications ─────────────────────────────────────
    StringConstants.noNotificationsYet: 'अभी तक कोई सूचना नहीं',
    StringConstants.noNotificationsSubtitle:
        'जब आपको सूचनाएँ मिलेंगी, वे यहाँ दिखेंगी।',
    StringConstants.notificationsDisabled: 'सूचनाएँ बंद हैं',
    StringConstants.notificationsDisabledSub:
        'आपने सेटिंग्स में सूचनाएँ बंद कर दी हैं।',
    StringConstants.failedToFetch: 'सूचनाएँ लाने में विफल',
    StringConstants.goBack: 'वापस जाएँ',
    StringConstants.unreadOnly: 'केवल अपठित',
    StringConstants.markAllRead: 'सबको पढ़ा हुआ करें',
    StringConstants.markAsRead: 'पढ़ा हुआ चिह्नित करें',
    StringConstants.deleteNotification: 'सूचना हटाएँ',
    StringConstants.deleteNotificationConfirm:
        'क्या आप वाकई इस सूचना को हटाना चाहते हैं?',
    StringConstants.deleteAllNotifications: 'सब हटाएँ',
    StringConstants.deleteAllNotificationsConfirm:
        'क्या आप वाकई सभी सूचनाएँ हटाना चाहते हैं?',
    StringConstants.confirm: 'पुष्टि करें',
    StringConstants.delete: 'हटाएँ',

    // ── Success & Error Messages ───────────────────────────────
    StringConstants.supportRequestSuccess:
        'सपोर्ट अनुरोध सफलतापूर्वक सबमिट हुआ',

    // ── Coffee Ritual Screen ───────────────────────────────
    StringConstants.coffeeRitual: 'कॉफी रिचुअल',
    StringConstants.gentlySwirlCup:
        'कप को धीरे से घुमाएँ और\nजारी रखने के लिए टैप करें',
    StringConstants.analyzingCosmicPatterns:
        'कॉस्मिक पैटर्न का विश्लेषण हो रहा है',
    StringConstants.readingMysticalSigns: 'रहस्यमयी संकेत पढ़े जा रहे हैं',
    StringConstants.revealingYourDestiny: 'आपका भाग्य प्रकट हो रहा है',
    StringConstants.completeProfileCoffeeReadingMessage:
        'कॉफी रीडिंग से पहले कृपया अपना प्रोफ़ाइल पूरा करें। सही रीडिंग के लिए जन्मतिथि जोड़ें।',
    StringConstants.videoInitTimeout: 'वीडियो इनिशियलाइज़ेशन का समय समाप्त',
    StringConstants.general: 'सामान्य',

    // ── Fortune Screen ───────────────────────────────
    StringConstants.coffeeReading: 'कॉफी रीडिंग',
    StringConstants.yourReading: 'आपकी रीडिंग',
    StringConstants.symbolsDetected: 'पहचाने गए प्रतीक',
    StringConstants.getAnotherReading: 'एक और रीडिंग लें',
    StringConstants.save: 'सहेजें',
    StringConstants.learnMore: 'और जानें',
    StringConstants.saved: 'सहेजा गया',
    StringConstants.yourReadingHasBeenSaved: 'आपकी रीडिंग सहेज दी गई है',
    StringConstants.openingDetailedInfo: 'विस्तृत जानकारी खोली जा रही है...',
    StringConstants.couldNotLoadReading:
        'आपकी रीडिंग लोड नहीं हो सकी। कृपया पुनः प्रयास करें।',

    // ── Reading Categories ───────────────────────────────
    StringConstants.loveReading: '❤️ प्रेम रीडिंग',
    StringConstants.careerReading: '💼 करियर रीडिंग',
    StringConstants.moneyReading: '💰 धन रीडिंग',
    StringConstants.generalReading: '🔮 सामान्य रीडिंग',
    StringConstants.healthReading: '🏥 स्वास्थ्य रीडिंग',
    StringConstants.health: 'स्वास्थ्य',
    StringConstants.familyReading: '👨‍👩‍👧‍👦 परिवार रीडिंग',
    StringConstants.family: 'परिवार',

    // Category Names
    'tarotReading': 'टैरो रीडिंग',
    'coffeeReading': 'कॉफी रीडिंग',
    'katinaFortune': 'कैटरीना फ़ॉर्च्यून',
    'dreamInterpretation': 'सपनों की व्याख्या',

    // Category Subtitles
    'tarotSubtitle': 'मार्गदर्शन के लिए 6 कार्ड चुनें',
    'coffeeSubtitle': 'अपना कॉफी कप अपलोड करें',
    'katinaSubtitle': 'क्रिस्टल बॉल से इनसाइट्स',
    'dreamSubtitle': 'अपने सपनों को समझें',

    // Category Descriptions
    'tarotDescription':
        'टैरो की प्राचीन कला के माध्यम से दिव्य मार्गदर्शन पाएँ। सेल्टिक क्रॉस स्प्रेड में छह कार्ड खींचे जाते हैं जो आपके अतीत, वर्तमान और भविष्य को उजागर करते हैं।',
    'coffeeDescription':
        'प्राचीन तुर्की कॉफी कप फ़ॉर्च्यून टेलिंग। अपने कप की फ़ोटो अपलोड करें और Madame Katina कॉफी के बचे प्रतीकों को पढ़ेंगी।',
    'katinaDescription':
        'Madame Katina की रहस्यमयी क्रिस्टल बॉल में देखें। पाँच पवित्र कार्ड आपके अतीत, वर्तमान और भविष्य का संकेत देते हैं।',
    'dreamDescription':
        'अपने सपनों में छिपे संदेश खोलें। Madame Katina प्राचीन रहस्यवाद और गहरी मनोवैज्ञानिक समझ के साथ आपके सपनों के प्रतीकों की व्याख्या करती हैं।',

    // Category Labels
    'freeDailyReading': 'प्रतिदिन 1 मुफ़्त रीडिंग',
    'tokensRequired': '{count} टोकन',

    // Notifications (duplicate raw keys)
    'notifications': 'सूचनाएँ',
    'noNotifications': 'अभी तक कोई सूचना नहीं',

    // Profile
    'profile': 'प्रोफ़ाइल',
    'updateProfile': 'प्रोफ़ाइल अपडेट करें',
    'settings': 'सेटिंग्स',

    // Errors (raw keys)
    'somethingWentWrong': 'कुछ गलत हो गया',
    'networkError': 'नेटवर्क त्रुटि। कृपया अपना कनेक्शन जाँचें।',
    'sessionExpired': 'सत्र समाप्त हो गया। कृपया फिर से लॉगिन करें।',

    // ── Privacy Policy ───────────────────────────────
    StringConstants.privacyPolicyEN: '''
गोपनीयता नीति – Hocus-Pocus

यह गोपनीयता नीति बताती है कि जब आप सेवा का उपयोग करते हैं, तब हम आपकी जानकारी कैसे एकत्र, उपयोग और साझा करते हैं, और आपके गोपनीयता अधिकार क्या हैं।

Hocus-Pocus का उपयोग करके, आप इस नीति के अनुसार जानकारी के संग्रह और उपयोग से सहमत होते हैं।

1. हम कौन-सी जानकारी एकत्र करते हैं
हम निम्न प्रकार का डेटा एकत्र कर सकते हैं:
- व्यक्तिगत जानकारी (प्रमाणीकरण हेतु ईमेल)
- उपयोग डेटा (ऐप इंटरैक्शन, फीचर उपयोग)
- डिवाइस जानकारी (डिवाइस प्रकार, OS संस्करण)

2. हम आपके डेटा का उपयोग कैसे करते हैं
हम आपके डेटा का उपयोग निम्न के लिए करते हैं:
- सेवा प्रदान करना और बनाए रखना
- उपयोगकर्ता अनुभव बेहतर करना
- आपका खाता प्रबंधित करना
- उपयोग और प्रदर्शन की निगरानी करना

3. AI-जनरेटेड सामग्री
सभी फ़ॉर्च्यून रीडिंग AI द्वारा बनाई जाती हैं और केवल मनोरंजन एवं आत्म-चिंतन हेतु हैं। हम चिकित्सा, कानूनी या वित्तीय पेशेवर सलाह नहीं देते।

4. डेटा साझा करना
हम आपका व्यक्तिगत डेटा बेचते नहीं हैं और सामान्यतः किसी तीसरे पक्ष के साथ साझा नहीं करते, सिवाय:
- कानूनी दायित्वों का पालन करने के लिए
- ऐप सुरक्षा और उपयोगकर्ताओं की सुरक्षा के लिए

5. डेटा सुरक्षा
हम आपके डेटा की सुरक्षा के लिए उचित कदम उठाते हैं, लेकिन इंटरनेट पर कोई भी ट्रांसमिशन 100% सुरक्षित नहीं होता।

6. आपके अधिकार
आपको अधिकार हैं:
- अपने डेटा तक पहुँच
- अपने डेटा को हटाने का अनुरोध
- किसी भी समय सेवा का उपयोग बंद करना

7. कुकीज़ और ट्रैकिंग
ऐप अनुभव बेहतर करने के लिए हम एनालिटिक्स टूल्स का उपयोग कर सकते हैं।

8. बच्चों की गोपनीयता
हमारी सेवा 13 वर्ष से कम आयु के उपयोगकर्ताओं के लिए नहीं है।

9. नीति में बदलाव
हम समय-समय पर इस नीति को अपडेट कर सकते हैं। बदलाव ऐप के भीतर पोस्ट किए जाएँगे।

10. संपर्क करें
यदि आपके कोई प्रश्न हैं, तो हमसे संपर्क करें:
support@hocuspocus.app
''',
  };

  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': _enUs,
    'tr_TR': _trTr,
    'hi_IN': _hiIn,
  };
}
