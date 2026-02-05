import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('en', ''),
    Locale('fr', ''),
  ];

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // Auth
      'login': 'Login',
      'register': 'Register',
      'email': 'Email',
      'password': 'Password',
      'confirmPassword': 'Confirm Password',
      'fullName': 'Full Name',
      'phoneNumber': 'Phone Number',
      'forgotPassword': 'Forgot Password?',
      'dontHaveAccount': "Don't have an account?",
      'alreadyHaveAccount': 'Already have an account?',
      'signUp': 'Sign Up',
      'signIn': 'Sign In',
      'logout': 'Logout',
      'confirmLogout': 'Are you sure you want to logout?',
      'cancel': 'Cancel',
      
      // Home
      'welcomeBack': 'Welcome Back',
      'bookACourt': 'Book a Court',
      'viewBookings': 'View Bookings',
      'myPoints': 'My Points',
      'availableCourts': 'Available Courts',
      'searchCourts': 'Search courts...',
      'pointsPerHour': 'pts/hour',
      'bookNow': 'Book Now',
      
      // Booking
      'selectDate': 'Select Date',
      'selectTimeSlot': 'Select Time Slot',
      'available': 'Available',
      'booked': 'Booked',
      'confirmBooking': 'Confirm Booking',
      'bookingDetails': 'Booking Details',
      'court': 'Court',
      'date': 'Date',
      'time': 'Time',
      'duration': 'Duration',
      'totalPoints': 'Total Points',
      'hour': 'hour',
      'hours': 'hours',
      'bookingSuccess': 'Booking confirmed successfully!',
      'insufficientPoints': 'Insufficient points',
      'bookingHistory': 'Booking History',
      'upcoming': 'Upcoming',
      'completed': 'Completed',
      'cancelled': 'Cancelled',
      'cancelBooking': 'Cancel Booking',
      'confirmCancelBooking': 'Are you sure you want to cancel this booking?',
      'quickBooking': 'Quick Booking',
      'selectCourt': 'Select Court',
      'selectDateAndCourt': 'Select date and court to continue',
      'continueText': 'Continue',
      
      // Profile & Settings
      'profile': 'Profile',
      'editProfile': 'Edit Profile',
      'settings': 'Settings',
      'language': 'Language',
      'selectLanguage': 'Select your preferred language',
      'privacyPolicy': 'Privacy Policy',
      'aboutApp': 'About App',
      'version': 'Version',
      'personalInformation': 'Personal Information',
      'contactDetails': 'Contact Details',
      'security': 'Security',
      'currentPassword': 'Current Password',
      'newPassword': 'New Password',
      'saveChanges': 'Save Changes',
      'profileUpdated': 'Profile updated successfully!',
      
      // Admin
      'adminDashboard': 'Admin Dashboard',
      'manageCourts': 'Manage Courts',
      'manageReservations': 'Manage Reservations',
      'clientManagement': 'Client Management',
      'pointsManagement': 'Points Management',
      'totalUsers': 'Total Users',
      'totalBookings': 'Total Bookings',
      'totalRevenue': 'Total Revenue',
      'recentBookings': 'Recent Bookings',
      'searchReservations': 'Search reservations...',
      'all': 'All',
      'active': 'Active',
      'filterByStatus': 'Filter by Status',
      'manageUserPoints': 'Manage user points and transactions',
      'users': 'Users',
      'transactions': 'Transactions',
      'searchUsers': 'Search by name, email or phone...',
      'recharge': 'Recharge',
      'rechargePoints': 'Recharge Points',
      'enterAmount': 'Enter amount',
      'confirm': 'Confirm',
      'pointsRecharged': 'Points recharged successfully!',
      'credit': 'Credit',
      'debit': 'Debit',
      'booking': 'Booking',
      'clients': 'Clients',
      'searchClients': 'Search by name, email or phone...',
      'viewDetails': 'View Details',
      'clientDetails': 'Client Details',
      'totalSpent': 'Total Spent',
      'bookingHistory': 'Booking History',
      'noBookingsFound': 'No bookings found',
      
      // Courts
      'courtDetails': 'Court Details',
      'description': 'Description',
      'amenities': 'Amenities',
      'location': 'Location',
      
      // General
      'home': 'Home',
      'points': 'Points',
      'save': 'Save',
      'close': 'Close',
      'search': 'Search',
      'filter': 'Filter',
      'refresh': 'Refresh',
      'loading': 'Loading...',
      'error': 'Error',
      'noResultsFound': 'No results found',
      'tryAgain': 'Try Again',
      
      // Onboarding
      'skip': 'Skip',
      'next': 'Next',
      'getStarted': 'Get Started',
      'findPerfectCourt': 'Find Your Perfect Court',
      'findPerfectCourtDesc': 'Browse through 5 premium padel courts with detailed information and real-time availability.',
      'bookInstantly': 'Book Instantly',
      'bookInstantlyDesc': 'Select your preferred time slot and book your court in seconds with our intuitive calendar interface.',
      'payYourWay': 'Pay Your Way',
      'payYourWayDesc': 'Choose between Click-to-Pay for instant payment or use in-app points for seamless booking.',
      
      // Privacy Policy
      'yourPrivacyMatters': 'Your Privacy Matters',
      'lastUpdated': 'Last updated: January 2024',
      'informationWeCollect': '1. Information We Collect',
      'informationWeCollectDesc': 'We collect information you provide directly to us, including your name, email address, phone number, and booking history. We also collect usage data and device information to improve our services.',
      'howWeUseInfo': '2. How We Use Your Information',
      'howWeUseInfoDesc': 'We use the information we collect to provide, maintain, and improve our services, process your bookings, send you notifications, and respond to your requests.',
      'informationSharing': '3. Information Sharing',
      'informationSharingDesc': 'We do not sell your personal information. We may share your information with service providers who help us operate our platform and with court venues to process your bookings.',
      'dataSecurity': '4. Data Security',
      'dataSecurityDesc': 'We implement appropriate security measures to protect your personal information. However, no method of transmission over the internet is 100% secure.',
      'yourRights': '5. Your Rights',
      'yourRightsDesc': 'You have the right to access, update, or delete your personal information. You can do this through your account settings or by contacting our support team.',
      'cookiesTracking': '6. Cookies and Tracking',
      'cookiesTrackingDesc': 'We use cookies and similar tracking technologies to track activity on our service and hold certain information to improve your experience.',
      'childrensPrivacy': '7. Children\'s Privacy',
      'childrensPrivacyDesc': 'Our service is not intended for children under 13 years of age. We do not knowingly collect personal information from children under 13.',
      'changesToPolicy': '8. Changes to This Policy',
      'changesToPolicyDesc': 'We may update our Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy on this page and updating the "last updated" date.',
      'contactUs': 'Contact Us',
      'contactUsDesc': 'If you have any questions about this Privacy Policy, please contact us:',
      
      // About App
      'aboutRallyUp': 'About RallyUp',
      'aboutOurApp': 'About Our App',
      'aboutAppDesc': 'RallyUp is your premier platform for booking badminton courts. We make it easy to find, book, and manage your court reservations, all in one place. Whether you\'re a casual player or a competitive athlete, RallyUp helps you get on the court faster.',
      'keyFeatures': 'Key Features',
      'easyCourtBooking': 'Easy Court Booking',
      'easyCourtBookingDesc': 'Book your favorite courts in seconds',
      'pointsSystem': 'Points System',
      'pointsSystemDesc': 'Earn and use points for your bookings',
      'bookingHistoryFeature': 'Booking History',
      'bookingHistoryFeatureDesc': 'Track all your past and upcoming bookings',
      'notificationsFeature': 'Notifications',
      'notificationsFeatureDesc': 'Get reminders for your bookings',
      'credits': 'Credits',
      'developedBy': 'Developed with ❤️ by the RallyUp Team',
      'copyright': '© 2024 RallyUp. All rights reserved.',
      'getInTouch': 'Get in Touch',
      'emailUs': 'Email Us',
      'visitWebsite': 'Visit Website',
      'reportBug': 'Report a Bug',
      'reportIssues': 'Report issues',
      'termsOfService': 'Terms of Service',
      
      // Settings Screen
      'manageAccountPreferences': 'Manage your account and preferences',
      'account': 'Account',
      'updateProfileDetails': 'Update your profile details',
      'preferences': 'Preferences',
      'legal': 'Legal',
      'viewPrivacyPolicy': 'View our privacy policy',
      'about': 'About',
      'appVersionInfo': 'App version & information',
      'theme': 'Theme',
      'light': 'Light',
      'dark': 'Dark',
      'system': 'System',
      
      // Edit Profile Screen
      'firstName': 'First Name',
      'lastName': 'Last Name',
      'emailAddress': 'Email Address',
      'enterFirstName': 'Please enter your first name',
      'enterLastName': 'Please enter your last name',
      'enterEmail': 'Please enter your email',
      'enterValidEmail': 'Please enter a valid email',
      'enterPhoneNumber': 'Please enter your phone number',
      'changeYourPassword': 'Change your password',
      'leaveBlankToKeep': 'Leave blank to keep current',
      'passwordMinLength': 'Password must be at least 6 characters',
      'profileUpdatedSuccessfully': 'Profile updated successfully!',
      
      // Admin Dashboard
      'adminPanel': 'Admin Panel',
      'manageReservationsPoints': 'Manage reservations, points, and clients',
      'reservations': 'Reservations',
      'viewManageBookings': 'View and manage all bookings',
      'rechargeUserPoints': 'Recharge user points and view transactions',
      'viewUsersBookingHistory': 'View users and their booking history',
      
      // Home Screen
      'loadingCourts': 'Loading courts...',
      'noCourtsAvailable': 'No courts available',
      'viewAll': 'View All',
      'slotsAvailable': 'slots available',
      
      // Booking
      'paymentMethod': 'Payment Method',
      'clickToPay': 'Click-to-Pay',
      'instantPayment': 'Instant payment',
      'usePoints': 'Use Points',
      'pointsAvailable': 'points available',
      'userNotFound': 'User not found',
      'insufficientPointsContact': 'Insufficient points. Please choose Click-to-Pay or contact admin to recharge.',
      'bookingConfirmed': '🎉 Booking confirmed successfully!',
      'reservationCode': 'Reservation Code',
      'showCodeAtEntrance': 'Show this code at the entrance',
      'bookingSuccessMessage': 'Your court has been successfully reserved!',
      'backToHome': 'Back to Home',
      'paymentMethodUsed': 'Payment Method',
      
      // Court Details
      'selectTimeSlots': 'Select Time Slot',
      'slotsAvailableToday': 'slots available today',
      'noSlotsAvailable': 'No time slots available for this date',
      'bookThisSlot': 'Book this slot',
      'availableTimeSlots': 'Available Time Slots',
      'aboutThisCourt': 'About this court',
      'slots': 'slots',
      'hello': 'Hello',
      'bookPerfectCourt': 'Book your perfect padel court',
      'payWithCard': 'Pay with your credit or debit card',
      'payWithPoints': 'Pay with Points',
      'oneHour': '1 hour',
      'pts': 'pts',
      'yourPoints': 'Your Points',
      'collapse': 'Collapse',
      'expand': 'Expand',
      'courts': 'Courts',
      'fullyBooked': 'Fully Booked',
      'timeSlotsAvailable': 'time slots available',
      'facilities': 'Facilities',
      'ledLighting': 'LED Lighting',
      'premiumTurf': 'Premium Turf',
      'shower': 'Shower',
      'parking': 'Parking',
      'history': 'History',
      'noNotifications': 'No notifications',
      'welcomeToPadel': 'Welcome to Padel',
      'bookYourCourtToday': 'Book your court today',
      'playWithFriends': 'Play with Friends',
      'enjoyTheBestCourts': 'Enjoy the best courts',
      'qualityEquipment': 'Quality Equipment',
      'professionalService': 'Professional service',
      
      // Court Details Screen
      'chooseTimeSlot': 'Choose Time Slot',
      'details': 'Details',
      'availableSlots': 'Available',
      'bookedSlots': 'Booked',
      'noTimeSlotsAvailable': 'No time slots available',
      'selectedTime': 'Selected Time',
      'continue': 'Continue',
    },
    'fr': {
      // Auth
      'login': 'Connexion',
      'register': 'S\'inscrire',
      'email': 'E-mail',
      'password': 'Mot de passe',
      'confirmPassword': 'Confirmer le mot de passe',
      'fullName': 'Nom complet',
      'phoneNumber': 'Numéro de téléphone',
      'forgotPassword': 'Mot de passe oublié ?',
      'dontHaveAccount': "Vous n'avez pas de compte ?",
      'alreadyHaveAccount': 'Vous avez déjà un compte ?',
      'signUp': 'S\'inscrire',
      'signIn': 'Se connecter',
      'logout': 'Déconnexion',
      'confirmLogout': 'Êtes-vous sûr de vouloir vous déconnecter ?',
      'cancel': 'Annuler',
      
      // Home
      'welcomeBack': 'Bon retour',
      'bookACourt': 'Réserver un terrain',
      'viewBookings': 'Voir les réservations',
      'myPoints': 'Mes points',
      'availableCourts': 'Terrains disponibles',
      'searchCourts': 'Rechercher des terrains...',
      'pointsPerHour': 'pts/heure',
      'bookNow': 'Réserver maintenant',
      
      // Booking
      'selectDate': 'Sélectionner la date',
      'selectTimeSlot': 'Sélectionner l\'heure',
      'available': 'Disponible',
      'booked': 'Réservé',
      'confirmBooking': 'Confirmer la réservation',
      'bookingDetails': 'Détails de la réservation',
      'court': 'Terrain',
      'date': 'Date',
      'time': 'Heure',
      'duration': 'Durée',
      'totalPoints': 'Points totaux',
      'hour': 'heure',
      'hours': 'heures',
      'bookingSuccess': 'Réservation confirmée avec succès !',
      'insufficientPoints': 'Points insuffisants',
      'bookingHistory': 'Historique des réservations',
      'upcoming': 'À venir',
      'completed': 'Terminé',
      'cancelled': 'Annulé',
      'cancelBooking': 'Annuler la réservation',
      'confirmCancelBooking': 'Êtes-vous sûr de vouloir annuler cette réservation ?',
      'quickBooking': 'Réservation rapide',
      'selectCourt': 'Sélectionner le terrain',
      'selectDateAndCourt': 'Sélectionner la date et le terrain pour continuer',
      'continueText': 'Continuer',
      
      // Profile & Settings
      'profile': 'Profil',
      'editProfile': 'Modifier le profil',
      'settings': 'Paramètres',
      'language': 'Langue',
      'selectLanguage': 'Sélectionnez votre langue préférée',
      'privacyPolicy': 'Politique de confidentialité',
      'aboutApp': 'À propos de l\'application',
      'version': 'Version',
      'personalInformation': 'Informations personnelles',
      'contactDetails': 'Coordonnées',
      'security': 'Sécurité',
      'currentPassword': 'Mot de passe actuel',
      'newPassword': 'Nouveau mot de passe',
      'saveChanges': 'Enregistrer les modifications',
      'profileUpdated': 'Profil mis à jour avec succès !',
      
      // Admin
      'adminDashboard': 'Tableau de bord Admin',
      'manageCourts': 'Gérer les terrains',
      'manageReservations': 'Gérer les réservations',
      'clientManagement': 'Gestion des clients',
      'pointsManagement': 'Gestion des points',
      'totalUsers': 'Total utilisateurs',
      'totalBookings': 'Total réservations',
      'totalRevenue': 'Revenu total',
      'recentBookings': 'Réservations récentes',
      'searchReservations': 'Rechercher des réservations...',
      'all': 'Tout',
      'active': 'Actif',
      'filterByStatus': 'Filtrer par statut',
      'manageUserPoints': 'Gérer les points et transactions utilisateur',
      'users': 'Utilisateurs',
      'transactions': 'Transactions',
      'searchUsers': 'Rechercher par nom, e-mail ou téléphone...',
      'recharge': 'Recharger',
      'rechargePoints': 'Recharger les points',
      'enterAmount': 'Entrer le montant',
      'confirm': 'Confirmer',
      'pointsRecharged': 'Points rechargés avec succès !',
      'credit': 'Crédit',
      'debit': 'Débit',
      'booking': 'Réservation',
      'clients': 'Clients',
      'searchClients': 'Rechercher par nom, e-mail ou téléphone...',
      'viewDetails': 'Voir les détails',
      'clientDetails': 'Détails du client',
      'totalSpent': 'Total dépensé',
      'bookingHistory': 'Historique des réservations',
      'noBookingsFound': 'Aucune réservation trouvée',
      
      // Courts
      'courtDetails': 'Détails du terrain',
      'description': 'Description',
      'amenities': 'Équipements',
      'location': 'Emplacement',
      
      // General
      'home': 'Accueil',
      'points': 'Points',
      'save': 'Enregistrer',
      'close': 'Fermer',
      'search': 'Rechercher',
      'filter': 'Filtrer',
      'refresh': 'Actualiser',
      'loading': 'Chargement...',
      'error': 'Erreur',
      'noResultsFound': 'Aucun résultat trouvé',
      'tryAgain': 'Réessayer',
      
      // Onboarding
      'skip': 'Passer',
      'next': 'Suivant',
      'getStarted': 'Commencer',
      'findPerfectCourt': 'Trouvez votre terrain idéal',
      'findPerfectCourtDesc': 'Parcourez 5 terrains de padel premium avec des informations détaillées et une disponibilité en temps réel.',
      'bookInstantly': 'Réservez instantanément',
      'bookInstantlyDesc': 'Sélectionnez votre créneau horaire préféré et réservez votre terrain en quelques secondes avec notre interface de calendrier intuitive.',
      'payYourWay': 'Payez à votre façon',
      'payYourWayDesc': 'Choisissez entre Click-to-Pay pour un paiement instantané ou utilisez des points dans l\'application pour une réservation transparente.',
      
      // Privacy Policy
      'yourPrivacyMatters': 'Votre vie privée compte',
      'lastUpdated': 'Dernière mise à jour : Janvier 2024',
      'informationWeCollect': '1. Informations que nous collectons',
      'informationWeCollectDesc': 'Nous collectons les informations que vous nous fournissez directement, y compris votre nom, adresse e-mail, numéro de téléphone et historique de réservation. Nous collectons également des données d\'utilisation et des informations sur l\'appareil pour améliorer nos services.',
      'howWeUseInfo': '2. Comment nous utilisons vos informations',
      'howWeUseInfoDesc': 'Nous utilisons les informations que nous collectons pour fournir, maintenir et améliorer nos services, traiter vos réservations, vous envoyer des notifications et répondre à vos demandes.',
      'informationSharing': '3. Partage d\'informations',
      'informationSharingDesc': 'Nous ne vendons pas vos informations personnelles. Nous pouvons partager vos informations avec des prestataires de services qui nous aident à exploiter notre plateforme et avec des terrains pour traiter vos réservations.',
      'dataSecurity': '4. Sécurité des données',
      'dataSecurityDesc': 'Nous mettons en œuvre des mesures de sécurité appropriées pour protéger vos informations personnelles. Cependant, aucune méthode de transmission sur Internet n\'est 100% sécurisée.',
      'yourRights': '5. Vos droits',
      'yourRightsDesc': 'Vous avez le droit d\'accéder, de mettre à jour ou de supprimer vos informations personnelles. Vous pouvez le faire via les paramètres de votre compte ou en contactant notre équipe d\'assistance.',
      'cookiesTracking': '6. Cookies et suivi',
      'cookiesTrackingDesc': 'Nous utilisons des cookies et des technologies de suivi similaires pour suivre l\'activité sur notre service et conserver certaines informations pour améliorer votre expérience.',
      'childrensPrivacy': '7. Confidentialité des enfants',
      'childrensPrivacyDesc': 'Notre service n\'est pas destiné aux enfants de moins de 13 ans. Nous ne collectons pas sciemment d\'informations personnelles d\'enfants de moins de 13 ans.',
      'changesToPolicy': '8. Modifications de cette politique',
      'changesToPolicyDesc': 'Nous pouvons mettre à jour notre politique de confidentialité de temps en temps. Nous vous informerons de toute modification en publiant la nouvelle politique de confidentialité sur cette page et en mettant à jour la date de "dernière mise à jour".',
      'contactUs': 'Contactez-nous',
      'contactUsDesc': 'Si vous avez des questions concernant cette politique de confidentialité, veuillez nous contacter :',
      
      // About App
      'aboutRallyUp': 'À propos de RallyUp',
      'aboutOurApp': 'À propos de notre application',
      'aboutAppDesc': 'RallyUp est votre plateforme de premier choix pour réserver des terrains de badminton. Nous facilitons la recherche, la réservation et la gestion de vos réservations de terrains, le tout en un seul endroit. Que vous soyez un joueur occasionnel ou un athlète compétitif, RallyUp vous aide à accéder au terrain plus rapidement.',
      'keyFeatures': 'Fonctionnalités clés',
      'easyCourtBooking': 'Réservation facile de terrain',
      'easyCourtBookingDesc': 'Réservez vos terrains préférés en quelques secondes',
      'pointsSystem': 'Système de points',
      'pointsSystemDesc': 'Gagnez et utilisez des points pour vos réservations',
      'bookingHistoryFeature': 'Historique des réservations',
      'bookingHistoryFeatureDesc': 'Suivez toutes vos réservations passées et à venir',
      'notificationsFeature': 'Notifications',
      'notificationsFeatureDesc': 'Recevez des rappels pour vos réservations',
      'credits': 'Crédits',
      'developedBy': 'Développé avec ❤️ par l\'équipe RallyUp',
      'copyright': '© 2024 RallyUp. Tous droits réservés.',
      'getInTouch': 'Contactez-nous',
      'emailUs': 'Envoyez-nous un e-mail',
      'visitWebsite': 'Visitez le site Web',
      'reportBug': 'Signaler un bug',
      'reportIssues': 'Signaler des problèmes',
      'termsOfService': 'Conditions d\'utilisation',
      
      // Settings Screen
      'manageAccountPreferences': 'Gérer votre compte et vos préférences',
      'account': 'Compte',
      'updateProfileDetails': 'Mettez à jour les détails de votre profil',
      'preferences': 'Préférences',
      'legal': 'Juridique',
      'viewPrivacyPolicy': 'Voir notre politique de confidentialité',
      'about': 'À propos',
      'appVersionInfo': 'Version et informations de l\'application',
      'theme': 'Thème',
      'light': 'Clair',
      'dark': 'Sombre',
      'system': 'Système',
      
      // Edit Profile Screen
      'firstName': 'Prénom',
      'lastName': 'Nom',
      'emailAddress': 'Adresse e-mail',
      'enterFirstName': 'Veuillez entrer votre prénom',
      'enterLastName': 'Veuillez entrer votre nom',
      'enterEmail': 'Veuillez entrer votre e-mail',
      'enterValidEmail': 'Veuillez entrer un e-mail valide',
      'enterPhoneNumber': 'Veuillez entrer votre numéro de téléphone',
      'changeYourPassword': 'Changez votre mot de passe',
      'leaveBlankToKeep': 'Laisser vide pour conserver le mot de passe actuel',
      'passwordMinLength': 'Le mot de passe doit contenir au moins 6 caractères',
      'profileUpdatedSuccessfully': 'Profil mis à jour avec succès !',
      
      // Admin Dashboard
      'adminPanel': 'Panneau d\'administration',
      'manageReservationsPoints': 'Gérer les réservations, les points et les clients',
      'reservations': 'Réservations',
      'viewManageBookings': 'Voir et gérer toutes les réservations',
      'rechargeUserPoints': 'Recharger les points utilisateur et voir les transactions',
      'viewUsersBookingHistory': 'Voir les utilisateurs et leur historique de réservation',
      
      // Home Screen
      'loadingCourts': 'Chargement des terrains...',
      'noCourtsAvailable': 'Aucun terrain disponible',
      'viewAll': 'Voir tout',
      'slotsAvailable': 'créneaux disponibles',
      
      // Booking
      'paymentMethod': 'Mode de paiement',
      'clickToPay': 'Click-to-Pay',
      'instantPayment': 'Paiement instantané',
      'usePoints': 'Utiliser des points',
      'pointsAvailable': 'points disponibles',
      'userNotFound': 'Utilisateur non trouvé',
      'insufficientPointsContact': 'Points insuffisants. Veuillez choisir Click-to-Pay ou contacter l\'administrateur pour recharger.',
      'bookingConfirmed': '🎉 Réservation confirmée avec succès !',
      'reservationCode': 'Code de réservation',
      'showCodeAtEntrance': 'Montrez ce code à l\'entrée',
      'bookingSuccessMessage': 'Votre terrain a été réservé avec succès !',
      'backToHome': 'Retour à l\'accueil',
      'paymentMethodUsed': 'Méthode de paiement',
      
      // Court Details
      'selectTimeSlots': 'Sélectionner un créneau horaire',
      'slotsAvailableToday': 'créneaux disponibles aujourd\'hui',
      'noSlotsAvailable': 'Aucun créneau horaire disponible pour cette date',
      'bookThisSlot': 'Réserver ce créneau',
      'availableTimeSlots': 'Créneaux horaires disponibles',
      'aboutThisCourt': 'À propos de ce terrain',
      'slots': 'créneaux',
      'hello': 'Bonjour',
      'bookPerfectCourt': 'Réservez votre terrain de padel idéal',
      'payWithCard': 'Payez avec votre carte de crédit ou de débit',
      'payWithPoints': 'Payer avec des points',
      'oneHour': '1 heure',
      'pts': 'pts',
      'yourPoints': 'Vos points',
      'collapse': 'Réduire',
      'expand': 'Développer',
      'courts': 'Terrains',
      'fullyBooked': 'Complet',
      'timeSlotsAvailable': 'créneaux disponibles',
      'facilities': 'Installations',
      'ledLighting': 'Éclairage LED',
      'premiumTurf': 'Gazon Premium',
      'shower': 'Douche',
      'parking': 'Parking',
      'history': 'Historique',
      'noNotifications': 'Aucune notification',
      'welcomeToPadel': 'Bienvenue au Padel',
      'bookYourCourtToday': 'Réservez votre terrain aujourd\'hui',
      'playWithFriends': 'Jouez avec des amis',
      'enjoyTheBestCourts': 'Profitez des meilleurs terrains',
      'qualityEquipment': 'Équipement de qualité',
      'professionalService': 'Service professionnel',
      
      // Court Details Screen
      'chooseTimeSlot': 'Choisir un créneau horaire',
      'details': 'Détails',
      'availableSlots': 'Disponible',
      'bookedSlots': 'Réservé',
      'noTimeSlotsAvailable': 'Aucun créneau horaire disponible',
      'selectedTime': 'Heure sélectionnée',
      'continue': 'Continuer',
    },
  };

  String translate(String key) => _localizedValues[locale.languageCode]?[key] ?? key;

  // Getters for common translations
  String get login => translate('login');
  String get register => translate('register');
  String get email => translate('email');
  String get password => translate('password');
  String get confirmPassword => translate('confirmPassword');
  String get fullName => translate('fullName');
  String get phoneNumber => translate('phoneNumber');
  String get forgotPassword => translate('forgotPassword');
  String get dontHaveAccount => translate('dontHaveAccount');
  String get alreadyHaveAccount => translate('alreadyHaveAccount');
  String get signUp => translate('signUp');
  String get signIn => translate('signIn');
  String get logout => translate('logout');
  String get confirmLogout => translate('confirmLogout');
  String get cancel => translate('cancel');
  String get welcomeBack => translate('welcomeBack');
  String get bookACourt => translate('bookACourt');
  String get viewBookings => translate('viewBookings');
  String get myPoints => translate('myPoints');
  String get availableCourts => translate('availableCourts');
  String get searchCourts => translate('searchCourts');
  String get pointsPerHour => translate('pointsPerHour');
  String get bookNow => translate('bookNow');
  String get selectDate => translate('selectDate');
  String get selectTimeSlot => translate('selectTimeSlot');
  String get available => translate('available');
  String get booked => translate('booked');
  String get confirmBooking => translate('confirmBooking');
  String get bookingDetails => translate('bookingDetails');
  String get court => translate('court');
  String get date => translate('date');
  String get time => translate('time');
  String get duration => translate('duration');
  String get totalPoints => translate('totalPoints');
  String get hour => translate('hour');
  String get hours => translate('hours');
  String get bookingSuccess => translate('bookingSuccess');
  String get insufficientPoints => translate('insufficientPoints');
  String get bookingHistory => translate('bookingHistory');
  String get upcoming => translate('upcoming');
  String get completed => translate('completed');
  String get cancelled => translate('cancelled');
  String get cancelBooking => translate('cancelBooking');
  String get confirmCancelBooking => translate('confirmCancelBooking');
  String get quickBooking => translate('quickBooking');
  String get selectCourt => translate('selectCourt');
  String get selectDateAndCourt => translate('selectDateAndCourt');
  String get continueText => translate('continueText');
  String get profile => translate('profile');
  String get editProfile => translate('editProfile');
  String get settings => translate('settings');
  String get language => translate('language');
  String get selectLanguage => translate('selectLanguage');
  String get privacyPolicy => translate('privacyPolicy');
  String get aboutApp => translate('aboutApp');
  String get version => translate('version');
  String get personalInformation => translate('personalInformation');
  String get contactDetails => translate('contactDetails');
  String get security => translate('security');
  String get currentPassword => translate('currentPassword');
  String get newPassword => translate('newPassword');
  String get saveChanges => translate('saveChanges');
  String get profileUpdated => translate('profileUpdated');
  String get adminDashboard => translate('adminDashboard');
  String get manageCourts => translate('manageCourts');
  String get manageReservations => translate('manageReservations');
  String get clientManagement => translate('clientManagement');
  String get pointsManagement => translate('pointsManagement');
  String get totalUsers => translate('totalUsers');
  String get totalBookings => translate('totalBookings');
  String get totalRevenue => translate('totalRevenue');
  String get recentBookings => translate('recentBookings');
  String get searchReservations => translate('searchReservations');
  String get all => translate('all');
  String get active => translate('active');
  String get filterByStatus => translate('filterByStatus');
  String get manageUserPoints => translate('manageUserPoints');
  String get users => translate('users');
  String get transactions => translate('transactions');
  String get searchUsers => translate('searchUsers');
  String get recharge => translate('recharge');
  String get rechargePoints => translate('rechargePoints');
  String get enterAmount => translate('enterAmount');
  String get confirm => translate('confirm');
  String get pointsRecharged => translate('pointsRecharged');
  String get credit => translate('credit');
  String get debit => translate('debit');
  String get booking => translate('booking');
  String get clients => translate('clients');
  String get searchClients => translate('searchClients');
  String get viewDetails => translate('viewDetails');
  String get clientDetails => translate('clientDetails');
  String get totalSpent => translate('totalSpent');
  String get noBookingsFound => translate('noBookingsFound');
  String get courtDetails => translate('courtDetails');
  String get description => translate('description');
  String get amenities => translate('amenities');
  String get location => translate('location');
  String get home => translate('home');
  String get points => translate('points');
  String get save => translate('save');
  String get close => translate('close');
  String get search => translate('search');
  String get filter => translate('filter');
  String get refresh => translate('refresh');
  String get loading => translate('loading');
  String get error => translate('error');
  String get noResultsFound => translate('noResultsFound');
  String get tryAgain => translate('tryAgain');
  String get skip => translate('skip');
  String get next => translate('next');
  String get getStarted => translate('getStarted');
  String get findPerfectCourt => translate('findPerfectCourt');
  String get findPerfectCourtDesc => translate('findPerfectCourtDesc');
  String get bookInstantly => translate('bookInstantly');
  String get bookInstantlyDesc => translate('bookInstantlyDesc');
  String get payYourWay => translate('payYourWay');
  String get payYourWayDesc => translate('payYourWayDesc');
  String get yourPrivacyMatters => translate('yourPrivacyMatters');
  String get lastUpdated => translate('lastUpdated');
  String get informationWeCollect => translate('informationWeCollect');
  String get informationWeCollectDesc => translate('informationWeCollectDesc');
  String get howWeUseInfo => translate('howWeUseInfo');
  String get howWeUseInfoDesc => translate('howWeUseInfoDesc');
  String get informationSharing => translate('informationSharing');
  String get informationSharingDesc => translate('informationSharingDesc');
  String get dataSecurity => translate('dataSecurity');
  String get dataSecurityDesc => translate('dataSecurityDesc');
  String get yourRights => translate('yourRights');
  String get yourRightsDesc => translate('yourRightsDesc');
  String get cookiesTracking => translate('cookiesTracking');
  String get cookiesTrackingDesc => translate('cookiesTrackingDesc');
  String get childrensPrivacy => translate('childrensPrivacy');
  String get childrensPrivacyDesc => translate('childrensPrivacyDesc');
  String get changesToPolicy => translate('changesToPolicy');
  String get changesToPolicyDesc => translate('changesToPolicyDesc');
  String get contactUs => translate('contactUs');
  String get contactUsDesc => translate('contactUsDesc');
  String get aboutRallyUp => translate('aboutRallyUp');
  String get aboutOurApp => translate('aboutOurApp');
  String get aboutAppDesc => translate('aboutAppDesc');
  String get keyFeatures => translate('keyFeatures');
  String get easyCourtBooking => translate('easyCourtBooking');
  String get easyCourtBookingDesc => translate('easyCourtBookingDesc');
  String get pointsSystem => translate('pointsSystem');
  String get pointsSystemDesc => translate('pointsSystemDesc');
  String get bookingHistoryFeature => translate('bookingHistoryFeature');
  String get bookingHistoryFeatureDesc => translate('bookingHistoryFeatureDesc');
  String get notificationsFeature => translate('notificationsFeature');
  String get notificationsFeatureDesc => translate('notificationsFeatureDesc');
  String get credits => translate('credits');
  String get developedBy => translate('developedBy');
  String get copyright => translate('copyright');
  String get getInTouch => translate('getInTouch');
  String get emailUs => translate('emailUs');
  String get visitWebsite => translate('visitWebsite');
  String get reportBug => translate('reportBug');
  String get reportIssues => translate('reportIssues');
  String get termsOfService => translate('termsOfService');
  String get adminPanel => translate('adminPanel');
  String get manageReservationsPoints => translate('manageReservationsPoints');
  String get reservations => translate('reservations');
  String get viewManageBookings => translate('viewManageBookings');
  String get rechargeUserPoints => translate('rechargeUserPoints');
  String get viewUsersBookingHistory => translate('viewUsersBookingHistory');
  String get loadingCourts => translate('loadingCourts');
  String get noCourtsAvailable => translate('noCourtsAvailable');
  String get viewAll => translate('viewAll');
  String get slotsAvailable => translate('slotsAvailable');
  String get paymentMethod => translate('paymentMethod');
  String get clickToPay => translate('clickToPay');
  String get instantPayment => translate('instantPayment');
  String get usePoints => translate('usePoints');
  String get pointsAvailable => translate('pointsAvailable');
  String get userNotFound => translate('userNotFound');
  String get insufficientPointsContact => translate('insufficientPointsContact');
  String get bookingConfirmed => translate('bookingConfirmed');
  String get selectTimeSlots => translate('selectTimeSlots');
  String get slotsAvailableToday => translate('slotsAvailableToday');
  String get noSlotsAvailable => translate('noSlotsAvailable');
  String get bookThisSlot => translate('bookThisSlot');
  String get availableTimeSlots => translate('availableTimeSlots');
  String get aboutThisCourt => translate('aboutThisCourt');
  String get slots => translate('slots');
  String get hello => translate('hello');
  String get bookPerfectCourt => translate('bookPerfectCourt');
  String get payWithCard => translate('payWithCard');
  String get payWithPoints => translate('payWithPoints');
  String get oneHour => translate('oneHour');
  String get pts => translate('pts');
  String get yourPoints => translate('yourPoints');
  String get collapse => translate('collapse');
  String get expand => translate('expand');
  String get courts => translate('courts');
  String get fullyBooked => translate('fullyBooked');
  String get timeSlotsAvailable => translate('timeSlotsAvailable');
  String get facilities => translate('facilities');
  String get ledLighting => translate('ledLighting');
  String get premiumTurf => translate('premiumTurf');
  String get shower => translate('shower');
  String get parking => translate('parking');
  String get history => translate('history');
  String get noNotifications => translate('noNotifications');
  String get welcomeToPadel => translate('welcomeToPadel');
  String get bookYourCourtToday => translate('bookYourCourtToday');
  String get playWithFriends => translate('playWithFriends');
  String get enjoyTheBestCourts => translate('enjoyTheBestCourts');
  String get qualityEquipment => translate('qualityEquipment');
  String get professionalService => translate('professionalService');
  String get reservationCode => translate('reservationCode');
  String get showCodeAtEntrance => translate('showCodeAtEntrance');
  String get bookingSuccessMessage => translate('bookingSuccessMessage');
  String get backToHome => translate('backToHome');
  String get paymentMethodUsed => translate('paymentMethodUsed');
  String get manageAccountPreferences => translate('manageAccountPreferences');
  String get account => translate('account');
  String get updateProfileDetails => translate('updateProfileDetails');
  String get preferences => translate('preferences');
  String get legal => translate('legal');
  String get viewPrivacyPolicy => translate('viewPrivacyPolicy');
  String get about => translate('about');
  String get appVersionInfo => translate('appVersionInfo');
  String get theme => translate('theme');
  String get light => translate('light');
  String get dark => translate('dark');
  String get system => translate('system');
  String get firstName => translate('firstName');
  String get lastName => translate('lastName');
  String get emailAddress => translate('emailAddress');
  String get enterFirstName => translate('enterFirstName');
  String get enterLastName => translate('enterLastName');
  String get enterEmail => translate('enterEmail');
  String get enterValidEmail => translate('enterValidEmail');
  String get enterPhoneNumber => translate('enterPhoneNumber');
  String get changeYourPassword => translate('changeYourPassword');
  String get leaveBlankToKeep => translate('leaveBlankToKeep');
  String get passwordMinLength => translate('passwordMinLength');
  String get profileUpdatedSuccessfully => translate('profileUpdatedSuccessfully');
  String get chooseTimeSlot => translate('chooseTimeSlot');
  String get details => translate('details');
  String get availableSlots => translate('availableSlots');
  String get bookedSlots => translate('bookedSlots');
  String get noTimeSlotsAvailable => translate('noTimeSlotsAvailable');
  String get selectedTime => translate('selectedTime');
  String get continueBtn => translate('continue');
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'fr'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async => AppLocalizations(locale);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
