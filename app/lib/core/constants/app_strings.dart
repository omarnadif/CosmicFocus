
// ==================== CLASSE PRINCIPALE PER LE STRINGHE ====================
class AppStrings {
  // Lingua corrente dell'app
  static String currentLanguage = 'it'; // Default italiano

  // Lingue supportate
  static const List<String> supportedLanguages = ['it', 'fr', 'en'];

  // ==================== ONBOARDING ====================

  // Skip button
  static String get onboardingSkip => _getText('onboarding_skip');

  // Slide 1
  static String get onboardingSlide1Title => _getText('onboarding_slide1_title');
  static String get onboardingSlide1Subtitle => _getText('onboarding_slide1_subtitle');
  static String get onboardingSlide1Description => _getText('onboarding_slide1_description');

  // Slide 2
  static String get onboardingSlide2Title => _getText('onboarding_slide2_title');
  static String get onboardingSlide2Subtitle => _getText('onboarding_slide2_subtitle');
  static String get onboardingSlide2Description => _getText('onboarding_slide2_description');

  // Slide 3
  static String get onboardingSlide3Title => _getText('onboarding_slide3_title');
  static String get onboardingSlide3Subtitle => _getText('onboarding_slide3_subtitle');
  static String get onboardingSlide3Description => _getText('onboarding_slide3_description');

  // Buttons
  static String get onboardingContinueEmail => _getText('onboarding_continue_email');
  static String get onboardingStart => _getText('onboarding_start');

  // Terms
  static String get onboardingTerms => _getText('onboarding_terms');

  // ==================== AUTH ====================

  static String get authGoogleLogin => _getText('auth_google_login');
  static String get authAppleLogin => _getText('auth_apple_login');
  static String get authEmailLabel => _getText('auth_email_label');
  static String get authPasswordLabel => _getText('auth_password_label');
  static String get authLogin => _getText('auth_login');
  static String get authRegister => _getText('auth_register');
  static String get authForgotPassword => _getText('auth_forgot_password');

  // ==================== HOME ====================

  static String get homeTitle => _getText('home_title');
  static String get homeWelcomeMessage => _getText('home_welcome_message');
  static String get homeStartMission => _getText('home_start_mission');
  static String get homeTodayTasks => _getText('home_today_tasks');
  static String get homeStatistics => _getText('home_statistics');

  // ==================== TIMER ====================

  static String get timerTitle => _getText('timer_title');
  static String get timerStart => _getText('timer_start');
  static String get timerPause => _getText('timer_pause');
  static String get timerResume => _getText('timer_resume');
  static String get timerStop => _getText('timer_stop');
  static String get timerPomodoro => _getText('timer_pomodoro');
  static String get timerShortBreak => _getText('timer_short_break');
  static String get timerLongBreak => _getText('timer_long_break');
  static String get timerSessionComplete => _getText('timer_session_complete');

  // ==================== TASKS ====================

  static String get tasksTitle => _getText('tasks_title');
  static String get tasksAddNew => _getText('tasks_add_new');
  static String get tasksCompleted => _getText('tasks_completed');
  static String get tasksPending => _getText('tasks_pending');
  static String get tasksToday => _getText('tasks_today');
  static String get tasksTomorrow => _getText('tasks_tomorrow');
  static String get tasksThisWeek => _getText('tasks_this_week');
  static String get tasksNoDueDate => _getText('tasks_no_due_date');

  // ==================== ACHIEVEMENTS ====================

  static String get achievementsTitle => _getText('achievements_title');
  static String get achievementsUnlocked => _getText('achievements_unlocked');
  static String get achievementsInProgress => _getText('achievements_in_progress');
  static String get achievementsLocked => _getText('achievements_locked');
  static String get achievementsPoints => _getText('achievements_points');

  // ==================== LEADERBOARD ====================

  static String get leaderboardTitle => _getText('leaderboard_title');
  static String get leaderboardGlobal => _getText('leaderboard_global');
  static String get leaderboardFriends => _getText('leaderboard_friends');
  static String get leaderboardWeekly => _getText('leaderboard_weekly');
  static String get leaderboardMonthly => _getText('leaderboard_monthly');
  static String get leaderboardAllTime => _getText('leaderboard_all_time');

  // ==================== PROFILE ====================

  static String get profileTitle => _getText('profile_title');
  static String get profileEditProfile => _getText('profile_edit');
  static String get profileSettings => _getText('profile_settings');
  static String get profileStatistics => _getText('profile_statistics');
  static String get profileLogout => _getText('profile_logout');
  static String get profileDeleteAccount => _getText('profile_delete_account');

