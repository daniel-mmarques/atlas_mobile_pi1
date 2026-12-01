// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Atlas';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsSubtitle => 'Cómo seguir entrenamientos y métricas';

  @override
  String get settingsPreferredUnit => 'Unidad preferida';

  @override
  String get settingsUnitImperial => 'Libras y millas';

  @override
  String get settingsUnitMetric => 'Kilos y metros';

  @override
  String get settingsAppearance => 'Apariencia';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get langPortuguese => 'Português';

  @override
  String get langEnglish => 'English';

  @override
  String get langSpanish => 'Español';

  @override
  String get settingsCoachMode => 'Modo coach';

  @override
  String get settingsCoachActive => 'Activo — área de coach disponible';

  @override
  String get settingsCoachInactive => 'Desactivado';

  @override
  String get settingsCoachArea => 'Área del coach';

  @override
  String get settingsCoachAreaSubtitle => 'Alumnos y vínculos';

  @override
  String get settingsLogout => 'Cerrar sesión';

  @override
  String get settingsLogoutSubtitle => 'Salir de tu cuenta';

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
  String get authSetupTitle => 'Configura\ntu cuenta';

  @override
  String get authSetupSubtitle =>
      'Inicia sesión o regístrate para la mejor experiencia de entrenamiento';

  @override
  String get authLogin => 'Entrar';

  @override
  String get authRegister => 'Registrarse';

  @override
  String get authForgotPassword => '¿Olvidaste la contraseña?';

  @override
  String get authForgotPasswordTitle => 'Restablecer contraseña';

  @override
  String get authForgotPasswordSubtitle =>
      'Introduce el email de la cuenta. Enviaremos un enlace para crear una nueva contraseña.';

  @override
  String get authForgotPasswordSend => 'Enviar enlace';

  @override
  String get authForgotPasswordSent =>
      'Si esa cuenta existe, enviamos un email con el enlace para restablecer la contraseña.';

  @override
  String get authForgotPasswordBack => 'Volver al inicio de sesión';

  @override
  String get authVerifyTitle => 'Confirma tu email';

  @override
  String authVerifySubtitle(String email) {
    return 'Enviamos un enlace a $email. Abre el email, pulsa el enlace y vuelve aquí.';
  }

  @override
  String get authVerifyResend => 'Reenviar email';

  @override
  String get authVerifyResent => 'Email reenviado.';

  @override
  String get authVerifyAlreadyDone => 'Ya verifiqué';

  @override
  String get authVerifyStillPending =>
      'Aún no detectamos la confirmación. Abre el enlace del email e inténtalo de nuevo.';

  @override
  String get authVerifySignOut => 'Usar otro email';

  @override
  String get authEmailHint => 'Email';

  @override
  String get authPasswordHint => 'Contraseña';

  @override
  String get authConfirmPasswordHint => 'Confirmar contraseña';

  @override
  String get authOrContinueWith => 'O continúa con';

  @override
  String get authGoogle => 'Google';

  @override
  String get authApple => 'Apple';

  @override
  String get authCreateAccount => 'Crear cuenta';

  @override
  String get authLoginEmailTitle => 'Tu correo';

  @override
  String get authLoginEmailSubtitle =>
      'Usa el correo de tu cuenta para entrar.';

  @override
  String get authLoginPasswordTitle => 'Tu contraseña';

  @override
  String get authLoginPasswordSubtitle =>
      'Si la olvidaste, usa el botón de abajo para restablecerla.';

  @override
  String get authRegisterEmailTitle => 'Tu correo';

  @override
  String get authRegisterEmailSubtitle => 'Será tu acceso a Atlas.';

  @override
  String get authRegisterPasswordTitle => 'Crea una contraseña';

  @override
  String get authRegisterPasswordSubtitle => 'Usa al menos 6 caracteres.';

  @override
  String get authRegisterConfirmTitle => 'Confirma la contraseña';

  @override
  String get authRegisterConfirmSubtitle =>
      'Escribe la misma contraseña otra vez.';

  @override
  String get authGetStarted => 'Empezar';

  @override
  String get authWelcomeSlide => 'Bienvenido a la revolución del entrenamiento';

  @override
  String get onboardingTitle1 => 'Entrena con método';

  @override
  String get onboardingSubtitle1 =>
      'Planes estructurados para fuerza, hipertrofia y rendimiento.';

  @override
  String get onboardingTitle2 => 'Sigue tu evolución';

  @override
  String get onboardingSubtitle2 =>
      'Registra cargas, series y mira tu progreso.';

  @override
  String get onboardingTitle3 => 'La constancia da resultados';

  @override
  String get onboardingSubtitle3 => 'Disciplina hoy. Cuerpo distinto mañana.';

  @override
  String get signUpStepAccount => 'Cuenta';

  @override
  String get signUpStepProfile => 'Perfil';

  @override
  String get signUpStepBody => 'Cuerpo';

  @override
  String get signUpTitleAccount => 'Crea tu cuenta';

  @override
  String get signUpTitleProfile => 'Tu perfil';

  @override
  String get signUpTitleBody => 'Datos físicos';

  @override
  String get signUpNameHint => 'Nombre completo';

  @override
  String get signUpUsernameHint => '@username';

  @override
  String get signUpBirthHint => 'Fecha de nacimiento';

  @override
  String get signUpWeightHint => 'Peso (kg)';

  @override
  String get signUpHeightHint => 'Altura (m)';

  @override
  String get signUpGenderHint => 'Sexo';

  @override
  String get signUpActivityHint => 'Nivel de actividad';

  @override
  String get signUpNext => 'Siguiente';

  @override
  String get signUpFinish => 'Finalizar';

  @override
  String get signUpBack => 'Volver';

  @override
  String get signUpNameTitle => '¿Cómo te llamas?';

  @override
  String get signUpNameSubtitle => 'Así te verán las personas en Atlas.';

  @override
  String get signUpUsernameTitle => 'Elige tu @';

  @override
  String get signUpUsernameSubtitle => 'Un nombre único para tu perfil.';

  @override
  String get signUpBirthTitle => '¿Cuándo naciste?';

  @override
  String get signUpBirthSubtitle =>
      'Usamos la edad para adaptar los entrenamientos.';

  @override
  String get signUpGenderTitle => '¿Cuál es tu sexo?';

  @override
  String get signUpGenderSubtitle => 'Esto ayuda a estimar tus métricas.';

  @override
  String get signUpHeightTitle => '¿Cuánto mides?';

  @override
  String get signUpHeightSubtitle => 'En metros, por ejemplo 1,75.';

  @override
  String get signUpWeightTitle => '¿Cuánto pesas?';

  @override
  String get signUpWeightSubtitle => 'En kilos, por ejemplo 70.';

  @override
  String get signUpActivityTitle => '¿Cómo es tu rutina?';

  @override
  String get signUpActivitySubtitle =>
      'Elige la opción que mejor describe tu día.';

  @override
  String get genderMale => 'Masculino';

  @override
  String get genderFemale => 'Femenino';

  @override
  String get genderOther => 'Otro';

  @override
  String get activitySedentary => 'Sedentario';

  @override
  String get activityLightly => 'Poco activo';

  @override
  String get activityModerately => 'Moderadamente activo';

  @override
  String get activityVery => 'Muy activo';

  @override
  String get activityExtremely => 'Extremadamente activo';

  @override
  String get validationNameRequired => 'Introduce tu nombre';

  @override
  String get validationNameMin => 'El nombre debe tener al menos 3 caracteres';

  @override
  String get validationNameMax =>
      'El nombre debe tener como máximo 80 caracteres';

  @override
  String get validationNameInvalid => 'Introduce un nombre válido';

  @override
  String get validationEmailRequired => 'Introduce el email';

  @override
  String get validationEmailInvalid => 'Introduce un email válido';

  @override
  String get validationPasswordRequired => 'Introduce la contraseña';

  @override
  String get validationPasswordMin =>
      'La contraseña debe tener al menos 6 caracteres';

  @override
  String get validationPasswordMax =>
      'La contraseña debe tener como máximo 72 caracteres';

  @override
  String get validationConfirmRequired => 'Confirma la contraseña';

  @override
  String get validationConfirmMismatch => 'Las contraseñas no coinciden';

  @override
  String get validationBirthRequired => 'Introduce tu fecha de nacimiento';

  @override
  String get validationBirthInvalid => 'Fecha inválida';

  @override
  String get validationBirthFuture => 'La fecha no puede ser futura';

  @override
  String get validationBirthInvalidRange =>
      'Introduce una fecha de nacimiento válida';

  @override
  String get validationAgeMin => 'La edad mínima es 15 años';

  @override
  String get validationWeightRequired => 'Introduce tu peso';

  @override
  String get validationWeightNumeric => 'Introduce un peso numérico';

  @override
  String get validationWeightRange => 'El peso debe estar entre 30 y 300 kg';

  @override
  String get validationHeightRequired => 'Introduce tu altura';

  @override
  String get validationHeightNumeric => 'Introduce una altura numérica';

  @override
  String get validationHeightRange =>
      'La altura debe estar entre 1,00 y 2,50 m';

  @override
  String get validationGenderRequired => 'Selecciona el sexo';

  @override
  String get validationActivityRequired => 'Selecciona el nivel de actividad';

  @override
  String get validationUsernameRequired => 'Introduce tu @';

  @override
  String get validationUsernameMin => 'El @ debe tener al menos 3 caracteres';

  @override
  String get validationUsernameMax =>
      'El @ debe tener como máximo 30 caracteres';

  @override
  String get validationUsernameChars => 'Usa solo minúsculas, números, . y _';

  @override
  String get validationUsernameInvalid => 'Introduce un @ válido';

  @override
  String get validationUsernameTaken => 'Este @ ya está en uso.';

  @override
  String get claimUsernameTitle => 'Elige tu @';

  @override
  String get claimUsernameSave => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get continueAction => 'Continuar';

  @override
  String get delete => 'Eliminar';

  @override
  String get edit => 'Editar';

  @override
  String get share => 'Compartir';

  @override
  String get copyLink => 'Copiar enlace';

  @override
  String get linkCopied => 'Enlace copiado';

  @override
  String get search => 'Buscar';

  @override
  String get notAuthenticated => 'No autenticado';

  @override
  String get loading => 'Cargando…';

  @override
  String get errorGeneric => 'Algo salió mal';

  @override
  String get widgetStreak => 'Racha';

  @override
  String get widgetVolume => 'Volumen';

  @override
  String get widgetFrequency => 'Frecuencia';

  @override
  String get widgetPrs => 'PRs';

  @override
  String get widgetDuration => 'Duración';

  @override
  String get widgetStreakSubtitle => 'Días consecutivos entrenando';

  @override
  String get widgetVolumeSubtitle => 'Volumen total por semana';

  @override
  String get widgetFrequencySubtitle => 'Entrenamientos de la semana y el mes';

  @override
  String get widgetPrsSubtitle => 'Mejores cargas recientes';

  @override
  String get widgetDurationSubtitle => 'Tiempo medio por entrenamiento';

  @override
  String get widgetAddStreak => 'Añadir racha al panel';

  @override
  String get widgetAddVolume => 'Añadir volumen semanal al panel';

  @override
  String get widgetAddFrequency => 'Añadir frecuencia al panel';

  @override
  String get widgetAddPrs => 'Añadir PRs al panel';

  @override
  String get widgetAddDuration => 'Añadir duración al panel';

  @override
  String get widgetTrackStreak => 'Sigue tu constancia.';

  @override
  String get widgetTrackVolume => 'Mira cuánto trabajo haces.';

  @override
  String get widgetTrackFrequency => 'Mira con qué frecuencia entrenas.';

  @override
  String get widgetTrackPrs => 'Celebra tus mejores cargas.';

  @override
  String get widgetTrackDuration => 'Sabe cuánto duran las sesiones.';

  @override
  String get widgetNotLogged => 'Sin registro';

  @override
  String get widgetThisMonth => 'Este mes';

  @override
  String get widgetAvgPerWeek => 'Media/sem';

  @override
  String get widgetWeeklyVolume => 'Volumen semanal';

  @override
  String get widgetAvgSession => 'Sesión media';

  @override
  String get widgetDaysStreak => 'días de racha';

  @override
  String get widgetDayStreak => 'día de racha';

  @override
  String widgetBestStreak(int count) {
    return 'Mejor: $count';
  }

  @override
  String get widgetPersonalRecords => 'Récords personales';

  @override
  String get widgetNoPrsYet => 'Sin PRs aún';

  @override
  String widgetMonthCount(int count) {
    return '$count este mes';
  }

  @override
  String get widgetCreateTitle => 'Crear un widget';

  @override
  String get widgetCreateSubtitle => 'Elige qué mostrar en tu Home.';

  @override
  String get widgetStyleNumber => 'Número';

  @override
  String get widgetStyleChart => 'Gráfico';

  @override
  String get widgetStyleList => 'Lista';

  @override
  String get widgetStyleCalendar => 'Calendario';

  @override
  String get widgetRename => 'Renombrar';

  @override
  String get widgetChangeStyle => 'Cambiar estilo';

  @override
  String get widgetChangeSize => 'Cambiar tamaño';

  @override
  String get widgetNameHint => 'Nombre del widget';

  @override
  String get widgetStyleTitle => 'Estilo';

  @override
  String get widgetApplySize => 'Aplicar tamaño';

  @override
  String get widgetAddToWorkouts => 'Añadir a entrenamientos';

  @override
  String get addSheetWorkout => 'Entrenamiento';

  @override
  String get addSheetWorkoutSubtitle => 'Crear un nuevo entrenamiento';

  @override
  String get addSheetRoutine => 'Rutina a medida';

  @override
  String get addSheetRoutineSubtitle => 'Recibe una rutina de gimnasio';

  @override
  String get addSheetMetrics => 'Métricas corporales';

  @override
  String get addSheetMetricsSubtitle => 'Sigue los cambios con el tiempo';

  @override
  String get addSheetFolder => 'Carpeta';

  @override
  String get addSheetFolderSubtitle => 'Agrupa elementos en el panel';

  @override
  String addSheetComingSoon(String label) {
    return '$label próximamente';
  }

  @override
  String get homeWorkouts => 'Entrenamientos';

  @override
  String get feedTitle => 'Feed';

  @override
  String get feedDiscover => 'Descubrir';

  @override
  String get feedFriends => 'Siguiendo';

  @override
  String get feedLoginRequired => 'Inicia sesión para ver tus publicaciones.';

  @override
  String get feedCommentsSoon => 'Comentarios próximamente';

  @override
  String get feedShareTitle => 'Publicar entrenamiento';

  @override
  String get feedKeepPrivate => 'Mantener privado';

  @override
  String get feedPublish => 'Publicar';

  @override
  String get feedCaptionHint => '¿Cómo te fue el entrenamiento?';

  @override
  String get feedAddPhotos => 'Añadir foto';

  @override
  String get feedPhotoGallery => 'Galería';

  @override
  String get feedTakePhoto => 'Tomar foto';

  @override
  String get feedPostFailed => 'No se pudo publicar. Inténtalo de nuevo.';

  @override
  String get feedPostUploadFailed =>
      'No se pudieron subir las fotos. Revisa la conexión e inténtalo de nuevo.';

  @override
  String get feedPostPhotoTooLarge =>
      'Una de las fotos es demasiado grande. Elige otra o vuelve a tomarla.';

  @override
  String get feedShareDate => 'Fecha';

  @override
  String get feedShareVisibility => 'Visibilidad';

  @override
  String get feedVisibilityEveryone => 'Todos';

  @override
  String get feedVisibilityOnlyMe => 'Solo yo';

  @override
  String get feedDiscardWorkout => 'Descartar entrenamiento';

  @override
  String get feedDiscardDialogTitle => '¿Estás seguro?';

  @override
  String get feedDiscardDialogMessage =>
      '¿Qué quieres hacer con este entrenamiento?';

  @override
  String get feedPostPrivate => 'Publicar en privado';

  @override
  String get feedDiscardConfirm => 'Descartar';

  @override
  String get feedDiscardCancel => 'Cancelar';

  @override
  String get feedWorkoutNameHint => 'Nombre del entrenamiento';

  @override
  String get feedStatSets => 'Series';

  @override
  String get feedFollowingEmpty =>
      'Sigue a alguien para ver sus entrenamientos aquí.';

  @override
  String get feedCommentsTitle => 'Comentarios';

  @override
  String get feedCommentHint => 'Comentario';

  @override
  String get feedCommentsEmpty => 'Aún no hay comentarios';

  @override
  String get feedFollow => 'Seguir';

  @override
  String get feedFollowingAction => 'Siguiendo';

  @override
  String get feedSearchPeople => 'Buscar personas';

  @override
  String get feedSearchHint => 'Nombre o usuario';

  @override
  String get feedTimeAgoNow => 'ahora';

  @override
  String feedTimeAgoMinutes(int count) {
    return 'hace $count min';
  }

  @override
  String feedTimeAgoHours(int count) {
    return 'hace $count h';
  }

  @override
  String feedTimeAgoDays(int count) {
    return 'hace $count d';
  }

  @override
  String get feedStatTime => 'Tiempo';

  @override
  String get feedStatVolume => 'Volumen';

  @override
  String feedLikedBy(String name) {
    return 'Le gusta a $name';
  }

  @override
  String feedLikedByOthers(String name) {
    return 'Le gusta a $name y a otras personas';
  }

  @override
  String get messagesTitle => 'Mensajes';

  @override
  String get messagesGeneral => 'General';

  @override
  String get messagesCommunity => 'Comunidad';

  @override
  String get messagesNewCommunity => 'Nueva comunidad';

  @override
  String get messagesSearchHint => 'Nombre de persona o comunidad';

  @override
  String get messagesMessageHint => 'Mensaje';

  @override
  String messagesMembers(int count) {
    return '$count miembros';
  }

  @override
  String messagesInviteTitle(String title) {
    return 'Invitar a $title';
  }

  @override
  String get messagesScan => 'Escanear';

  @override
  String get messagesCoachLinkCreated => 'Vínculo de coach creado';

  @override
  String get messagesActionFailed =>
      'No se pudo completar. Inténtalo de nuevo.';

  @override
  String get chatTitle => 'Chat';

  @override
  String get workoutsTitle => 'Rutinas';

  @override
  String get workoutsStartEmpty => 'Entrenamiento vacío';

  @override
  String get workoutsSavedRoutines => 'Rutinas guardadas';

  @override
  String get workoutsNoRoutines => 'Aún no hay rutinas guardadas.';

  @override
  String workoutsExerciseCount(int count) {
    return '$count ejercicios';
  }

  @override
  String workoutsDurationRange(int low, int high) {
    return '$low - $high min';
  }

  @override
  String get workoutsNoExercises =>
      'Aún no hay ejercicios en este entrenamiento.';

  @override
  String get workoutsNewRoutine => 'Nueva rutina';

  @override
  String get workoutsExercises => 'Ejercicios';

  @override
  String get workoutsSearchExercise => 'Buscar ejercicio';

  @override
  String get workoutsExerciseNameHint => 'Nombre del ejercicio';

  @override
  String get workoutsFolderHint => 'Ej.: Entrenamientos de mañana';

  @override
  String get workoutsInProgress => 'En curso';

  @override
  String get workoutsDiscardTitle => '¿Descartar entrenamiento?';

  @override
  String get workoutsDiscardBody => 'Esta acción no se puede deshacer.';

  @override
  String get workoutsDiscard => 'Descartar';

  @override
  String get workoutsFinish => 'Finalizar';

  @override
  String get workoutsAddSet => 'Añadir serie';

  @override
  String get workoutsAddExercise => 'Añadir ejercicio';

  @override
  String get workoutsSet => 'SERIE';

  @override
  String get workoutsPrevious => 'ANTERIOR';

  @override
  String get workoutsKg => 'KG';

  @override
  String get workoutsReps => 'REPS';

  @override
  String workoutsRest(int minutes, int seconds) {
    return 'Descanso: ${minutes}m ${seconds}s';
  }

  @override
  String get workoutsVolume => 'Volumen';

  @override
  String get workoutsSets => 'Series';

  @override
  String get workoutsDeleted => 'Entrenamiento eliminado';

  @override
  String get workoutsAssignedByCoach => 'Asignado por el coach';

  @override
  String get workoutsNotFound => 'Entrenamiento no encontrado';

  @override
  String get workoutsGetStarted => 'Desliza para empezar';

  @override
  String get calendarLoginRequired => 'Inicia sesión para ver el historial.';

  @override
  String get calendarThisWeek => 'Esta semana';

  @override
  String get calendarThisMonth => 'Este mes';

  @override
  String get calendarWeeklyAvg => 'Media/sem';

  @override
  String get profileWorkouts => 'Entrenamientos';

  @override
  String get profileFollowers => 'Seguidores';

  @override
  String get profileFollowing => 'Siguiendo';

  @override
  String get profileShare => 'Compartir perfil';

  @override
  String get profileDuplicate => 'Duplicar';

  @override
  String get profileFollow => 'Seguir';

  @override
  String get profileCustomizeBanner => 'Personalizar portada';

  @override
  String get profileChoosePhoto => 'Elegir foto';

  @override
  String get profileBannerPresets => 'Colores';

  @override
  String get profileClearPhoto => 'Quitar foto';

  @override
  String get profileBannerUpdated => 'Portada actualizada';

  @override
  String get profileBannerError => 'No se pudo actualizar la portada';

  @override
  String get profileEditTitle => 'Editar perfil';

  @override
  String get profileEditSave => 'Guardar';

  @override
  String get profileEditPhoto => 'Cambiar foto';

  @override
  String get profileEditSaved => 'Perfil actualizado';

  @override
  String get profileEditError => 'No se pudo guardar el perfil';

  @override
  String get coachTitle => 'Coach';

  @override
  String get coachMyStudents => 'Mis alumnos';

  @override
  String get coachGenerateQr => 'Generar código QR';

  @override
  String get coachGenerateNewQr => 'Generar nuevo QR de coach';

  @override
  String get coachGenerateNew => 'Generar nuevo';

  @override
  String get coachLinkStudent => 'Vincular alumno';

  @override
  String get coachScanInvite => 'Escanear invitación';

  @override
  String get coachLinkSuccess => 'Vínculo creado con éxito';

  @override
  String get coachAssignWorkout => 'Asignar entrenamiento';

  @override
  String get coachAssign => 'Asignar';

  @override
  String get coachAssigned => 'Entrenamiento asignado';

  @override
  String get coachOpenScanner => 'Abrir escáner';

  @override
  String get coachStudentNotFound => 'Alumno no encontrado';

  @override
  String coachWorkoutsCount(int count) {
    return '$count entrenamientos';
  }

  @override
  String get commonMin => 'min';

  @override
  String get commonKg => 'kg';

  @override
  String get addTitle => 'Añadir';

  @override
  String get addSubtitle =>
      'Crea entrenamientos, recibe una rutina a medida y añade widgets al panel.';

  @override
  String get addActionCreate => 'Crear';

  @override
  String get addActionGet => 'Obtener';

  @override
  String get addActionAdd => 'Añadir';

  @override
  String get emptyWorkoutName => 'Entrenamiento vacío';

  @override
  String get widgetNameTitle => 'Nombre';

  @override
  String get widgetNameCustomize => 'Personaliza el nombre si quieres';

  @override
  String get swipeToDelete => 'Desliza para eliminar >>';

  @override
  String get addNotesHint => 'Añadir notas...';

  @override
  String get calendarDone => 'Hecho';

  @override
  String get calendarPlanned => 'Previsto';

  @override
  String get calendarEmptyDay => 'Ningún entrenamiento este día';

  @override
  String get messagesEmpty => 'Aún no hay conversaciones';

  @override
  String get yesterday => 'Ayer';

  @override
  String get feedEmpty => 'Aún no hay publicaciones';

  @override
  String get seeAllExercises => 'Ver todos los ejercicios';

  @override
  String get profileRecent => 'Recientes';

  @override
  String get coachHistory => 'Historial';

  @override
  String get coachWorkout => 'Entrenamiento del coach';

  @override
  String get coachNoStudents => 'Ningún alumno vinculado';

  @override
  String get myRoutine => 'Mi rutina';

  @override
  String get routine => 'Rutina';

  @override
  String get localCatalog => 'Catálogo local';

  @override
  String get saving => 'Guardando…';

  @override
  String get remove => 'Eliminar';

  @override
  String get routinePresetCustom => 'Personalizado';

  @override
  String get routineCreateTitle => 'Crear un entrenamiento';

  @override
  String get routineCreateSubtitle =>
      'Te ayudaremos a elegir ejercicios después.';

  @override
  String routineCreateNamedTitle(String name) {
    return 'Crear un entrenamiento $name';
  }

  @override
  String get routinePresetCustomTitle => 'Crear desde cero';

  @override
  String get routinePresetCustomSubtitle =>
      'Elige cualquier combinación de objetivos';

  @override
  String routinePresetAlreadyExists(String name) {
    return '$name ya está en tus entrenamientos';
  }

  @override
  String get routineNameTitle => 'Nombre';

  @override
  String get routineNameSubtitle => 'Personaliza el nombre si quieres.';

  @override
  String get routineNameRequired => 'Introduce un nombre para la rutina';

  @override
  String get routineExerciseNote => 'Nota';

  @override
  String get routineExerciseNoteHint => 'Escribe lo que quieras...';

  @override
  String get routineExerciseSetsHint => 'Completa peso y reps de cada serie';

  @override
  String get settingsIntensityTitle => 'Intensidad de las series';

  @override
  String get settingsIntensityNone => 'Desactivado';

  @override
  String get settingsIntensityRpe => 'RPE';

  @override
  String get settingsIntensityRir => 'RIR';

  @override
  String get settingsIntensitySubtitleNone => 'Solo peso y reps';

  @override
  String get settingsIntensitySubtitleRpe => 'Mostrar columna RPE';

  @override
  String get settingsIntensitySubtitleRir => 'Mostrar columna RIR';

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
  String get routineDefaultRestTitle => 'Descanso predeterminado';

  @override
  String get routinePreferencesTitle => 'Preferencias del entrenamiento';

  @override
  String get routineSaved => 'Rutina guardada';

  @override
  String get routineUpdated => 'Rutina actualizada';

  @override
  String get routineDeleted => 'Rutina eliminada';

  @override
  String get routineDeleteConfirmTitle => '¿Eliminar rutina?';

  @override
  String get routineDeleteConfirmBody =>
      'Esto elimina la rutina guardada. Los entrenamientos anteriores siguen en el historial.';

  @override
  String get routineEditName => 'Editar nombre';

  @override
  String get routineEditSchedule => 'Editar periodicidad';

  @override
  String get routineSaveAsTitle => '¿Guardar como rutina?';

  @override
  String get routineSaveAsBody =>
      'Conserva estos ejercicios como rutina para la próxima vez.';

  @override
  String get routineSaveAsConfirm => 'Guardar rutina';

  @override
  String get routineSignInRequired => 'Inicia sesión para crear una rutina';

  @override
  String get routineAddExercises => 'Añadir ejercicios';

  @override
  String get routineAddExercisesFirst =>
      'Añade al menos un ejercicio para empezar';

  @override
  String get routineBuilderEmptyHint =>
      'Configura este entrenamiento añadiendo algunos ejercicios';

  @override
  String get routineCustomWorkout => 'Entrenamiento personalizado';

  @override
  String get routineStart => 'Empezar';

  @override
  String routineSetCount(int count) {
    return '$count series';
  }

  @override
  String get routineScheduleNone => 'Ninguna';

  @override
  String get routineScheduleWeekdays => 'Días';

  @override
  String get routineScheduleFrequency => 'Frecuencia';

  @override
  String get routineScheduleNoneTitle => 'Sin periodicidad';

  @override
  String get routineScheduleNoneBody =>
      'Puedes crear esta rutina sin un día recurrente. Empieza cuando quieras.';

  @override
  String get routineScheduleThis => 'este';

  @override
  String get routineScheduleWeekdaysPromptPrefix => '¿En qué ';

  @override
  String get routineScheduleWeekdaysPromptBold => 'días de la semana';

  @override
  String routineScheduleWeekdaysPromptSuffix(String name) {
    return ' planeas hacer entrenamientos de $name?';
  }

  @override
  String get routineScheduleWeekdaysHint =>
      'Elige los días para repetir este entrenamiento.';

  @override
  String routineScheduleWorkOnDays(String days) {
    return 'Entrenar estos días: $days';
  }

  @override
  String get routineScheduleFrequencyPromptPrefix => '¿Cuántos ';

  @override
  String get routineScheduleFrequencyPromptBold => 'días de descanso';

  @override
  String routineScheduleFrequencyPromptSuffix(String name) {
    return ' necesitas entre entrenamientos de $name?';
  }

  @override
  String get routineScheduleWorkPrefix => 'Entrenar ';

  @override
  String get routineScheduleEveryDay => 'todos los días';

  @override
  String routineScheduleEveryNDays(int days) {
    return 'cada $days días';
  }

  @override
  String get weekdaySunday => 'Domingo';

  @override
  String get weekdayMonday => 'Lunes';

  @override
  String get weekdayTuesday => 'Martes';

  @override
  String get weekdayWednesday => 'Miércoles';

  @override
  String get weekdayThursday => 'Jueves';

  @override
  String get weekdayFriday => 'Viernes';

  @override
  String get weekdaySaturday => 'Sábado';

  @override
  String get setTypeTitle => 'Tipo de serie';

  @override
  String get setTypeWarmUp => 'Calentamiento';

  @override
  String get setTypeWork => 'Normal';

  @override
  String get setTypeFailure => 'Fallo';

  @override
  String get setTypeDrop => 'Dropset';

  @override
  String get setTypeBackoff => 'Backoff';

  @override
  String get calendarScheduledRoutine => 'Rutina programada';

  @override
  String workoutsRestCountdown(String minutes, String seconds) {
    return 'Descanso $minutes:$seconds';
  }

  @override
  String get authUsernameAlreadyOwned => 'Ya tienes un @. No se puede cambiar.';

  @override
  String get authUsernameSaveFailed =>
      'Este @ está en uso o no se pudo guardar.';

  @override
  String get authUsernameReserveFailed =>
      'No se pudo reservar el @. Inténtalo de nuevo.';

  @override
  String get authWeakPassword => '¡La contraseña es demasiado débil!';

  @override
  String get authEmailInUse => 'Este email ya está registrado';

  @override
  String get authUserNotFound => 'Email no encontrado. Regístrate.';

  @override
  String get authWrongPassword => 'Contraseña incorrecta. Inténtalo de nuevo';

  @override
  String get authInvalidCredential => 'Email o contraseña incorrectos.';

  @override
  String get authInvalidEmail => 'Email inválido';

  @override
  String get authUserDisabled => 'Esta cuenta ha sido deshabilitada.';

  @override
  String get authTooManyRequests => 'Demasiados intentos. Prueba más tarde.';

  @override
  String get authNetworkFailed =>
      'Sin conexión a internet. Revisa tu red e inténtalo de nuevo.';

  @override
  String get authAccountExistsDifferent =>
      'Ya existe una cuenta con este email usando otro método de acceso.';

  @override
  String get authGenericError => 'Error de autenticación. Inténtalo de nuevo.';

  @override
  String get authGoogleFailed => 'Falló el acceso con Google.';

  @override
  String get authGoogleCancelled =>
      'Acceso con Google cancelado o no disponible.';

  @override
  String get authAppleFailed => 'Falló el acceso con Apple.';

  @override
  String get authAppleUnavailable =>
      'Acceso con Apple no disponible en este dispositivo.';

  @override
  String get authAppleTokenFailed => 'No se pudo obtener el token de Apple.';
}
