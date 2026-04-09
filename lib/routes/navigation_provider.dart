// import 'package:flutter/material.dart';
// import '../utils/constants.dart';

// /// Manages app-level navigation state via Provider.
// /// Extend this as you add real features.
// class NavigationProvider extends ChangeNotifier {
//   String _currentRoute = AppRoutes.splash;
//   int _onboardingPage = 0;

//   // ── Selected design flow data (UI state only) ─────────────────────────────
//   String? _plotSize;
//   String? _plotType;
//   String? _location;
//   int _floors = 1;
//   int _rooms = 2;
//   int _bathrooms = 1;
//   bool _hasParking = false;
//   String? _selectedStyle;
//   int? _selectedDesignIndex;

//   // ── Getters ───────────────────────────────────────────────────────────────
//   String get currentRoute => _currentRoute;
//   int get onboardingPage => _onboardingPage;
//   String? get plotSize => _plotSize;
//   String? get plotType => _plotType;
//   String? get location => _location;
//   int get floors => _floors;
//   int get rooms => _rooms;
//   int get bathrooms => _bathrooms;
//   bool get hasParking => _hasParking;
//   String? get selectedStyle => _selectedStyle;
//   int? get selectedDesignIndex => _selectedDesignIndex;

//   // ── Navigation ────────────────────────────────────────────────────────────
//   void navigateTo(BuildContext context, String route, {Object? arguments}) {
//     _currentRoute = route;
//     notifyListeners();
//     Navigator.pushNamed(context, route, arguments: arguments);
//   }

//   void navigateAndReplace(BuildContext context, String route,
//       {Object? arguments}) {
//     _currentRoute = route;
//     notifyListeners();
//     Navigator.pushReplacementNamed(context, route, arguments: arguments);
//   }

//   void goBack(BuildContext context) {
//     if (Navigator.canPop(context)) {
//       Navigator.pop(context);
//       notifyListeners();
//     }
//   }

//   // ── Onboarding ────────────────────────────────────────────────────────────
//   void setOnboardingPage(int page) {
//     _onboardingPage = page;
//     notifyListeners();
//   }

//   // ── Plot input ────────────────────────────────────────────────────────────
//   void setPlotDetails({String? size, String? type, String? location}) {
//     _plotSize = size ?? _plotSize;
//     _plotType = type ?? _plotType;
//     _location = location ?? _location;
//     notifyListeners();
//   }

//   // ── Requirements ─────────────────────────────────────────────────────────
//   void setFloors(int value) {
//     _floors = value;
//     notifyListeners();
//   }

//   void setRooms(int value) {
//     _rooms = value;
//     notifyListeners();
//   }

//   void setBathrooms(int value) {
//     _bathrooms = value;
//     notifyListeners();
//   }

//   void toggleParking() {
//     _hasParking = !_hasParking;
//     notifyListeners();
//   }

//   // ── Style ─────────────────────────────────────────────────────────────────
//   void setSelectedStyle(String style) {
//     _selectedStyle = style;
//     notifyListeners();
//   }

//   // ── Results ───────────────────────────────────────────────────────────────
//   void setSelectedDesign(int index) {
//     _selectedDesignIndex = index;
//     notifyListeners();
//   }

//   // ── Reset flow ────────────────────────────────────────────────────────────
//   void resetDesignFlow() {
//     _plotSize = null;
//     _plotType = null;
//     _location = null;
//     _floors = 1;
//     _rooms = 2;
//     _bathrooms = 1;
//     _hasParking = false;
//     _selectedStyle = null;
//     _selectedDesignIndex = null;
//     notifyListeners();
//   }

//   // ════════════════════════════════════════════════════════════════════════════
//   // EDIT PROFILE
//   // ════════════════════════════════════════════════════════════════════════════
//   String _profileName = 'Ahmed Hassan';
//   String _profileEmail = 'ahmed.hassan@gmail.com';
//   String _profilePhone = '+92 300 0000000';
//   String _profileBio = 'Architecture enthusiast & AI design lover.';
//   int _avatarIndex = 0;

//   String get profileName => _profileName;
//   String get profileEmail => _profileEmail;
//   String get profilePhone => _profilePhone;
//   String get profileBio => _profileBio;
//   int get avatarIndex => _avatarIndex;

//   void updateProfile(
//       {String? name,
//       String? email,
//       String? phone,
//       String? bio,
//       int? avatarIndex}) {
//     if (name != null) _profileName = name;
//     if (email != null) _profileEmail = email;
//     if (phone != null) _profilePhone = phone;
//     if (bio != null) _profileBio = bio;
//     if (avatarIndex != null) _avatarIndex = avatarIndex;
//     notifyListeners();
//   }

//   // ════════════════════════════════════════════════════════════════════════════
//   // NOTIFICATIONS
//   // ════════════════════════════════════════════════════════════════════════════
//   bool _notifPush = true;
//   bool _notifEmail = true;
//   bool _notifDesignReady = true;
//   bool _notifPromo = false;
//   bool _notifSound = true;
//   bool _notifVibration = true;
//   bool _notifNewFeatures = false;

//   bool get notifPush => _notifPush;
//   bool get notifEmail => _notifEmail;
//   bool get notifDesignReady => _notifDesignReady;
//   bool get notifPromo => _notifPromo;
//   bool get notifSound => _notifSound;
//   bool get notifVibration => _notifVibration;
//   bool get notifNewFeatures => _notifNewFeatures;

