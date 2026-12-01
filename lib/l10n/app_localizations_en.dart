// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Atlas';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSubtitle => 'How to track workouts and metrics';

  @override
  String get settingsPreferredUnit => 'Preferred unit';

  @override
  String get settingsUnitImperial => 'Pounds and miles';

  @override
  String get settingsUnitMetric => 'Kilos and meters';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get langPortuguese => 'Português';

  @override
  String get langEnglish => 'English';

  @override
  String get langSpanish => 'Español';

  @override
  String get settingsCoachMode => 'Coach mode';

  @override
  String get settingsCoachActive => 'On — coach area available';

  @override
  String get settingsCoachInactive => 'Off';

  @override
  String get settingsCoachArea => 'Coach area';

  @override
  String get settingsCoachAreaSubtitle => 'Students and links';

  @override
  String get settingsLogout => 'Log out';

  @override
  String get settingsLogoutSubtitle => 'Sign out of your account';

  @override
  String get themeLight => 'Light';

  @override
  String get themeSakura => 'Sakura';

  @override
  String get themeSunset => 'Sunset';

  @override
  String get themeArctic => 'Arctic';

  @override
  String get themeCoffee => 'Coffee';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeOcean => 'Ocean';

  @override
  String get themeCyberpunk => 'Cyberpunk 2077';

  @override
  String get themeStorm => 'Storm';

  @override
  String get themeMidnight => 'Midnight';

  @override
  String get authSetupTitle => 'Go ahead and set up\nyour account';

  @override
  String get authSetupSubtitle =>
      'Sign in or sign up to enjoy the best training experience';

  @override
  String get authLogin => 'Login';

  @override
  String get authRegister => 'Register';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authForgotPasswordTitle => 'Reset password';

  @override
  String get authForgotPasswordSubtitle =>
      'Enter the account email. We will send a link to create a new password.';

  @override
  String get authForgotPasswordSend => 'Send link';

  @override
  String get authForgotPasswordSent =>
      'If that account exists, we sent an email with a link to reset your password.';

  @override
  String get authForgotPasswordBack => 'Back to login';

  @override
  String get authVerifyTitle => 'Confirm your email';

  @override
  String authVerifySubtitle(String email) {
    return 'We sent a link to $email. Open the email, tap the link, then come back here.';
  }

  @override
  String get authVerifyResend => 'Resend email';

  @override
  String get authVerifyResent => 'Email sent again.';

  @override
  String get authVerifyAlreadyDone => 'I already verified';

  @override
  String get authVerifyStillPending =>
      'We still don\'t see the confirmation. Open the email link and try again.';

  @override
  String get authVerifySignOut => 'Use another email';

  @override
  String get authEmailHint => 'Email';

  @override
  String get authPasswordHint => 'Password';

  @override
  String get authConfirmPasswordHint => 'Confirm password';

  @override
  String get authOrContinueWith => 'Or continue with';

  @override
  String get authGoogle => 'Google';

  @override
  String get authApple => 'Apple';

  @override
  String get authCreateAccount => 'Create account';

  @override
  String get authLoginEmailTitle => 'Your email';

  @override
  String get authLoginEmailSubtitle => 'Use your account email to sign in.';

  @override
  String get authLoginPasswordTitle => 'Your password';

  @override
  String get authLoginPasswordSubtitle =>
      'If you forgot it, use the button below to reset it.';

  @override
  String get authRegisterEmailTitle => 'Your email';

  @override
  String get authRegisterEmailSubtitle => 'This will be how you access Atlas.';

  @override
  String get authRegisterPasswordTitle => 'Create a password';

  @override
  String get authRegisterPasswordSubtitle => 'Use at least 6 characters.';

  @override
  String get authRegisterConfirmTitle => 'Confirm your password';

  @override
  String get authRegisterConfirmSubtitle => 'Type the same password again.';

  @override
  String get authGetStarted => 'Get Started';

  @override
  String get authWelcomeSlide => 'Welcome to the training revolution';

  @override
  String get onboardingTitle1 => 'Train with purpose';

  @override
  String get onboardingSubtitle1 =>
      'Structured plans for strength, hypertrophy and performance.';

  @override
  String get onboardingTitle2 => 'Track your progress';

  @override
  String get onboardingSubtitle2 => 'Log loads, sets and watch your progress.';

  @override
  String get onboardingTitle3 => 'Consistency wins';

  @override
  String get onboardingSubtitle3 =>
      'Discipline today. Different body tomorrow.';

  @override
  String get signUpStepAccount => 'Account';

  @override
  String get signUpStepProfile => 'Profile';

  @override
  String get signUpStepBody => 'Body';

  @override
  String get signUpTitleAccount => 'Create your account';

  @override
  String get signUpTitleProfile => 'Your profile';

  @override
  String get signUpTitleBody => 'Physical data';

  @override
  String get signUpNameHint => 'Full name';

  @override
  String get signUpUsernameHint => '@username';

  @override
  String get signUpBirthHint => 'Date of birth';

  @override
  String get signUpWeightHint => 'Weight (kg)';

  @override
  String get signUpHeightHint => 'Height (m)';

  @override
  String get signUpGenderHint => 'Gender';

  @override
  String get signUpActivityHint => 'Activity level';

  @override
  String get signUpNext => 'Next';

  @override
  String get signUpFinish => 'Finish';

  @override
  String get signUpBack => 'Back';

  @override
  String get signUpNameTitle => 'What\'s your name?';

  @override
  String get signUpNameSubtitle => 'This is how people will see you on Atlas.';

  @override
  String get signUpUsernameTitle => 'Choose your @';

  @override
  String get signUpUsernameSubtitle => 'A unique name for your profile.';

  @override
  String get signUpBirthTitle => 'When were you born?';

  @override
  String get signUpBirthSubtitle => 'We use your age to adapt workouts.';

  @override
  String get signUpGenderTitle => 'What is your sex?';

  @override
  String get signUpGenderSubtitle => 'This helps estimate your metrics.';

  @override
  String get signUpHeightTitle => 'How tall are you?';

  @override
  String get signUpHeightSubtitle => 'In meters, for example 1.75.';

  @override
  String get signUpWeightTitle => 'What is your weight?';

  @override
  String get signUpWeightSubtitle => 'In kilograms, for example 70.';

  @override
  String get signUpActivityTitle => 'What is your routine like?';

  @override
  String get signUpActivitySubtitle =>
      'Pick the option that best describes your day.';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get genderOther => 'Other';

  @override
  String get activitySedentary => 'Sedentary';

  @override
  String get activityLightly => 'Lightly active';

  @override
  String get activityModerately => 'Moderately active';

  @override
  String get activityVery => 'Very active';

  @override
  String get activityExtremely => 'Extremely active';

  @override
  String get validationNameRequired => 'Enter your name';

  @override
  String get validationNameMin => 'Name must be at least 3 characters';

  @override
  String get validationNameMax => 'Name must be at most 80 characters';

  @override
  String get validationNameInvalid => 'Enter a valid name';

  @override
  String get validationEmailRequired => 'Enter your email';

  @override
  String get validationEmailInvalid => 'Enter a valid email';

  @override
  String get validationPasswordRequired => 'Enter your password';

  @override
  String get validationPasswordMin => 'Password must be at least 6 characters';

  @override
  String get validationPasswordMax => 'Password must be at most 72 characters';

  @override
  String get validationConfirmRequired => 'Confirm your password';

  @override
  String get validationConfirmMismatch => 'Passwords do not match';

  @override
  String get validationBirthRequired => 'Enter your date of birth';

  @override
  String get validationBirthInvalid => 'Invalid date';

  @override
  String get validationBirthFuture => 'Date cannot be in the future';

  @override
  String get validationBirthInvalidRange => 'Enter a valid date of birth';

  @override
  String get validationAgeMin => 'Minimum age is 15';

  @override
  String get validationWeightRequired => 'Enter your weight';

  @override
  String get validationWeightNumeric => 'Enter a numeric weight';

  @override
  String get validationWeightRange => 'Weight must be between 30 and 300 kg';

  @override
  String get validationHeightRequired => 'Enter your height';

  @override
  String get validationHeightNumeric => 'Enter a numeric height';

  @override
  String get validationHeightRange => 'Height must be between 1.00 and 2.50 m';

  @override
  String get validationGenderRequired => 'Select gender';

  @override
  String get validationActivityRequired => 'Select activity level';

  @override
  String get validationUsernameRequired => 'Enter your @';

  @override
  String get validationUsernameMin => '@ must be at least 3 characters';

  @override
  String get validationUsernameMax => '@ must be at most 30 characters';

  @override
  String get validationUsernameChars =>
      'Use only lowercase letters, numbers, . and _';

  @override
  String get validationUsernameInvalid => 'Enter a valid @';

  @override
  String get validationUsernameTaken => 'This @ is already taken.';

  @override
  String get claimUsernameTitle => 'Choose your @';

  @override
  String get claimUsernameSave => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get continueAction => 'Continue';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get share => 'Share';

  @override
  String get copyLink => 'Copy link';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get search => 'Search';

  @override
  String get notAuthenticated => 'Not signed in';

  @override
  String get loading => 'Loading…';

  @override
  String get errorGeneric => 'Something went wrong';

  @override
  String get widgetStreak => 'Streak';

  @override
  String get widgetVolume => 'Volume';

  @override
  String get widgetFrequency => 'Frequency';

  @override
  String get widgetPrs => 'PRs';

  @override
  String get widgetDuration => 'Duration';

  @override
  String get widgetStreakSubtitle => 'Consecutive training days';

  @override
  String get widgetVolumeSubtitle => 'Total volume per week';

  @override
  String get widgetFrequencySubtitle => 'Workouts this week and month';

  @override
  String get widgetPrsSubtitle => 'Recent best lifts';

  @override
  String get widgetDurationSubtitle => 'Average workout time';

  @override
  String get widgetAddStreak => 'Add a streak to your dashboard';

  @override
  String get widgetAddVolume => 'Add weekly volume to your dashboard';

  @override
  String get widgetAddFrequency => 'Add frequency to your dashboard';

  @override
  String get widgetAddPrs => 'Add PRs to your dashboard';

  @override
  String get widgetAddDuration => 'Add duration to your dashboard';

  @override
  String get widgetTrackStreak => 'Track how consistent you stay.';

  @override
  String get widgetTrackVolume => 'See how much work you put in.';

  @override
  String get widgetTrackFrequency => 'Follow how often you train.';

  @override
  String get widgetTrackPrs => 'Celebrate your best lifts.';

  @override
  String get widgetTrackDuration => 'Know how long sessions last.';

  @override
  String get widgetNotLogged => 'Not logged';

  @override
  String get widgetThisMonth => 'This month';

  @override
  String get widgetAvgPerWeek => 'Avg/week';

  @override
  String get widgetWeeklyVolume => 'Weekly volume';

  @override
  String get widgetAvgSession => 'Average session';

  @override
  String get widgetDaysStreak => 'days streak';

  @override
  String get widgetDayStreak => 'day streak';

  @override
  String widgetBestStreak(int count) {
    return 'Best: $count';
  }

  @override
  String get widgetPersonalRecords => 'Personal records';

  @override
  String get widgetNoPrsYet => 'No PRs yet';

  @override
  String widgetMonthCount(int count) {
    return '$count this month';
  }

  @override
  String get widgetCreateTitle => 'Create a widget';

  @override
  String get widgetCreateSubtitle => 'Choose what to show on your Home.';

  @override
  String get widgetStyleNumber => 'Number';

  @override
  String get widgetStyleChart => 'Chart';

  @override
  String get widgetStyleList => 'List';

  @override
  String get widgetStyleCalendar => 'Calendar';

  @override
  String get widgetRename => 'Rename';

  @override
  String get widgetChangeStyle => 'Change style';

  @override
  String get widgetChangeSize => 'Change size';

  @override
  String get widgetNameHint => 'Widget name';

  @override
  String get widgetStyleTitle => 'Style';

  @override
  String get widgetApplySize => 'Apply size';

  @override
  String get widgetAddToWorkouts => 'Add to Workouts';

  @override
  String get addSheetWorkout => 'Workout';

  @override
  String get addSheetWorkoutSubtitle => 'Create a new workout';

  @override
  String get addSheetRoutine => 'Tailored routine';

  @override
  String get addSheetRoutineSubtitle => 'Get a gym routine from us';

  @override
  String get addSheetMetrics => 'Body metrics';

  @override
  String get addSheetMetricsSubtitle => 'Track changes over time';

  @override
  String get addSheetFolder => 'Folder';

  @override
  String get addSheetFolderSubtitle => 'Group things on the dash';

  @override
  String addSheetComingSoon(String label) {
    return '$label coming soon';
  }

  @override
  String get homeWorkouts => 'Workouts';

  @override
  String get feedTitle => 'Feed';

  @override
  String get feedDiscover => 'Discover';

  @override
  String get feedFriends => 'Following';

  @override
  String get feedLoginRequired => 'Sign in to see your posts.';

  @override
  String get feedCommentsSoon => 'Comments coming soon';

  @override
  String get feedShareTitle => 'Post workout';

  @override
  String get feedKeepPrivate => 'Keep private';

  @override
  String get feedPublish => 'Post';

  @override
  String get feedCaptionHint => 'How did your workout go?';

  @override
  String get feedAddPhotos => 'Add a photo';

  @override
  String get feedPhotoGallery => 'Gallery';

  @override
  String get feedTakePhoto => 'Take photo';

  @override
  String get feedPostFailed => 'Couldn\'t publish. Try again.';

  @override
  String get feedPostUploadFailed =>
      'Couldn\'t upload the photos. Check your connection and try again.';

  @override
  String get feedPostPhotoTooLarge =>
      'One of the photos is too large. Pick another or retake it.';

  @override
  String get feedShareDate => 'Date';

  @override
  String get feedShareVisibility => 'Visibility';

  @override
  String get feedVisibilityEveryone => 'Everyone';

  @override
  String get feedVisibilityOnlyMe => 'Only me';

  @override
  String get feedDiscardWorkout => 'Discard workout';

  @override
  String get feedDiscardDialogTitle => 'Are you sure?';

  @override
  String get feedDiscardDialogMessage =>
      'What do you want to do with this workout?';

  @override
  String get feedPostPrivate => 'Post privately';

  @override
  String get feedDiscardConfirm => 'Discard';

  @override
  String get feedDiscardCancel => 'Cancel';

  @override
  String get feedWorkoutNameHint => 'Workout name';

  @override
  String get feedStatSets => 'Sets';

  @override
  String get feedFollowingEmpty => 'Follow someone to see their workouts here.';

  @override
  String get feedCommentsTitle => 'Comments';

  @override
  String get feedCommentHint => 'Comment';

  @override
  String get feedCommentsEmpty => 'No comments yet';

  @override
  String get feedFollow => 'Follow';

  @override
  String get feedFollowingAction => 'Following';

  @override
  String get feedSearchPeople => 'Find people';

  @override
  String get feedSearchHint => 'Name or username';

  @override
  String get feedTimeAgoNow => 'just now';

  @override
  String feedTimeAgoMinutes(int count) {
    return '${count}m ago';
  }

  @override
  String feedTimeAgoHours(int count) {
    return '${count}h ago';
  }

  @override
  String feedTimeAgoDays(int count) {
    return '${count}d ago';
  }

  @override
  String get feedStatTime => 'Time';

  @override
  String get feedStatVolume => 'Volume';

  @override
  String feedLikedBy(String name) {
    return 'Liked by $name';
  }

  @override
  String feedLikedByOthers(String name) {
    return 'Liked by $name and others';
  }

  @override
  String get messagesTitle => 'Messages';

  @override
  String get messagesGeneral => 'General';

  @override
  String get messagesCommunity => 'Community';

  @override
  String get messagesNewCommunity => 'New community';

  @override
  String get messagesSearchHint => 'Person or community name';

  @override
  String get messagesMessageHint => 'Message';

  @override
  String messagesMembers(int count) {
    return '$count members';
  }

  @override
  String messagesInviteTitle(String title) {
    return 'Invite to $title';
  }

  @override
  String get messagesScan => 'Scan';

  @override
  String get messagesCoachLinkCreated => 'Coach link created';

  @override
  String get messagesActionFailed => 'Couldn\'t finish. Try again.';

  @override
  String get chatTitle => 'Chat';

  @override
  String get workoutsTitle => 'Routines';

  @override
  String get workoutsStartEmpty => 'Empty Workout';

  @override
  String get workoutsSavedRoutines => 'Saved routines';

  @override
  String get workoutsNoRoutines => 'No saved routines yet.';

  @override
  String workoutsExerciseCount(int count) {
    return '$count exercises';
  }

  @override
  String workoutsDurationRange(int low, int high) {
    return '$low - $high min';
  }

  @override
  String get workoutsNoExercises => 'No exercises in this workout yet.';

  @override
  String get workoutsNewRoutine => 'New routine';

  @override
  String get workoutsExercises => 'Exercises';

  @override
  String get workoutsSearchExercise => 'Search exercise';

  @override
  String get workoutsExerciseNameHint => 'Exercise name';

  @override
  String get workoutsFolderHint => 'e.g. Morning workouts';

  @override
  String get workoutsInProgress => 'In progress';

  @override
  String get workoutsDiscardTitle => 'Discard workout?';

  @override
  String get workoutsDiscardBody => 'This action cannot be undone.';

  @override
  String get workoutsDiscard => 'Discard';

  @override
  String get workoutsFinish => 'Finish';

  @override
  String get workoutsAddSet => 'Add set';

  @override
  String get workoutsAddExercise => 'Add exercise';

  @override
  String get workoutsSet => 'SET';

  @override
  String get workoutsPrevious => 'PREVIOUS';

  @override
  String get workoutsKg => 'KG';

  @override
  String get workoutsReps => 'REPS';

  @override
  String workoutsRest(int minutes, int seconds) {
    return 'Rest: ${minutes}m ${seconds}s';
  }

  @override
  String get workoutsVolume => 'Volume';

  @override
  String get workoutsSets => 'Sets';

  @override
  String get workoutsDeleted => 'Workout deleted';

  @override
  String get workoutsAssignedByCoach => 'Assigned by coach';

  @override
  String get workoutsNotFound => 'Workout not found';

  @override
  String get workoutsGetStarted => 'Slide to start';

  @override
  String get calendarLoginRequired => 'Sign in to see history.';

  @override
  String get calendarThisWeek => 'This week';

  @override
  String get calendarThisMonth => 'This month';

  @override
  String get calendarWeeklyAvg => 'Weekly avg';

  @override
  String get profileWorkouts => 'Workouts';

  @override
  String get profileFollowers => 'Followers';

  @override
  String get profileFollowing => 'Following';

  @override
  String get profileShare => 'Share profile';

  @override
  String get profileDuplicate => 'Duplicate';

  @override
  String get profileFollow => 'Follow';

  @override
  String get profileCustomizeBanner => 'Customize cover';

  @override
  String get profileChoosePhoto => 'Choose photo';

  @override
  String get profileBannerPresets => 'Colors';

  @override
  String get profileClearPhoto => 'Remove photo';

  @override
  String get profileBannerUpdated => 'Cover updated';

  @override
  String get profileBannerError => 'Could not update cover';

  @override
  String get profileEditTitle => 'Edit profile';

  @override
  String get profileEditSave => 'Save';

  @override
  String get profileEditPhoto => 'Change photo';

  @override
  String get profileEditSaved => 'Profile updated';

  @override
  String get profileEditError => 'Could not save profile';

  @override
  String get coachTitle => 'Coach';

  @override
  String get coachMyStudents => 'My students';

  @override
  String get coachGenerateQr => 'Generate QR Code';

  @override
  String get coachGenerateNewQr => 'Generate new coach QR';

  @override
  String get coachGenerateNew => 'Generate new';

  @override
  String get coachLinkStudent => 'Link student';

  @override
  String get coachScanInvite => 'Scan invite';

  @override
  String get coachLinkSuccess => 'Link created successfully';

  @override
  String get coachAssignWorkout => 'Assign workout';

  @override
  String get coachAssign => 'Assign';

  @override
  String get coachAssigned => 'Workout assigned';

  @override
  String get coachOpenScanner => 'Open scanner';

  @override
  String get coachStudentNotFound => 'Student not found';

  @override
  String coachWorkoutsCount(int count) {
    return '$count workouts';
  }

  @override
  String get commonMin => 'min';

  @override
  String get commonKg => 'kg';

  @override
  String get addTitle => 'Add';

  @override
  String get addSubtitle =>
      'Create workouts, get a tailored workout routine and add widgets to your dashboard.';

  @override
  String get addActionCreate => 'Create';

  @override
  String get addActionGet => 'Get';

  @override
  String get addActionAdd => 'Add';

  @override
  String get emptyWorkoutName => 'Empty Workout';

  @override
  String get widgetNameTitle => 'Name';

  @override
  String get widgetNameCustomize => 'Customize the name if you like';

  @override
  String get swipeToDelete => 'Swipe to delete >>';

  @override
  String get addNotesHint => 'Add notes...';

  @override
  String get calendarDone => 'Done';

  @override
  String get calendarPlanned => 'Planned';

  @override
  String get calendarEmptyDay => 'No workouts on this day';

  @override
  String get messagesEmpty => 'No conversations yet';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get feedEmpty => 'No posts yet';

  @override
  String get seeAllExercises => 'See all exercises';

  @override
  String get profileRecent => 'Recent';

  @override
  String get coachHistory => 'History';

  @override
  String get coachWorkout => 'Coach workout';

  @override
  String get coachNoStudents => 'No linked students';

  @override
  String get myRoutine => 'My routine';

  @override
  String get routine => 'Routine';

  @override
  String get localCatalog => 'Local catalog';

  @override
  String get saving => 'Saving…';

  @override
  String get remove => 'Remove';

  @override
  String get routinePresetCustom => 'Custom';

  @override
  String get routineCreateTitle => 'Create a workout';

  @override
  String get routineCreateSubtitle => 'We\'ll help you pick exercises later.';

  @override
  String routineCreateNamedTitle(String name) {
    return 'Create a $name workout';
  }

  @override
  String get routinePresetCustomTitle => 'Create from scratch';

  @override
  String get routinePresetCustomSubtitle =>
      'Pick any combination of targets you want';

  @override
  String routinePresetAlreadyExists(String name) {
    return '$name is in your workouts already';
  }

  @override
  String get routineNameTitle => 'Name';

  @override
  String get routineNameSubtitle => 'Customize the name if you like.';

  @override
  String get routineNameRequired => 'Enter a routine name';

  @override
  String get routineExerciseNote => 'Note';

  @override
  String get routineExerciseNoteHint => 'Type anything...';

  @override
  String get routineExerciseSetsHint => 'Fill in weight and reps for each set';

  @override
  String get settingsIntensityTitle => 'Set intensity';

  @override
  String get settingsIntensityNone => 'Off';

  @override
  String get settingsIntensityRpe => 'RPE';

  @override
  String get settingsIntensityRir => 'RIR';

  @override
  String get settingsIntensitySubtitleNone => 'Weight and reps only';

  @override
  String get settingsIntensitySubtitleRpe => 'Show RPE column';

  @override
  String get settingsIntensitySubtitleRir => 'Show RIR column';

  @override
  String get workoutsLb => 'LB';

  @override
  String get workoutsRpe => 'RPE';

  @override
  String get workoutsRir => 'RIR';

  @override
  String routineRestTimerLabel(String time) {
    return 'Rest timer: $time';
  }

  @override
  String get routineDefaultRestTitle => 'Default rest timer';

  @override
  String get routinePreferencesTitle => 'Workout preferences';

  @override
  String get routineSaved => 'Routine saved';

  @override
  String get routineUpdated => 'Routine updated';

  @override
  String get routineDeleted => 'Routine deleted';

  @override
  String get routineDeleteConfirmTitle => 'Delete routine?';

  @override
  String get routineDeleteConfirmBody =>
      'This removes the saved routine. Past workouts stay in history.';

  @override
  String get routineEditName => 'Edit name';

  @override
  String get routineEditSchedule => 'Edit schedule';

  @override
  String get routineSaveAsTitle => 'Save as routine?';

  @override
  String get routineSaveAsBody =>
      'Keep these exercises as a saved routine for next time.';

  @override
  String get routineSaveAsConfirm => 'Save routine';

  @override
  String get routineSignInRequired => 'Sign in to create a routine';

  @override
  String get routineAddExercises => 'Add exercises';

  @override
  String get routineAddExercisesFirst => 'Add at least one exercise to start';

  @override
  String get routineBuilderEmptyHint =>
      'Set up this workout by adding some exercises to it';

  @override
  String get routineCustomWorkout => 'Custom workout';

  @override
  String get routineStart => 'Start';

  @override
  String routineSetCount(int count) {
    return '$count sets';
  }

  @override
  String get routineScheduleNone => 'None';

  @override
  String get routineScheduleWeekdays => 'Weekdays';

  @override
  String get routineScheduleFrequency => 'Frequency';

  @override
  String get routineScheduleNoneTitle => 'No schedule';

  @override
  String get routineScheduleNoneBody =>
      'You can create this routine without a recurring day. Start it whenever you want.';

  @override
  String get routineScheduleThis => 'this';

  @override
  String get routineScheduleWeekdaysPromptPrefix => 'On which ';

  @override
  String get routineScheduleWeekdaysPromptBold => 'days of the week';

  @override
  String routineScheduleWeekdaysPromptSuffix(String name) {
    return ' do you plan to do $name workouts?';
  }

  @override
  String get routineScheduleWeekdaysHint => 'Pick weekdays to repeat this on.';

  @override
  String routineScheduleWorkOnDays(String days) {
    return 'Work on this on $days';
  }

  @override
  String get routineScheduleFrequencyPromptPrefix => 'How many ';

  @override
  String get routineScheduleFrequencyPromptBold => 'days of rest';

  @override
  String routineScheduleFrequencyPromptSuffix(String name) {
    return ' do you need between $name workouts?';
  }

  @override
  String get routineScheduleWorkPrefix => 'Work on this ';

  @override
  String get routineScheduleEveryDay => 'every day';

  @override
  String routineScheduleEveryNDays(int days) {
    return 'every $days days';
  }

  @override
  String get weekdaySunday => 'Sunday';

  @override
  String get weekdayMonday => 'Monday';

  @override
  String get weekdayTuesday => 'Tuesday';

  @override
  String get weekdayWednesday => 'Wednesday';

  @override
  String get weekdayThursday => 'Thursday';

  @override
  String get weekdayFriday => 'Friday';

  @override
  String get weekdaySaturday => 'Saturday';

  @override
  String get setTypeTitle => 'Set type';

  @override
  String get setTypeWarmUp => 'Warm-up';

  @override
  String get setTypeWork => 'Normal';

  @override
  String get setTypeFailure => 'Failure';

  @override
  String get setTypeDrop => 'Dropset';

  @override
  String get setTypeBackoff => 'Backoff';

  @override
  String get calendarScheduledRoutine => 'Scheduled routine';

  @override
  String workoutsRestCountdown(String minutes, String seconds) {
    return 'Rest $minutes:$seconds';
  }

  @override
  String get authUsernameAlreadyOwned =>
      'You already have an @. It cannot be changed.';

  @override
  String get authUsernameSaveFailed => 'This @ is taken or could not be saved.';

  @override
  String get authUsernameReserveFailed => 'Could not reserve the @. Try again.';

  @override
  String get authWeakPassword => 'Password is too weak!';

  @override
  String get authEmailInUse => 'This email is already registered';

  @override
  String get authUserNotFound => 'Email not found. Please sign up.';

  @override
  String get authWrongPassword => 'Incorrect password. Try again';

  @override
  String get authInvalidCredential => 'Incorrect email or password.';

  @override
  String get authInvalidEmail => 'Invalid email';

  @override
  String get authUserDisabled => 'This account has been disabled.';

  @override
  String get authTooManyRequests => 'Too many attempts. Try again later.';

  @override
  String get authNetworkFailed =>
      'No internet connection. Check your network and try again.';

  @override
  String get authAccountExistsDifferent =>
      'An account already exists with this email using another sign-in method.';

  @override
  String get authGenericError => 'Authentication error. Try again.';

  @override
  String get authGoogleFailed => 'Google sign-in failed.';

  @override
  String get authGoogleCancelled => 'Google sign-in cancelled or unavailable.';

  @override
  String get authAppleFailed => 'Apple sign-in failed.';

  @override
  String get authAppleUnavailable =>
      'Apple sign-in unavailable on this device.';

  @override
  String get authAppleTokenFailed => 'Could not get the Apple token.';
}