  // ==================== SETTINGS ====================

  static String get settingsTitle => _getText('settings_title');
  static String get settingsNotifications => _getText('settings_notifications');
  static String get settingsSounds => _getText('settings_sounds');
  static String get settingsTheme => _getText('settings_theme');
  static String get settingsLanguage => _getText('settings_language');
  static String get settingsAbout => _getText('settings_about');
  static String get settingsPrivacy => _getText('settings_privacy');
  static String get settingsTerms => _getText('settings_terms');

  // ==================== COMMON ====================

  static String get commonCancel => _getText('common_cancel');
  static String get commonConfirm => _getText('common_confirm');
  static String get commonSave => _getText('common_save');
  static String get commonDelete => _getText('common_delete');
  static String get commonEdit => _getText('common_edit');
  static String get commonClose => _getText('common_close');
  static String get commonError => _getText('common_error');
  static String get commonSuccess => _getText('common_success');
  static String get commonLoading => _getText('common_loading');
  static String get commonRetry => _getText('common_retry');

  // ==================== ERRORS ====================

  static String get errorGeneric => _getText('error_generic');
  static String get errorNetwork => _getText('error_network');
  static String get errorAuth => _getText('error_auth');
  static String get errorInvalidEmail => _getText('error_invalid_email');
  static String get errorWeakPassword => _getText('error_weak_password');
  static String get errorUserNotFound => _getText('error_user_not_found');
  static String get errorRequiredField => _getText('error_required_field');
  static String get errorPasswordMismatch => _getText('error_password_mismatch');

  // ====================== AUTH ===================

  static String get authWelcomeBackTitle => _getText('auth_welcome_back_title');
  static String get authLoginSubtitle => _getText('auth_login_subtitle');
  static String get authCreateAccountTitle => _getText('auth_create_account_title');
  static String get authRegisterSubtitle => _getText('auth_register_subtitle');
  static String get authNameLabel => _getText('auth_name_label');
  static String get authConfirmPasswordLabel => _getText('auth_confirm_password_label');
  static String get authRememberMe => _getText('auth_remember_me');
  static String get commonAccept => _getText('common_accept');

  // ==================== METODO HELPER ====================

  static String _getText(String key) {
    return _translations[currentLanguage]?[key] ??
        _translations['it']?[key] ??
        key;
  }

  // ==================== TRADUZIONI ====================