//   void toggleNotif(String key) {
//     switch (key) {
//       case 'push':
//         _notifPush = !_notifPush;
//         break;
//       case 'email':
//         _notifEmail = !_notifEmail;
//         break;
//       case 'designReady':
//         _notifDesignReady = !_notifDesignReady;
//         break;
//       case 'promo':
//         _notifPromo = !_notifPromo;
//         break;
//       case 'sound':
//         _notifSound = !_notifSound;
//         break;
//       case 'vibration':
//         _notifVibration = !_notifVibration;
//         break;
//       case 'newFeatures':
//         _notifNewFeatures = !_notifNewFeatures;
//         break;
//     }
//     notifyListeners();
//   }

//   // ════════════════════════════════════════════════════════════════════════════
//   // DESIGN PREFERENCES
//   // ════════════════════════════════════════════════════════════════════════════
//   String _prefStyle = 'Modern';
//   String _prefUnit = 'Marla';
//   String _prefLanguage = 'English';
//   String _prefCurrency = 'PKR';
//   bool _prefGridView = false;
//   bool _prefAutoSave = true;
//   bool _prefHdRender = true;
//   int _prefQuality = 2;

//   String get prefStyle => _prefStyle;
//   String get prefUnit => _prefUnit;
//   String get prefLanguage => _prefLanguage;
//   String get prefCurrency => _prefCurrency;
//   bool get prefGridView => _prefGridView;
//   bool get prefAutoSave => _prefAutoSave;
//   bool get prefHdRender => _prefHdRender;
//   int get prefQuality => _prefQuality;

//   void setDesignPref(
//       {String? style,
//       String? unit,
//       String? language,
//       String? currency,
//       bool? gridView,
//       bool? autoSave,
//       bool? hdRender,
//       int? quality}) {
//     if (style != null) _prefStyle = style;
//     if (unit != null) _prefUnit = unit;
//     if (language != null) _prefLanguage = language;
//     if (currency != null) _prefCurrency = currency;
//     if (gridView != null) _prefGridView = gridView;
//     if (autoSave != null) _prefAutoSave = autoSave;
//     if (hdRender != null) _prefHdRender = hdRender;
//     if (quality != null) _prefQuality = quality;
//     notifyListeners();
//   }

//   // ════════════════════════════════════════════════════════════════════════════
//   // PRIVACY & SECURITY
//   // ════════════════════════════════════════════════════════════════════════════
//   bool _privBiometric = false;
//   bool _privTwoFactor = false;
//   bool _privActivityLog = true;
//   bool _privDataSharing = false;
//   bool _privShowOnline = true;
//   bool _privAnalytics = true;

//   bool get privBiometric => _privBiometric;
//   bool get privTwoFactor => _privTwoFactor;
//   bool get privActivityLog => _privActivityLog;
//   bool get privDataSharing => _privDataSharing;
//   bool get privShowOnline => _privShowOnline;
//   bool get privAnalytics => _privAnalytics;

//   void togglePrivacy(String key) {
//     switch (key) {
//       case 'biometric':
//         _privBiometric = !_privBiometric;
//         break;
//       case 'twoFactor':
//         _privTwoFactor = !_privTwoFactor;
//         break;
//       case 'activityLog':
//         _privActivityLog = !_privActivityLog;
//         break;
//       case 'dataSharing':
//         _privDataSharing = !_privDataSharing;
//         break;
//       case 'showOnline':
//         _privShowOnline = !_privShowOnline;
//         break;
//       case 'analytics':
//         _privAnalytics = !_privAnalytics;
//         break;
//     }
//     notifyListeners();
//   }

//   // ════════════════════════════════════════════════════════════════════════════
//   // SUBSCRIPTION
//   // ════════════════════════════════════════════════════════════════════════════
//   String _currentPlan = 'Pro';
//   final int _aiCredits = 42;

//   String get currentPlan => _currentPlan;
//   int get aiCredits => _aiCredits;

//   void setPlan(String plan) {
//     _currentPlan = plan;
//     notifyListeners();
//   }

//   // ════════════════════════════════════════════════════════════════════════════
//   // SIGN OUT
//   // ════════════════════════════════════════════════════════════════════════════
//   void signOut(BuildContext context) {
//     resetDesignFlow();
//     _currentPlan = 'Free';
//     notifyListeners();
//     Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false);
//   }

//   // ════════════════════════════════════════════════════════════════════════════
//   // INTERIOR DESIGN STATE
//   // ════════════════════════════════════════════════════════════════════════════
//   String? _selectedRoomType;
//   String? _interiorStyle;
//   String? _uploadedImagePath; // local file path from image_picker
//   int? _selectedInteriorDesignIndex;

//   // Interior getters
//   String? get selectedRoomType => _selectedRoomType;
//   String? get interiorStyle => _interiorStyle;
//   String? get uploadedImagePath => _uploadedImagePath;
//   int? get selectedInteriorDesignIndex => _selectedInteriorDesignIndex;

//   // Interior setters
//   void setRoomType(String type) {
//     _selectedRoomType = type;
//     notifyListeners();
//   }

//   void setInteriorStyle(String style) {
//     _interiorStyle = style;
//     notifyListeners();
//   }

