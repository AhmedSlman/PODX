// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'PodX';

  @override
  String get login => 'Login';

  @override
  String get loginWelcome => 'Welcome back, log in to continue.';

  @override
  String get loginEmailHint => 'Email';

  @override
  String get loginEmailPlaceholder => 'name@example.com';

  @override
  String get loginPasswordHint => 'Password';

  @override
  String get loginPasswordPlaceholder => '••••••••';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get register => 'Register';

  @override
  String get registerWelcome => 'Join us today and start your journey.';

  @override
  String get registerNameHint => 'Full Name';

  @override
  String get registerNamePlaceholder => 'John Doe';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get validationFieldRequired => 'This field is required';

  @override
  String get validationPhoneRequired => 'Phone number is required';

  @override
  String get validationPhoneShort => 'Phone number is too short';

  @override
  String get validationEmailRequired => 'Email is required';

  @override
  String get validationEmailInvalid => 'Invalid email address';

  @override
  String get validationPasswordRequired => 'Password is required';

  @override
  String get validationPasswordShort => 'Password is too short';

  @override
  String get validationPasswordMismatch => 'Passwords do not match';

  @override
  String get validationTooShort => 'Minimum length is';

  @override
  String get requestCancelled => 'Request was cancelled';

  @override
  String get badCertificate => 'Bad certificate';

  @override
  String get tooManyRequests => 'Too many requests';

  @override
  String get unexpectedErrorOccurred => 'An unexpected error occurred';

  @override
  String get dataFormatError => 'Data format error';

  @override
  String get networkConnectionError => 'Network connection error';

  @override
  String get serverErrorOccurred => 'Server error';

  @override
  String get noInternetConnection => 'No internet connection';

  @override
  String get connectionTimeout => 'Connection timeout';

  @override
  String get cacheErrorOccurred => 'Cache error';

  @override
  String get authenticationFailed => 'Authentication failed';

  @override
  String get noPermissionAccessResource => 'No permission to access resource';

  @override
  String get resourceNotFound => 'Resource not found';

  @override
  String get invalidInputData => 'Invalid input data';

  @override
  String get badRequest => 'Bad request';

  @override
  String get noDataAvailable => 'No data available';

  @override
  String get checkInternetConnection => 'Please check your internet connection';

  @override
  String get serverErrorTryLater => 'Server error, please try again later';

  @override
  String get pleaseLoginAgain => 'Please login again';

  @override
  String get checkInputData => 'Please check your input data';

  @override
  String get no => 'No';

  @override
  String get yes => 'Yes';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Gallery';

  @override
  String get commonNoImagesSelected => 'No images selected';

  @override
  String get commonError => 'Error';

  @override
  String get cartCancel => 'Cancel';

  @override
  String get logoutConfirm => 'Logout';

  @override
  String get logoutConfirmMessage => 'Are you sure you want to logout?';

  @override
  String get pay => 'Pay';

  @override
  String get paymentSuccess => 'Payment successful';

  @override
  String get paymentFailed => 'Payment failed';

  @override
  String get cancel => 'Cancel';

  @override
  String get requireAuthTitle => 'Login Required';

  @override
  String get requireAuthSub => 'You need to login to perform this action';

  @override
  String get requireAuthContinue => 'Login';

  @override
  String get requireAuthCancel => 'Cancel';

  @override
  String get commonViewCart => 'View Cart';

  @override
  String get error => 'Error';

  @override
  String get pageNotFound => 'Page not found';

  @override
  String get backToHome => 'Back to Home';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get deleteAccountTitle => 'Delete Account';

  @override
  String get deleteAccountMessage =>
      'Are you sure you want to delete your account?';

  @override
  String get cartDelete => 'Delete';

  @override
  String get logoutConfirmTitle => 'Logout';

  @override
  String get profileImageOptional => 'Optional';

  @override
  String get profileImageDescription =>
      'Upload a profile picture to personalize your account';

  @override
  String get homeTitle => 'Home';

  @override
  String homeWelcomeBack(Object name) {
    return 'Welcome back, $name';
  }

  @override
  String get homeSearchHint => 'Search designs, products...';

  @override
  String get homeDiscover => 'Discover Designs';

  @override
  String get homeTrending => 'Trending Designs';

  @override
  String get seeAll => 'See All';

  @override
  String get featuredCollections => 'Featured Collections';

  @override
  String get newArrivals => 'New Arrivals';

  @override
  String get readyMadeHoodies => 'Ready-Made Hoodies';

  @override
  String get readyMade => 'Categories';

  @override
  String get selectProduct => 'Select Product';

  @override
  String get customize => 'Customize';

  @override
  String get navHome => 'Home';

  @override
  String get navDesigns => 'Library';

  @override
  String get navCart => 'Cart';

  @override
  String get navProfile => 'Profile';

  @override
  String get shopNow => 'Shop Now';

  @override
  String get customizerTitle => 'Customize Product';

  @override
  String get customizerDone => 'Done';

  @override
  String get customizerAddDesign => 'Add Design';

  @override
  String get customizerAddToCart => 'Add to Cart';

  @override
  String get customizerProductColor => 'Product Color';

  @override
  String get customizerProductSize => 'Size';

  @override
  String get customizerFrontView => 'Front View';

  @override
  String get customizerBackView => 'Back View';

  @override
  String get customizerImmersiveView => 'Immersive View';

  @override
  String get customizerDesignLibrary => 'Design Library';

  @override
  String get customizerSearchDesigns => 'Search for designs...';

  @override
  String get customizerPureWhite => 'Pure White';

  @override
  String get customizerDeepBlack => 'Deep Black';

  @override
  String get customizerHeatherGrey => 'Heather Grey';

  @override
  String get customizerMidnightNavy => 'Midnight Navy';

  @override
  String get customizerProductTitle => 'Premium Oversized Hoodie';

  @override
  String get customizerProductDescription => '100% Cotton • 320 GSM';

  @override
  String customizerPrice(Object price) {
    return 'LE $price';
  }

  @override
  String get cartTitle => 'My Cart';

  @override
  String get cartEmptyTitle => 'Your cart is empty';

  @override
  String get cartEmptySub =>
      'Looks like you haven\'t added\nanything to your cart yet';

  @override
  String cartItemSize(Object size) {
    return 'Size: $size';
  }

  @override
  String cartItemColor(Object color) {
    return 'Color: $color';
  }

  @override
  String get cartItemCustomDesign => 'Custom Design';

  @override
  String cartPrice(Object price) {
    return 'LE $price';
  }

  @override
  String get cartPromoHint => 'Enter Promo Code';

  @override
  String get cartPromoApply => 'Apply';

  @override
  String get cartPromoRemove => 'Remove';

  @override
  String get cartSubtotal => 'Subtotal';

  @override
  String get cartDiscount => 'Discount';

  @override
  String get cartShipping => 'Shipping';

  @override
  String get cartTotal => 'Total';

  @override
  String get cartProceedCheckout => 'Proceed to Checkout';

  @override
  String get designAbout => 'About this design';

  @override
  String get designTags => 'Tags';

  @override
  String get designApply => 'Apply Design to Product';

  @override
  String get designsLibrary => 'Designs Library';

  @override
  String get profileEditAccount => 'Edit Account';

  @override
  String get profileMyOrders => 'My Orders';

  @override
  String get profileMyDesigns => 'My Designs';

  @override
  String get profileChangeLanguage => 'Change Language';

  @override
  String get profileLogout => 'Logout';

  @override
  String get profileErrorLoading => 'Error loading profile';
}