  static final Map<String, Map<String, String>> _translations = {
    'it': {
      // Onboarding
      'onboarding_skip': 'Salta',
      'onboarding_slide1_title': 'INIZIA LA TUA',
      'onboarding_slide1_subtitle': 'MISSIONE',
      'onboarding_slide1_description': 'Trasforma ogni sessione di focus\nin un\'avventura spaziale epica',
      'onboarding_slide2_title': 'TIMER, TASK,',
      'onboarding_slide2_subtitle': 'OBIETTIVI',
      'onboarding_slide2_description': 'Organizza le tue task come\npianeti in orbita e completa\nmissioni giornaliere',
      'onboarding_slide3_title': 'SCALA LE',
      'onboarding_slide3_subtitle': 'CLASSIFICHE',
      'onboarding_slide3_description': 'Sblocca achievements cosmici e\ndiventa l\'Ammiraglio della\nProduttività',
      'onboarding_continue_email': 'Continua con l\'email',
      'onboarding_start': 'Inizia',
      'onboarding_terms': 'Continuando accetti i Termini di Servizio\ne la Privacy Policy',

      // Auth
      'auth_google_login': 'Accedi con Google',
      'auth_apple_login': 'Accedi con Apple',
      'auth_email_label': 'Email',
      'auth_password_label': 'Password',
      'auth_login': 'Accedi',
      'auth_register': 'Registrati',
      'auth_forgot_password': 'Password dimenticata?',
      'auth_welcome_back_title': 'Bentornato su Focus',
      'auth_login_subtitle': 'Accedi per continuare',
      'auth_create_account_title': 'Crea il tuo account',
      'auth_register_subtitle': 'Registrati per iniziare a usare Focus',
      'auth_name_label': 'Nome',
      'auth_confirm_password_label': 'Conferma password',
      'auth_remember_me': 'Ricordami',
      'common_accept': 'Accetto i',



      // Home
      'home_title': 'Missione del Giorno',
      'home_welcome_message': 'Bentornato, Comandante!',
      'home_start_mission': 'Inizia Missione',
      'home_today_tasks': 'Task di Oggi',
      'home_statistics': 'Statistiche',

      // Timer
      'timer_title': 'Focus Timer',
      'timer_start': 'Avvia',
      'timer_pause': 'Pausa',
      'timer_resume': 'Riprendi',
      'timer_stop': 'Stop',
      'timer_pomodoro': 'Pomodoro',
      'timer_short_break': 'Pausa Breve',
      'timer_long_break': 'Pausa Lunga',
      'timer_session_complete': 'Sessione Completata!',

      // Tasks
      'tasks_title': 'Missioni',
      'tasks_add_new': 'Nuova Missione',
      'tasks_completed': 'Completate',
      'tasks_pending': 'In Corso',
      'tasks_today': 'Oggi',
      'tasks_tomorrow': 'Domani',
      'tasks_this_week': 'Questa Settimana',
      'tasks_no_due_date': 'Senza Scadenza',

      // Achievements
      'achievements_title': 'Traguardi',
      'achievements_unlocked': 'Sbloccati',
      'achievements_in_progress': 'In Corso',
      'achievements_locked': 'Bloccati',
      'achievements_points': 'Punti',

      // Leaderboard
      'leaderboard_title': 'Classifica',
      'leaderboard_global': 'Globale',
      'leaderboard_friends': 'Amici',
      'leaderboard_weekly': 'Settimanale',
      'leaderboard_monthly': 'Mensile',
      'leaderboard_all_time': 'Di Sempre',

      // Profile
      'profile_title': 'Profilo',
      'profile_edit': 'Modifica Profilo',
      'profile_settings': 'Impostazioni',
      'profile_statistics': 'Statistiche',
      'profile_logout': 'Esci',
      'profile_delete_account': 'Elimina Account',

      // Settings
      'settings_title': 'Impostazioni',
      'settings_notifications': 'Notifiche',
      'settings_sounds': 'Suoni',
      'settings_theme': 'Tema',
      'settings_language': 'Lingua',
      'settings_about': 'Informazioni',
      'settings_privacy': 'Privacy',
      'settings_terms': 'Termini di Servizio',

      // Common
      'common_cancel': 'Annulla',
      'common_confirm': 'Conferma',
      'common_save': 'Salva',
      'common_delete': 'Elimina',
      'common_edit': 'Modifica',
      'common_close': 'Chiudi',
      'common_error': 'Errore',
      'common_success': 'Successo',
      'common_loading': 'Caricamento...',
      'common_retry': 'Riprova',

      // Errors
      'error_generic': 'Si è verificato un errore. Riprova più tardi.',
      'error_network': 'Errore di connessione. Controlla la tua rete.',
      'error_auth': 'Errore di autenticazione.',
      'error_invalid_email': 'Email non valida.',
      'error_weak_password': 'La password deve contenere almeno 6 caratteri.',
      'error_user_not_found': 'Utente non trovato.',
      'error_required_field': 'Campo obbligatorio.',
      'error_password_mismatch': 'Le password non coincidono.',
    },

    'fr': {
      // Onboarding
      'onboarding_skip': 'Passer',
      'onboarding_slide1_title': 'COMMENCE TA',
      'onboarding_slide1_subtitle': 'MISSION',
      'onboarding_slide1_description': 'Transforme chaque session de focus\nen une aventure spatiale épique',
      'onboarding_slide2_title': 'TIMER, TÂCHES,',
      'onboarding_slide2_subtitle': 'OBJECTIFS',
      'onboarding_slide2_description': 'Organise tes tâches comme\ndes planètes en orbite et accomplis\ndes missions quotidiennes',
      'onboarding_slide3_title': 'GRIMPE LES',
      'onboarding_slide3_subtitle': 'CLASSEMENTS',
      'onboarding_slide3_description': 'Débloque des succès cosmiques et\ndeviens l\'Amiral de la\nProductivité',
      'onboarding_continue_email': 'Continuer avec l\'email',
      'onboarding_start': 'Commencer',
      'onboarding_terms': 'En continuant, vous acceptez les Conditions d\'utilisation\net la Politique de confidentialité',

      // Auth
      'auth_google_login': 'Se connecter avec Google',
      'auth_apple_login': 'Se connecter avec Apple',
      'auth_email_label': 'Email',
      'auth_password_label': 'Mot de passe',
      'auth_login': 'Connexion',
      'auth_register': 'S\'inscrire',
      'auth_forgot_password': 'Mot de passe oublié?',
      'auth_welcome_back_title': 'Bienvenue sur Focus',
      'auth_login_subtitle': 'Connecte-toi pour continuer',
      'auth_create_account_title': 'Crée ton compte',
      'auth_register_subtitle': 'Inscris-toi pour commencer à utiliser Focus',
      'auth_name_label': 'Nom',
      'auth_confirm_password_label': 'Confirme le mot de passe',
      'auth_remember_me': 'Se souvenir de moi',
      'common_accept': 'J’accepte les',



      // Home
      'home_title': 'Mission du Jour',
      'home_welcome_message': 'Bienvenue, Commandant!',
      'home_start_mission': 'Commencer la Mission',
      'home_today_tasks': 'Tâches d\'Aujourd\'hui',
      'home_statistics': 'Statistiques',

      // Timer
      'timer_title': 'Minuteur Focus',
      'timer_start': 'Démarrer',
      'timer_pause': 'Pause',
      'timer_resume': 'Reprendre',
      'timer_stop': 'Arrêter',
      'timer_pomodoro': 'Pomodoro',
      'timer_short_break': 'Pause Courte',
      'timer_long_break': 'Pause Longue',
      'timer_session_complete': 'Session Terminée!',

      // Tasks
      'tasks_title': 'Missions',
      'tasks_add_new': 'Nouvelle Mission',
      'tasks_completed': 'Terminées',
      'tasks_pending': 'En Cours',
      'tasks_today': 'Aujourd\'hui',
      'tasks_tomorrow': 'Demain',
      'tasks_this_week': 'Cette Semaine',
      'tasks_no_due_date': 'Sans Échéance',

      // Achievements
      'achievements_title': 'Succès',
      'achievements_unlocked': 'Débloqués',
      'achievements_in_progress': 'En Cours',
      'achievements_locked': 'Verrouillés',
      'achievements_points': 'Points',

      // Leaderboard
      'leaderboard_title': 'Classement',
      'leaderboard_global': 'Global',
      'leaderboard_friends': 'Amis',
      'leaderboard_weekly': 'Hebdomadaire',
      'leaderboard_monthly': 'Mensuel',
      'leaderboard_all_time': 'De Tous les Temps',

      // Profile
      'profile_title': 'Profil',
      'profile_edit': 'Modifier le Profil',
      'profile_settings': 'Paramètres',
      'profile_statistics': 'Statistiques',
      'profile_logout': 'Déconnexion',
      'profile_delete_account': 'Supprimer le Compte',

      // Settings
      'settings_title': 'Paramètres',
      'settings_notifications': 'Notifications',
      'settings_sounds': 'Sons',
      'settings_theme': 'Thème',
      'settings_language': 'Langue',
      'settings_about': 'À propos',
      'settings_privacy': 'Confidentialité',
      'settings_terms': 'Conditions d\'utilisation',

      // Common
      'common_cancel': 'Annuler',
      'common_confirm': 'Confirmer',
      'common_save': 'Sauvegarder',
      'common_delete': 'Supprimer',
      'common_edit': 'Modifier',
      'common_close': 'Fermer',
      'common_error': 'Erreur',
      'common_success': 'Succès',
      'common_loading': 'Chargement...',
      'common_retry': 'Réessayer',

      // Errors
      'error_generic': 'Une erreur s\'est produite. Veuillez réessayer plus tard.',
      'error_network': 'Erreur de connexion. Vérifiez votre réseau.',
      'error_auth': 'Erreur d\'authentification.',
      'error_invalid_email': 'Email invalide.',
      'error_weak_password': 'Le mot de passe doit contenir au moins 6 caractères.',
      'error_user_not_found': 'Utilisateur introuvable.',
      'error_required_field': 'Champ obligatoire.',
      'error_password_mismatch': 'Les mots de passe ne correspondent pas.',
    },

    'en': {
      // Onboarding
      'onboarding_skip': 'Skip',
      'onboarding_slide1_title': 'START YOUR',
      'onboarding_slide1_subtitle': 'MISSION',
      'onboarding_slide1_description': 'Transform every focus session\ninto an epic space adventure',
      'onboarding_slide2_title': 'TIMER, TASKS,',
      'onboarding_slide2_subtitle': 'OBJECTIVES',
      'onboarding_slide2_description': 'Organize your tasks like\nplanets in orbit and complete\ndaily missions',
      'onboarding_slide3_title': 'CLIMB THE',
      'onboarding_slide3_subtitle': 'LEADERBOARDS',
      'onboarding_slide3_description': 'Unlock cosmic achievements and\nbecome the Admiral of\nProductivity',
      'onboarding_continue_email': 'Continue with email',
      'onboarding_start': 'Start',
      'onboarding_terms': 'By continuing you accept the Terms of Service\nand Privacy Policy',

      // Auth
      'auth_google_login': 'Sign in with Google',
      'auth_apple_login': 'Sign in with Apple',
      'auth_email_label': 'Email',
      'auth_password_label': 'Password',
      'auth_login': 'Login',
      'auth_register': 'Sign Up',
      'auth_forgot_password': 'Forgot password?',
      'auth_welcome_back_title': 'Welcome back to Focus',
      'auth_login_subtitle': 'Sign in to continue',
      'auth_create_account_title': 'Create your account',
      'auth_register_subtitle': 'Sign up to start using Focus',
      'auth_name_label': 'Name',
      'auth_confirm_password_label': 'Confirm password',
      'auth_remember_me': 'Remember me',
      'common_accept': 'I accept the',


      // Home
      'home_title': 'Today\'s Mission',
      'home_welcome_message': 'Welcome back, Commander!',
      'home_start_mission': 'Start Mission',
      'home_today_tasks': 'Today\'s Tasks',
      'home_statistics': 'Statistics',

      // Timer
      'timer_title': 'Focus Timer',
      'timer_start': 'Start',
      'timer_pause': 'Pause',
      'timer_resume': 'Resume',
      'timer_stop': 'Stop',
      'timer_pomodoro': 'Pomodoro',
      'timer_short_break': 'Short Break',
      'timer_long_break': 'Long Break',
      'timer_session_complete': 'Session Complete!',

      // Tasks
      'tasks_title': 'Missions',
      'tasks_add_new': 'New Mission',
      'tasks_completed': 'Completed',
      'tasks_pending': 'In Progress',
      'tasks_today': 'Today',
      'tasks_tomorrow': 'Tomorrow',
      'tasks_this_week': 'This Week',
      'tasks_no_due_date': 'No Due Date',

      // Achievements
      'achievements_title': 'Achievements',
      'achievements_unlocked': 'Unlocked',
      'achievements_in_progress': 'In Progress',
      'achievements_locked': 'Locked',
      'achievements_points': 'Points',

      // Leaderboard
      'leaderboard_title': 'Leaderboard',
      'leaderboard_global': 'Global',
      'leaderboard_friends': 'Friends',
      'leaderboard_weekly': 'Weekly',
      'leaderboard_monthly': 'Monthly',
      'leaderboard_all_time': 'All Time',

      // Profile
      'profile_title': 'Profile',
      'profile_edit': 'Edit Profile',
      'profile_settings': 'Settings',
      'profile_statistics': 'Statistics',
      'profile_logout': 'Logout',
      'profile_delete_account': 'Delete Account',

      // Settings
      'settings_title': 'Settings',
      'settings_notifications': 'Notifications',
      'settings_sounds': 'Sounds',
      'settings_theme': 'Theme',
      'settings_language': 'Language',
      'settings_about': 'About',
      'settings_privacy': 'Privacy',
      'settings_terms': 'Terms of Service',

      // Common
      'common_cancel': 'Cancel',
      'common_confirm': 'Confirm',
      'common_save': 'Save',
      'common_delete': 'Delete',
      'common_edit': 'Edit',
      'common_close': 'Close',
      'common_error': 'Error',
      'common_success': 'Success',
      'common_loading': 'Loading...',
      'common_retry': 'Retry',

      // Errors
      'error_generic': 'An error occurred. Please try again later.',
      'error_network': 'Connection error. Check your network.',
      'error_auth': 'Authentication error.',
      'error_invalid_email': 'Invalid email.',
      'error_weak_password': 'Password must be at least 6 characters.',
      'error_user_not_found': 'User not found.',
      'error_required_field': 'Required field.',
      'error_password_mismatch': 'Passwords do not match.',
    },
  };
}

// ==================== HELPER CLASS PER CAMBIARE LINGUA ====================

class AppLanguage {
  static void changeLanguage(String languageCode) {
    if (AppStrings.supportedLanguages.contains(languageCode)) {
      AppStrings.currentLanguage = languageCode;
      // Qui puoi salvare la preferenza nelle SharedPreferences
      // _saveLanguagePreference(languageCode);
    }
  }

  static String getLanguageName(String code) {
    switch (code) {
      case 'it':
        return 'Italiano';
      case 'fr':
        return 'Français';
      case 'en':
        return 'English';
      default:
        return code.toUpperCase();
    }
  }
}