//   void setUploadedImage(String path) {
//     _uploadedImagePath = path;
//     notifyListeners();
//   }

//   void setSelectedInteriorDesign(int i) {
//     _selectedInteriorDesignIndex = i;
//     notifyListeners();
//   }

//   void resetInteriorFlow() {
//     _selectedRoomType = null;
//     _interiorStyle = null;
//     _uploadedImagePath = null;
//     _selectedInteriorDesignIndex = null;
//     notifyListeners();
//   }
// }

// import 'package:flutter/material.dart';
// import '../utils/constants.dart';
// import '../utils/prompt_generator.dart';

// // ─────────────────────────────────────────────────────────────────────────────
// // NavigationProvider — Sara App State
// //
// // Flow:
// //   User sab select kare → "Generate" tap kare
// //   → Provider khud prompt banaye (background)
// //   → AiGenerationService ko bheje
// //   → Results dikhaaye
// //
// //   User ko prompt dikhta nahi — fully automatic!
// // ─────────────────────────────────────────────────────────────────────────────
// class NavigationProvider extends ChangeNotifier {
//   // ── Current Route ─────────────────────────────────────────────────────────
//   String _currentRoute = AppRoutes.splash;
//   String get currentRoute => _currentRoute;

//   // ══════════════════════════════════════════════════════════════════════════
//   // ARCHITECTURE DESIGN FLOW
//   // ══════════════════════════════════════════════════════════════════════════

//   // ── Plot Details ──────────────────────────────────────────────────────────
//   String? _plotSize;
//   String? _plotUnit;
//   String? _plotType;
//   String? _location;

//   String? get plotSize => _plotSize;
//   String? get plotUnit => _plotUnit;
//   String? get plotType => _plotType;
//   String? get location => _location;

//   void setPlotDetails({
//     String? size,
//     String? unit,
//     String? type,
//     String? location,
//   }) {
//     if (size != null) _plotSize = size;
//     if (unit != null) _plotUnit = unit;
//     if (type != null) _plotType = type;
//     if (location != null) _location = location;
//     notifyListeners();
//   }

//   // ── Requirements ──────────────────────────────────────────────────────────
//   int _floors = 1;
//   int _rooms = 2;
//   int _bathrooms = 1;
//   bool _hasParking = false;
//   bool _hasGarden = false;
//   bool _hasBasement = false;
//   bool _hasRoofTop = false;
//   List<String> _extraRooms = [];

//   int get floors => _floors;
//   int get rooms => _rooms;
//   int get bathrooms => _bathrooms;
//   bool get hasParking => _hasParking;
//   bool get hasGarden => _hasGarden;
//   bool get hasBasement => _hasBasement;
//   bool get hasRoofTop => _hasRoofTop;
//   List<String> get extraRooms => List.unmodifiable(_extraRooms);

//   void setFloors(int v) {
//     _floors = v;
//     notifyListeners();
//   }

//   void setRooms(int v) {
//     _rooms = v;
//     notifyListeners();
//   }

//   void setBathrooms(int v) {
//     _bathrooms = v;
//     notifyListeners();
//   }

//   void toggleParking() {
//     _hasParking = !_hasParking;
//     notifyListeners();
//   }

//   void toggleGarden() {
//     _hasGarden = !_hasGarden;
//     notifyListeners();
//   }

//   void toggleBasement() {
//     _hasBasement = !_hasBasement;
//     notifyListeners();
//   }

//   void toggleRoofTop() {
//     _hasRoofTop = !_hasRoofTop;
//     notifyListeners();
//   }

//   void toggleExtraRoom(String room) {
//     _extraRooms.contains(room)
//         ? _extraRooms.remove(room)
//         : _extraRooms.add(room);
//     notifyListeners();
//   }

//   // ── Design Style ──────────────────────────────────────────────────────────
//   String? _selectedStyle;
//   int? _selectedDesignIndex;

//   String? get selectedStyle => _selectedStyle;
//   int? get selectedDesignIndex => _selectedDesignIndex;

//   void setSelectedStyle(String s) {
//     _selectedStyle = s;
//     notifyListeners();
//   }

//   void setSelectedDesign(int i) {
//     _selectedDesignIndex = i;
//     notifyListeners();
//   }

//   // ── AI Generation State — Architecture ───────────────────────────────────
//   bool _archIsGenerating = false;
//   List<String> _archGeneratedImages = [];
//   String? _archGenerationError;

//   bool get archIsGenerating => _archIsGenerating;
//   List<String> get archGeneratedImages =>
//       List.unmodifiable(_archGeneratedImages);
//   String? get archGenerationError => _archGenerationError;
//   bool get archHasResults => _archGeneratedImages.isNotEmpty;

//   // ─────────────────────────────────────────────────────────────────────────
//   // MAIN FUNCTION: User "Generate Design" tap kare → yeh call ho
//   //
//   // 1. User inputs se prompt banao (automatic)
//   // 2. AI service ko bhejo (background mein)
//   // 3. Results store karo
//   // 4. User ko results dikhao
//   // ─────────────────────────────────────────────────────────────────────────
//   Future<void> generateArchitectureDesign() async {
//     _archIsGenerating = true;
//     _archGenerationError = null;
//     _archGeneratedImages = [];
//     notifyListeners();

//     try {
//       // Step 1: User inputs se prompt automatically banta hai
//       final prompt = PromptGenerator.architecture(
//         i: ArchitectureInputs(
//           plotSize: _plotSize,
//           plotUnit: _plotUnit,
//           plotType: _plotType,
//           location: _location,
//           floors: _floors,
//           rooms: _rooms,
//           bathrooms: _bathrooms,
//           hasParking: _hasParking,
//           hasGarden: _hasGarden,
//           hasBasement: _hasBasement,
//           hasRoofTop: _hasRoofTop,
//           extraRooms: _extraRooms,
//           style: _selectedStyle ?? 'Modern',
//         ),
//       );

//       // Step 2: AI service ko bhejo (real API baad mein lagegi)
//       final images = await AiGenerationService.generateArchitecture(
//         prompt: prompt,
//       );

//       // Step 3: Results store karo
//       _archGeneratedImages = images;
//     } catch (e) {
//       _archGenerationError = 'Design generate nahi hui. Dobara try karein.';
//     } finally {
//       _archIsGenerating = false;
//       notifyListeners();
//     }
//   }

//   // ── Reset Architecture Flow ───────────────────────────────────────────────
//   void resetDesignFlow() {
//     _plotSize = null;
//     _plotUnit = null;
//     _plotType = null;
//     _location = null;
//     _floors = 1;
//     _rooms = 2;
//     _bathrooms = 1;
//     _hasParking = false;
//     _hasGarden = false;
//     _hasBasement = false;
//     _hasRoofTop = false;
//     _extraRooms = [];
//     _selectedStyle = null;
//     _selectedDesignIndex = null;
//     _archIsGenerating = false;
//     _archGeneratedImages = [];
//     _archGenerationError = null;
//     notifyListeners();
//   }

//   // ══════════════════════════════════════════════════════════════════════════
//   // INTERIOR DESIGN FLOW
//   // ══════════════════════════════════════════════════════════════════════════

//   String? _selectedRoomType;
//   String? _interiorStyle;
//   String? _uploadedImagePath;
//   int? _selectedInteriorDesignIndex;

//   String? get selectedRoomType => _selectedRoomType;
//   String? get interiorStyle => _interiorStyle;
//   String? get uploadedImagePath => _uploadedImagePath;
//   int? get selectedInteriorDesignIndex => _selectedInteriorDesignIndex;

//   void setRoomType(String t) {
//     _selectedRoomType = t;
//     notifyListeners();
//   }

//   void setInteriorStyle(String s) {
//     _interiorStyle = s;
//     notifyListeners();
//   }

//   void setUploadedImage(String p) {
//     _uploadedImagePath = p;
//     notifyListeners();
//   }

//   void setSelectedInteriorDesign(int i) {
//     _selectedInteriorDesignIndex = i;
//     notifyListeners();
//   }

//   // ── AI Generation State — Interior ───────────────────────────────────────
//   bool _interiorIsGenerating = false;
//   List<String> _interiorGeneratedImages = [];
//   String? _interiorGenerationError;

//   bool get interiorIsGenerating => _interiorIsGenerating;
//   List<String> get interiorGeneratedImages =>
//       List.unmodifiable(_interiorGeneratedImages);
//   String? get interiorGenerationError => _interiorGenerationError;
//   bool get interiorHasResults => _interiorGeneratedImages.isNotEmpty;

//   // ─────────────────────────────────────────────────────────────────────────
//   // INTERIOR: User "Generate Interior" tap kare → yeh call ho
//   // ─────────────────────────────────────────────────────────────────────────
//   Future<void> generateInteriorDesign() async {
//     if (_selectedRoomType == null || _interiorStyle == null) return;

//     _interiorIsGenerating = true;
//     _interiorGenerationError = null;
//     _interiorGeneratedImages = [];
//     notifyListeners();

//     try {
//       // Step 1: User inputs se interior prompt automatically banta hai
//       final prompt = PromptGenerator.interior(
//         i: InteriorInputs(
//           roomType: _selectedRoomType!,
//           style: _interiorStyle!,
//           uploadedImagePath: _uploadedImagePath,
//           location: _location,
//         ),
//       );

//       // Step 2: AI service ko bhejo
//       final images = await AiGenerationService.generateInterior(
//         prompt: prompt,
//         referenceImagePath: _uploadedImagePath,
//       );

//       // Step 3: Results store karo
//       _interiorGeneratedImages = images;
//     } catch (e) {
//       _interiorGenerationError =
//           'Interior design generate nahi hui. Dobara try karein.';
//     } finally {
//       _interiorIsGenerating = false;
//       notifyListeners();
//     }
//   }

//   // ── Reset Interior Flow ───────────────────────────────────────────────────
//   void resetInteriorFlow() {
//     _selectedRoomType = null;
//     _interiorStyle = null;
//     _uploadedImagePath = null;
//     _selectedInteriorDesignIndex = null;
//     _interiorIsGenerating = false;
//     _interiorGeneratedImages = [];
//     _interiorGenerationError = null;
//     notifyListeners();
//   }

//   // ══════════════════════════════════════════════════════════════════════════
//   // PROFILE STATE
//   // ══════════════════════════════════════════════════════════════════════════

//   String _profileName = 'Ahmed Hassan';
//   String _profileEmail = 'ahmed.hassan@gmail.com';
//   String _profilePhone = '+92 300 0000000';
//   String _profileBio = 'Architecture enthusiast & AI design lover.';
//   int _avatarIndex = 0;

//   String get profileName => _profileName;
//   String get profileEmail => _profileEmail;
//   String get profilePhone => _profilePhone;
//   String get profileBio => _profileBio;
//   int get avatarIndex => _avatarIndex;

//   void updateProfile({
//     String? name,
//     String? email,
//     String? phone,
//     String? bio,
//     int? avatarIndex,
//   }) {
//     if (name != null) _profileName = name;
//     if (email != null) _profileEmail = email;
//     if (phone != null) _profilePhone = phone;
//     if (bio != null) _profileBio = bio;
//     if (avatarIndex != null) _avatarIndex = avatarIndex;
//     notifyListeners();
//   }

//   // ══════════════════════════════════════════════════════════════════════════
//   // NOTIFICATIONS
//   // ══════════════════════════════════════════════════════════════════════════

//   bool _notifPush = true;
//   bool _notifEmail = true;
//   bool _notifDesignReady = true;
//   bool _notifPromo = false;
//   bool _notifSound = true;
//   bool _notifVibration = true;
//   bool _notifNewFeatures = false;

//   bool get notifPush => _notifPush;
//   bool get notifEmail => _notifEmail;
//   bool get notifDesignReady => _notifDesignReady;
//   bool get notifPromo => _notifPromo;
//   bool get notifSound => _notifSound;
//   bool get notifVibration => _notifVibration;
//   bool get notifNewFeatures => _notifNewFeatures;

//   void toggleNotif(String key) {
//     switch (key) {
//       case 'push':
//         _notifPush = !_notifPush;
//         break;
//       case 'email':
//         _notifEmail = !_notifEmail;
//         break;
//       case 'designReady':
//         _notifDesignReady = !_notifDesignReady;
//         break;
//       case 'promo':
//         _notifPromo = !_notifPromo;
//         break;
//       case 'sound':
//         _notifSound = !_notifSound;
//         break;
//       case 'vibration':
//         _notifVibration = !_notifVibration;
//         break;
//       case 'newFeatures':
//         _notifNewFeatures = !_notifNewFeatures;
//         break;
//     }
//     notifyListeners();
//   }

//   // ══════════════════════════════════════════════════════════════════════════
//   // DESIGN PREFERENCES
//   // ══════════════════════════════════════════════════════════════════════════

//   String _prefStyle = 'Modern';
//   String _prefUnit = 'Marla';
//   String _prefLanguage = 'English';
//   String _prefCurrency = 'PKR';
//   bool _prefGridView = false;
//   bool _prefAutoSave = true;
//   bool _prefHdRender = true;
//   int _prefQuality = 2;

//   String get prefStyle => _prefStyle;
//   String get prefUnit => _prefUnit;
//   String get prefLanguage => _prefLanguage;
//   String get prefCurrency => _prefCurrency;
//   bool get prefGridView => _prefGridView;
//   bool get prefAutoSave => _prefAutoSave;
//   bool get prefHdRender => _prefHdRender;
//   int get prefQuality => _prefQuality;

//   void setDesignPref({
//     String? style,
//     String? unit,
//     String? language,
//     String? currency,
//     bool? gridView,
//     bool? autoSave,
//     bool? hdRender,
//     int? quality,
//   }) {
//     if (style != null) _prefStyle = style;
//     if (unit != null) _prefUnit = unit;
//     if (language != null) _prefLanguage = language;
//     if (currency != null) _prefCurrency = currency;
//     if (gridView != null) _prefGridView = gridView;
//     if (autoSave != null) _prefAutoSave = autoSave;
//     if (hdRender != null) _prefHdRender = hdRender;
//     if (quality != null) _prefQuality = quality;
//     notifyListeners();
//   }

//   // ══════════════════════════════════════════════════════════════════════════
//   // PRIVACY & SECURITY
//   // ══════════════════════════════════════════════════════════════════════════

//   bool _privBiometric = false;
//   bool _privTwoFactor = false;
//   bool _privActivityLog = true;
//   bool _privDataSharing = false;
//   bool _privShowOnline = true;
//   bool _privAnalytics = true;

//   bool get privBiometric => _privBiometric;
//   bool get privTwoFactor => _privTwoFactor;
//   bool get privActivityLog => _privActivityLog;
//   bool get privDataSharing => _privDataSharing;
//   bool get privShowOnline => _privShowOnline;
//   bool get privAnalytics => _privAnalytics;

//   void togglePrivacy(String key) {
//     switch (key) {
//       case 'biometric':
//         _privBiometric = !_privBiometric;
//         break;
//       case 'twoFactor':
//         _privTwoFactor = !_privTwoFactor;
//         break;
//       case 'activityLog':
//         _privActivityLog = !_privActivityLog;
//         break;
//       case 'dataSharing':
//         _privDataSharing = !_privDataSharing;
//         break;
//       case 'showOnline':
//         _privShowOnline = !_privShowOnline;
//         break;
//       case 'analytics':
//         _privAnalytics = !_privAnalytics;
//         break;
//     }
//     notifyListeners();
//   }

//   // ══════════════════════════════════════════════════════════════════════════
//   // SUBSCRIPTION
//   // ══════════════════════════════════════════════════════════════════════════

//   String _currentPlan = 'Pro';
//   int _aiCredits = 42;

//   String get currentPlan => _currentPlan;
//   int get aiCredits => _aiCredits;

//   void setPlan(String plan) {
//     _currentPlan = plan;
//     notifyListeners();
//   }

//   // ══════════════════════════════════════════════════════════════════════════
//   // SIGN OUT
//   // ══════════════════════════════════════════════════════════════════════════

//   void signOut(BuildContext context) {
//     resetDesignFlow();
//     resetInteriorFlow();
//     _currentPlan = 'Free';
//     notifyListeners();
//     Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false);
//   }
// }

import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../utils/prompt_generator.dart';
import '../services/ai_service.dart';

// ─────────────────────────────────────────────────────────────────────────────
// NavigationProvider — Sara App State
//
// Flow:
//   User sab select kare → "Generate" tap kare
//   → Provider khud prompt banaye (background)
//   → AiGenerationService ko bheje
//   → Results dikhaaye
//
//   User ko prompt dikhta nahi — fully automatic!
// ─────────────────────────────────────────────────────────────────────────────
class NavigationProvider extends ChangeNotifier {
  // ── Current Route ─────────────────────────────────────────────────────────
  final String _currentRoute = AppRoutes.splash;
  String get currentRoute => _currentRoute;

  // ══════════════════════════════════════════════════════════════════════════
  // ARCHITECTURE DESIGN FLOW
  // ══════════════════════════════════════════════════════════════════════════

  // ── Plot Details ──────────────────────────────────────────────────────────
  String? _plotSize;
  String? _plotUnit;
  String? _plotType;
  String? _location;

  String? get plotSize => _plotSize;
  String? get plotUnit => _plotUnit;
  String? get plotType => _plotType;
  String? get location => _location;

  void setPlotDetails({
    String? size,
    String? unit,
    String? type,
    String? location,
  }) {
    if (size != null) _plotSize = size;
    if (unit != null) _plotUnit = unit;
    if (type != null) _plotType = type;
    if (location != null) _location = location;
    notifyListeners();
  }

  // ── Requirements ──────────────────────────────────────────────────────────
  int _floors = 1;
  int _rooms = 2;
  int _bathrooms = 1;
  bool _hasParking = false;
  bool _hasGarden = false;
  bool _hasBasement = false;
  bool _hasRoofTop = false;
  List<String> _extraRooms = [];

  int get floors => _floors;
  int get rooms => _rooms;
  int get bathrooms => _bathrooms;
  bool get hasParking => _hasParking;
  bool get hasGarden => _hasGarden;
  bool get hasBasement => _hasBasement;
  bool get hasRoofTop => _hasRoofTop;
  List<String> get extraRooms => List.unmodifiable(_extraRooms);

  void setFloors(int v) {
    _floors = v;
    notifyListeners();
  }

  void setRooms(int v) {
    _rooms = v;
    notifyListeners();
  }

  void setBathrooms(int v) {
    _bathrooms = v;
    notifyListeners();
  }

  void toggleParking() {
    _hasParking = !_hasParking;
    notifyListeners();
  }

  void toggleGarden() {
    _hasGarden = !_hasGarden;
    notifyListeners();
  }

  void toggleBasement() {
    _hasBasement = !_hasBasement;
    notifyListeners();
  }

  void toggleRoofTop() {
    _hasRoofTop = !_hasRoofTop;
    notifyListeners();
  }

  void toggleExtraRoom(String room) {
    _extraRooms.contains(room)
        ? _extraRooms.remove(room)
        : _extraRooms.add(room);
    notifyListeners();
  }

  // ── Design Style ──────────────────────────────────────────────────────────
  String? _selectedStyle;
  int? _selectedDesignIndex;

  String? get selectedStyle => _selectedStyle;
  int? get selectedDesignIndex => _selectedDesignIndex;

  void setSelectedStyle(String s) {
    _selectedStyle = s;
    notifyListeners();
  }

  void setSelectedDesign(int i) {
    _selectedDesignIndex = i;
    notifyListeners();
  }

  // ── AI Generation State — Architecture ───────────────────────────────────
  bool _archIsGenerating = false;
  List<String> _archGeneratedImages = [];
  String? _archGenerationError;

  bool get archIsGenerating => _archIsGenerating;
  List<String> get archGeneratedImages =>
      List.unmodifiable(_archGeneratedImages);
  String? get archGenerationError => _archGenerationError;
  bool get archHasResults => _archGeneratedImages.isNotEmpty;

  // ─────────────────────────────────────────────────────────────────────────
  // MAIN FUNCTION: User "Generate Design" tap kare → yeh call ho
  //
  // 1. User inputs se prompt banao (automatic)
  // 2. AI service ko bhejo (background mein)
  // 3. Results store karo
  // 4. User ko results dikhao
  // ─────────────────────────────────────────────────────────────────────────
  Future<void> generateArchitectureDesign() async {
    _archIsGenerating = true;
    _archGenerationError = null;
    _archGeneratedImages = [];
    notifyListeners();

    try {
      // Step 1: User inputs se prompt automatically banta hai
      final promptResult = PromptGenerator.architecture(
        i: ArchitectureInputs(
          plotSize: _plotSize,
          plotUnit: _plotUnit,
          plotType: _plotType,
          location: _location,
          floors: _floors,
          rooms: _rooms,
          bathrooms: _bathrooms,
          hasParking: _hasParking,
          hasGarden: _hasGarden,
          hasBasement: _hasBasement,
          hasRoofTop: _hasRoofTop,
          extraRooms: _extraRooms,
          style: _selectedStyle ?? 'Modern',
        ),
      );

      // Step 2: Hugging Face API ko bhejo
      final result = await HuggingFaceService.generateArchitectureWithBackup(
        prompt: promptResult.finalPrompt,
        negativePrompt: promptResult.negativePrompt,
        count: 3,
      );

      if (result.success) {
        // base64 encoded images store karo
        _archGeneratedImages = result.base64List;
      } else {
        _archGenerationError =
            result.error ?? 'Design generate nahi hui. Dobara try karein.';
      }
    } catch (e) {
      _archGenerationError = 'Design generate nahi hui. Dobara try karein.';
    } finally {
      _archIsGenerating = false;
      notifyListeners();
    }
  }

  // ── Reset Architecture Flow ───────────────────────────────────────────────
  void resetDesignFlow() {
    _plotSize = null;
    _plotUnit = null;
    _plotType = null;
    _location = null;
    _floors = 1;
    _rooms = 2;
    _bathrooms = 1;
    _hasParking = false;
    _hasGarden = false;
    _hasBasement = false;
    _hasRoofTop = false;
    _extraRooms = [];
    _selectedStyle = null;
    _selectedDesignIndex = null;
    _archIsGenerating = false;
    _archGeneratedImages = [];
    _archGenerationError = null;
    notifyListeners();
  }

  // ══════════════════════════════════════════════════════════════════════════
  // INTERIOR DESIGN FLOW
  // ══════════════════════════════════════════════════════════════════════════

  String? _selectedRoomType;
  String? _interiorStyle;
  String? _uploadedImagePath;
  int? _selectedInteriorDesignIndex;

  String? get selectedRoomType => _selectedRoomType;
  String? get interiorStyle => _interiorStyle;
  String? get uploadedImagePath => _uploadedImagePath;
  int? get selectedInteriorDesignIndex => _selectedInteriorDesignIndex;

  void setRoomType(String t) {
    _selectedRoomType = t;
    notifyListeners();
  }

  void setInteriorStyle(String s) {
    _interiorStyle = s;
    notifyListeners();
  }

  void setUploadedImage(String p) {
    _uploadedImagePath = p;
    notifyListeners();
  }

  void setSelectedInteriorDesign(int i) {
    _selectedInteriorDesignIndex = i;
    notifyListeners();
  }

  // ── AI Generation State — Interior ───────────────────────────────────────
  bool _interiorIsGenerating = false;
  List<String> _interiorGeneratedImages = [];
  String? _interiorGenerationError;

  bool get interiorIsGenerating => _interiorIsGenerating;
  List<String> get interiorGeneratedImages =>
      List.unmodifiable(_interiorGeneratedImages);
  String? get interiorGenerationError => _interiorGenerationError;
  bool get interiorHasResults => _interiorGeneratedImages.isNotEmpty;

  // ─────────────────────────────────────────────────────────────────────────
  // INTERIOR: User "Generate Interior" tap kare → yeh call ho
  // ─────────────────────────────────────────────────────────────────────────
  Future<void> generateInteriorDesign() async {
    if (_selectedRoomType == null || _interiorStyle == null) return;

    _interiorIsGenerating = true;
    _interiorGenerationError = null;
    _interiorGeneratedImages = [];
    notifyListeners();

    try {
      // Step 1: User inputs se interior prompt automatically banta hai
      final promptResult = PromptGenerator.interior(
        i: InteriorInputs(
          roomType: _selectedRoomType!,
          style: _interiorStyle!,
          uploadedImagePath: _uploadedImagePath,
          location: _location,
        ),
      );

      // Step 2: Hugging Face API ko bhejo
      final result = await HuggingFaceService.generateInteriorWithBackup(
        prompt: promptResult.finalPrompt,
        negativePrompt: promptResult.negativePrompt,
        count: 3,
      );

      if (result.success) {
        _interiorGeneratedImages = result.base64List;
      } else {
        _interiorGenerationError = result.error ??
            'Interior design generate nahi hui. Dobara try karein.';
      }
    } catch (e) {
      _interiorGenerationError =
          'Interior design generate nahi hui. Dobara try karein.';
    } finally {
      _interiorIsGenerating = false;
      notifyListeners();
    }
  }

  // ── Reset Interior Flow ───────────────────────────────────────────────────
  void resetInteriorFlow() {
    _selectedRoomType = null;
    _interiorStyle = null;
    _uploadedImagePath = null;
    _selectedInteriorDesignIndex = null;
    _interiorIsGenerating = false;
    _interiorGeneratedImages = [];
    _interiorGenerationError = null;
    notifyListeners();
  }

  // ══════════════════════════════════════════════════════════════════════════
  // PROFILE STATE
  // ══════════════════════════════════════════════════════════════════════════

  String _profileName = 'Ahmed Hassan';
  String _profileEmail = 'ahmed.hassan@gmail.com';
  String _profilePhone = '+92 300 0000000';
  String _profileBio = 'Architecture enthusiast & AI design lover.';
  int _avatarIndex = 0;

  String get profileName => _profileName;
  String get profileEmail => _profileEmail;
  String get profilePhone => _profilePhone;
  String get profileBio => _profileBio;
  int get avatarIndex => _avatarIndex;

  void updateProfile({
    String? name,
    String? email,
    String? phone,
    String? bio,
    int? avatarIndex,
  }) {
    if (name != null) _profileName = name;
    if (email != null) _profileEmail = email;
    if (phone != null) _profilePhone = phone;
    if (bio != null) _profileBio = bio;
    if (avatarIndex != null) _avatarIndex = avatarIndex;
    notifyListeners();
  }

  // ══════════════════════════════════════════════════════════════════════════
  // NOTIFICATIONS
  // ══════════════════════════════════════════════════════════════════════════

  bool _notifPush = true;
  bool _notifEmail = true;
  bool _notifDesignReady = true;
  bool _notifPromo = false;
  bool _notifSound = true;
  bool _notifVibration = true;
  bool _notifNewFeatures = false;

  bool get notifPush => _notifPush;
  bool get notifEmail => _notifEmail;
  bool get notifDesignReady => _notifDesignReady;
  bool get notifPromo => _notifPromo;
  bool get notifSound => _notifSound;
  bool get notifVibration => _notifVibration;
  bool get notifNewFeatures => _notifNewFeatures;

  void toggleNotif(String key) {
    switch (key) {
      case 'push':
        _notifPush = !_notifPush;
        break;
      case 'email':
        _notifEmail = !_notifEmail;
        break;
      case 'designReady':
        _notifDesignReady = !_notifDesignReady;
        break;
      case 'promo':
        _notifPromo = !_notifPromo;
        break;
      case 'sound':
        _notifSound = !_notifSound;
        break;
      case 'vibration':
        _notifVibration = !_notifVibration;
        break;
      case 'newFeatures':
        _notifNewFeatures = !_notifNewFeatures;
        break;
    }
    notifyListeners();
  }

  // ══════════════════════════════════════════════════════════════════════════
  // DESIGN PREFERENCES
  // ══════════════════════════════════════════════════════════════════════════

  String _prefStyle = 'Modern';
  String _prefUnit = 'Marla';
  String _prefLanguage = 'English';
  String _prefCurrency = 'PKR';
  bool _prefGridView = false;
  bool _prefAutoSave = true;
  bool _prefHdRender = true;
  int _prefQuality = 2;

  String get prefStyle => _prefStyle;
  String get prefUnit => _prefUnit;
  String get prefLanguage => _prefLanguage;
  String get prefCurrency => _prefCurrency;
  bool get prefGridView => _prefGridView;
  bool get prefAutoSave => _prefAutoSave;
  bool get prefHdRender => _prefHdRender;
  int get prefQuality => _prefQuality;

  void setDesignPref({
    String? style,
    String? unit,
    String? language,
    String? currency,
    bool? gridView,
    bool? autoSave,
    bool? hdRender,
    int? quality,
  }) {
    if (style != null) _prefStyle = style;
    if (unit != null) _prefUnit = unit;
    if (language != null) _prefLanguage = language;
    if (currency != null) _prefCurrency = currency;
    if (gridView != null) _prefGridView = gridView;
    if (autoSave != null) _prefAutoSave = autoSave;
    if (hdRender != null) _prefHdRender = hdRender;
    if (quality != null) _prefQuality = quality;
    notifyListeners();
  }

  // ══════════════════════════════════════════════════════════════════════════
  // PRIVACY & SECURITY
  // ══════════════════════════════════════════════════════════════════════════

  bool _privBiometric = false;
  bool _privTwoFactor = false;
  bool _privActivityLog = true;
  bool _privDataSharing = false;
  bool _privShowOnline = true;
  bool _privAnalytics = true;

  bool get privBiometric => _privBiometric;
  bool get privTwoFactor => _privTwoFactor;
  bool get privActivityLog => _privActivityLog;
  bool get privDataSharing => _privDataSharing;
  bool get privShowOnline => _privShowOnline;
  bool get privAnalytics => _privAnalytics;

  void togglePrivacy(String key) {
    switch (key) {
      case 'biometric':
        _privBiometric = !_privBiometric;
        break;
      case 'twoFactor':
        _privTwoFactor = !_privTwoFactor;
        break;
      case 'activityLog':
        _privActivityLog = !_privActivityLog;
        break;
      case 'dataSharing':
        _privDataSharing = !_privDataSharing;
        break;
      case 'showOnline':
        _privShowOnline = !_privShowOnline;
        break;
      case 'analytics':
        _privAnalytics = !_privAnalytics;
        break;
    }
    notifyListeners();
  }

  // ══════════════════════════════════════════════════════════════════════════
  // SUBSCRIPTION
  // ══════════════════════════════════════════════════════════════════════════

  String _currentPlan = 'Pro';
  final int _aiCredits = 42;

  String get currentPlan => _currentPlan;
  int get aiCredits => _aiCredits;

  void setPlan(String plan) {
    _currentPlan = plan;
    notifyListeners();
  }

  // ══════════════════════════════════════════════════════════════════════════
  // SIGN OUT
  // ══════════════════════════════════════════════════════════════════════════

  void signOut(BuildContext context) {
    resetDesignFlow();
    resetInteriorFlow();
    _currentPlan = 'Free';
    notifyListeners();
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false);
  }
}
