import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'بود إكس'**
  String get appTitle;

  /// No description provided for @login.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get login;

  /// No description provided for @loginWelcome.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بك مرة أخرى، سجل دخولك للمتابعة.'**
  String get loginWelcome;

  /// No description provided for @loginEmailHint.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get loginEmailHint;

  /// No description provided for @loginEmailPlaceholder.
  ///
  /// In ar, this message translates to:
  /// **'name@example.com'**
  String get loginEmailPlaceholder;

  /// No description provided for @loginPasswordHint.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get loginPasswordHint;

  /// No description provided for @loginPasswordPlaceholder.
  ///
  /// In ar, this message translates to:
  /// **'••••••••'**
  String get loginPasswordPlaceholder;

  /// No description provided for @forgotPassword.
  ///
  /// In ar, this message translates to:
  /// **'هل نسيت كلمة المرور؟'**
  String get forgotPassword;

  /// No description provided for @continueWithGoogle.
  ///
  /// In ar, this message translates to:
  /// **'المتابعة باستخدام Google'**
  String get continueWithGoogle;

  /// No description provided for @register.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get register;

  /// No description provided for @registerWelcome.
  ///
  /// In ar, this message translates to:
  /// **'انضم إلينا اليوم وابدأ رحلتك.'**
  String get registerWelcome;

  /// No description provided for @registerNameHint.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الكامل'**
  String get registerNameHint;

  /// No description provided for @registerNamePlaceholder.
  ///
  /// In ar, this message translates to:
  /// **'جون دو'**
  String get registerNamePlaceholder;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In ar, this message translates to:
  /// **'هل لديك حساب بالفعل؟'**
  String get alreadyHaveAccount;

  /// No description provided for @dontHaveAccount.
  ///
  /// In ar, this message translates to:
  /// **'ليس لديك حساب؟'**
  String get dontHaveAccount;

  /// No description provided for @validationFieldRequired.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحقل مطلوب'**
  String get validationFieldRequired;

  /// No description provided for @validationPhoneRequired.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف مطلوب'**
  String get validationPhoneRequired;

  /// No description provided for @validationPhoneShort.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف قصير جداً'**
  String get validationPhoneShort;

  /// No description provided for @validationEmailRequired.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني مطلوب'**
  String get validationEmailRequired;

  /// No description provided for @validationEmailInvalid.
  ///
  /// In ar, this message translates to:
  /// **'عنوان البريد الإلكتروني غير صالح'**
  String get validationEmailInvalid;

  /// No description provided for @validationPasswordRequired.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور مطلوبة'**
  String get validationPasswordRequired;

  /// No description provided for @validationPasswordShort.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور قصيرة جداً'**
  String get validationPasswordShort;

  /// No description provided for @validationPasswordMismatch.
  ///
  /// In ar, this message translates to:
  /// **'كلمتا المرور غير متطابقتين'**
  String get validationPasswordMismatch;

  /// No description provided for @validationTooShort.
  ///
  /// In ar, this message translates to:
  /// **'الحد الأدنى للطول هو'**
  String get validationTooShort;

  /// No description provided for @requestCancelled.
  ///
  /// In ar, this message translates to:
  /// **'تم إلغاء الطلب'**
  String get requestCancelled;

  /// No description provided for @badCertificate.
  ///
  /// In ar, this message translates to:
  /// **'شهادة غير صالحة'**
  String get badCertificate;

  /// No description provided for @tooManyRequests.
  ///
  /// In ar, this message translates to:
  /// **'طلبات كثيرة جداً'**
  String get tooManyRequests;

  /// No description provided for @unexpectedErrorOccurred.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ غير متوقع'**
  String get unexpectedErrorOccurred;

  /// No description provided for @dataFormatError.
  ///
  /// In ar, this message translates to:
  /// **'خطأ في تنسيق البيانات'**
  String get dataFormatError;

  /// No description provided for @networkConnectionError.
  ///
  /// In ar, this message translates to:
  /// **'خطأ في اتصال الشبكة'**
  String get networkConnectionError;

  /// No description provided for @serverErrorOccurred.
  ///
  /// In ar, this message translates to:
  /// **'خطأ في الخادم'**
  String get serverErrorOccurred;

  /// No description provided for @noInternetConnection.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت'**
  String get noInternetConnection;

  /// No description provided for @connectionTimeout.
  ///
  /// In ar, this message translates to:
  /// **'انتهت مهلة الاتصال'**
  String get connectionTimeout;

  /// No description provided for @cacheErrorOccurred.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ في ذاكرة التخزين المؤقت'**
  String get cacheErrorOccurred;

  /// No description provided for @authenticationFailed.
  ///
  /// In ar, this message translates to:
  /// **'فشلت المصادقة'**
  String get authenticationFailed;

  /// No description provided for @noPermissionAccessResource.
  ///
  /// In ar, this message translates to:
  /// **'ليس لديك الصلاحية للوصول'**
  String get noPermissionAccessResource;

  /// No description provided for @resourceNotFound.
  ///
  /// In ar, this message translates to:
  /// **'المورد غير موجود'**
  String get resourceNotFound;

  /// No description provided for @invalidInputData.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الإدخال غير صالحة'**
  String get invalidInputData;

  /// No description provided for @badRequest.
  ///
  /// In ar, this message translates to:
  /// **'طلب غير صالح'**
  String get badRequest;

  /// No description provided for @noDataAvailable.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد بيانات متاحة'**
  String get noDataAvailable;

  /// No description provided for @checkInternetConnection.
  ///
  /// In ar, this message translates to:
  /// **'يرجى التحقق من اتصالك بالإنترنت'**
  String get checkInternetConnection;

  /// No description provided for @serverErrorTryLater.
  ///
  /// In ar, this message translates to:
  /// **'خطأ في الخادم، يرجى المحاولة لاحقاً'**
  String get serverErrorTryLater;

  /// No description provided for @pleaseLoginAgain.
  ///
  /// In ar, this message translates to:
  /// **'يرجى تسجيل الدخول مرة أخرى'**
  String get pleaseLoginAgain;

  /// No description provided for @checkInputData.
  ///
  /// In ar, this message translates to:
  /// **'يرجى التحقق من بياناتك'**
  String get checkInputData;

  /// No description provided for @no.
  ///
  /// In ar, this message translates to:
  /// **'لا'**
  String get no;

  /// No description provided for @yes.
  ///
  /// In ar, this message translates to:
  /// **'نعم'**
  String get yes;

  /// No description provided for @camera.
  ///
  /// In ar, this message translates to:
  /// **'الكاميرا'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In ar, this message translates to:
  /// **'المعرض'**
  String get gallery;

  /// No description provided for @commonNoImagesSelected.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم تحديد أي صور'**
  String get commonNoImagesSelected;

  /// No description provided for @commonError.
  ///
  /// In ar, this message translates to:
  /// **'خطأ'**
  String get commonError;

  /// No description provided for @cartCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cartCancel;

  /// No description provided for @logoutConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get logoutConfirm;

  /// No description provided for @logoutConfirmMessage.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت متأكد أنك تريد تسجيل الخروج؟'**
  String get logoutConfirmMessage;

  /// No description provided for @pay.
  ///
  /// In ar, this message translates to:
  /// **'دفع'**
  String get pay;

  /// No description provided for @paymentSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم الدفع بنجاح'**
  String get paymentSuccess;

  /// No description provided for @paymentFailed.
  ///
  /// In ar, this message translates to:
  /// **'فشل الدفع'**
  String get paymentFailed;

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// No description provided for @requireAuthTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول مطلوب'**
  String get requireAuthTitle;

  /// No description provided for @requireAuthSub.
  ///
  /// In ar, this message translates to:
  /// **'يجب عليك تسجيل الدخول لتنفيذ هذا الإجراء'**
  String get requireAuthSub;

  /// No description provided for @requireAuthContinue.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get requireAuthContinue;

  /// No description provided for @requireAuthCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get requireAuthCancel;

  /// No description provided for @commonViewCart.
  ///
  /// In ar, this message translates to:
  /// **'عرض السلة'**
  String get commonViewCart;

  /// No description provided for @error.
  ///
  /// In ar, this message translates to:
  /// **'خطأ'**
  String get error;

  /// No description provided for @pageNotFound.
  ///
  /// In ar, this message translates to:
  /// **'الصفحة غير موجودة'**
  String get pageNotFound;

  /// No description provided for @backToHome.
  ///
  /// In ar, this message translates to:
  /// **'العودة للرئيسية'**
  String get backToHome;

  /// No description provided for @onboardingSkip.
  ///
  /// In ar, this message translates to:
  /// **'تخطي'**
  String get onboardingSkip;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountMessage.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت متأكد أنك تريد حذف حسابك؟'**
  String get deleteAccountMessage;

  /// No description provided for @cartDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get cartDelete;

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get logoutConfirmTitle;

  /// No description provided for @profileImageOptional.
  ///
  /// In ar, this message translates to:
  /// **'اختياري'**
  String get profileImageOptional;

  /// No description provided for @profileImageDescription.
  ///
  /// In ar, this message translates to:
  /// **'قم بتحميل صورة لملفك الشخصي'**
  String get profileImageDescription;

  /// No description provided for @homeTitle.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get homeTitle;

  /// No description provided for @homeWelcomeBack.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بك، {name}'**
  String homeWelcomeBack(Object name);

  /// No description provided for @homeSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن تصميمات، منتجات...'**
  String get homeSearchHint;

  /// No description provided for @homeDiscover.
  ///
  /// In ar, this message translates to:
  /// **'اكتشف التصميمات'**
  String get homeDiscover;

  /// No description provided for @homeTrending.
  ///
  /// In ar, this message translates to:
  /// **'تصميمات تريند'**
  String get homeTrending;

  /// No description provided for @seeAll.
  ///
  /// In ar, this message translates to:
  /// **'مشاهدة الكل'**
  String get seeAll;

  /// No description provided for @featuredCollections.
  ///
  /// In ar, this message translates to:
  /// **'مجموعات مميزة'**
  String get featuredCollections;

  /// No description provided for @newArrivals.
  ///
  /// In ar, this message translates to:
  /// **'وصل حديثاً'**
  String get newArrivals;

  /// No description provided for @readyMadeHoodies.
  ///
  /// In ar, this message translates to:
  /// **'هوديز جاهزة'**
  String get readyMadeHoodies;

  /// No description provided for @readyMade.
  ///
  /// In ar, this message translates to:
  /// **'الفئات'**
  String get readyMade;

  /// No description provided for @selectProduct.
  ///
  /// In ar, this message translates to:
  /// **'اختر المنتج'**
  String get selectProduct;

  /// No description provided for @customize.
  ///
  /// In ar, this message translates to:
  /// **'خصص منتجك'**
  String get customize;

  /// No description provided for @navHome.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get navHome;

  /// No description provided for @navDesigns.
  ///
  /// In ar, this message translates to:
  /// **'المكتبة'**
  String get navDesigns;

  /// No description provided for @navCart.
  ///
  /// In ar, this message translates to:
  /// **'السلة'**
  String get navCart;

  /// No description provided for @navProfile.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get navProfile;

  /// No description provided for @shopNow.
  ///
  /// In ar, this message translates to:
  /// **'تسوق الآن'**
  String get shopNow;

  /// No description provided for @customizerTitle.
  ///
  /// In ar, this message translates to:
  /// **'خصص منتجك'**
  String get customizerTitle;

  /// No description provided for @customizerDone.
  ///
  /// In ar, this message translates to:
  /// **'تم'**
  String get customizerDone;

  /// No description provided for @customizerAddDesign.
  ///
  /// In ar, this message translates to:
  /// **'إضافة تصميم'**
  String get customizerAddDesign;

  /// No description provided for @customizerAddToCart.
  ///
  /// In ar, this message translates to:
  /// **'أضف إلى السلة'**
  String get customizerAddToCart;

  /// No description provided for @customizerProductColor.
  ///
  /// In ar, this message translates to:
  /// **'لون المنتج'**
  String get customizerProductColor;

  /// No description provided for @customizerProductSize.
  ///
  /// In ar, this message translates to:
  /// **'المقاس'**
  String get customizerProductSize;

  /// No description provided for @customizerFrontView.
  ///
  /// In ar, this message translates to:
  /// **'العرض الأمامي'**
  String get customizerFrontView;

  /// No description provided for @customizerBackView.
  ///
  /// In ar, this message translates to:
  /// **'العرض الخلفي'**
  String get customizerBackView;

  /// No description provided for @customizerImmersiveView.
  ///
  /// In ar, this message translates to:
  /// **'عرض غامر'**
  String get customizerImmersiveView;

  /// No description provided for @customizerDesignLibrary.
  ///
  /// In ar, this message translates to:
  /// **'مكتبة التصاميم'**
  String get customizerDesignLibrary;

  /// No description provided for @customizerSearchDesigns.
  ///
  /// In ar, this message translates to:
  /// **'بحث عن تصميمات...'**
  String get customizerSearchDesigns;

  /// No description provided for @customizerPureWhite.
  ///
  /// In ar, this message translates to:
  /// **'أبيض ناصع'**
  String get customizerPureWhite;

  /// No description provided for @customizerDeepBlack.
  ///
  /// In ar, this message translates to:
  /// **'أسود داكن'**
  String get customizerDeepBlack;

  /// No description provided for @customizerHeatherGrey.
  ///
  /// In ar, this message translates to:
  /// **'رمادي فاتح'**
  String get customizerHeatherGrey;

  /// No description provided for @customizerMidnightNavy.
  ///
  /// In ar, this message translates to:
  /// **'كحلي ليلي'**
  String get customizerMidnightNavy;

  /// No description provided for @customizerProductTitle.
  ///
  /// In ar, this message translates to:
  /// **'هودي بريميوم أوفرسايز'**
  String get customizerProductTitle;

  /// No description provided for @customizerProductDescription.
  ///
  /// In ar, this message translates to:
  /// **'100% قطن • 320 جرام'**
  String get customizerProductDescription;

  /// No description provided for @customizerPrice.
  ///
  /// In ar, this message translates to:
  /// **'{price} ج.م'**
  String customizerPrice(Object price);

  /// No description provided for @cartTitle.
  ///
  /// In ar, this message translates to:
  /// **'سلة المشتريات'**
  String get cartTitle;

  /// No description provided for @cartEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'سلتك فارغة'**
  String get cartEmptyTitle;

  /// No description provided for @cartEmptySub.
  ///
  /// In ar, this message translates to:
  /// **'يبدو أنك لم تضف\nأي شيء إلى سلتك بعد'**
  String get cartEmptySub;

  /// No description provided for @cartItemSize.
  ///
  /// In ar, this message translates to:
  /// **'المقاس: {size}'**
  String cartItemSize(Object size);

  /// No description provided for @cartItemColor.
  ///
  /// In ar, this message translates to:
  /// **'اللون: {color}'**
  String cartItemColor(Object color);

  /// No description provided for @cartItemCustomDesign.
  ///
  /// In ar, this message translates to:
  /// **'تصميم مخصص'**
  String get cartItemCustomDesign;

  /// No description provided for @cartPrice.
  ///
  /// In ar, this message translates to:
  /// **'{price} ج.م'**
  String cartPrice(Object price);

  /// No description provided for @cartPromoHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل كود الخصم'**
  String get cartPromoHint;

  /// No description provided for @cartPromoApply.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق'**
  String get cartPromoApply;

  /// No description provided for @cartPromoRemove.
  ///
  /// In ar, this message translates to:
  /// **'إزالة'**
  String get cartPromoRemove;

  /// No description provided for @cartSubtotal.
  ///
  /// In ar, this message translates to:
  /// **'المجموع الفرعي'**
  String get cartSubtotal;

  /// No description provided for @cartDiscount.
  ///
  /// In ar, this message translates to:
  /// **'الخصم'**
  String get cartDiscount;

  /// No description provided for @cartShipping.
  ///
  /// In ar, this message translates to:
  /// **'الشحن'**
  String get cartShipping;

  /// No description provided for @cartTotal.
  ///
  /// In ar, this message translates to:
  /// **'الإجمالي'**
  String get cartTotal;

  /// No description provided for @cartProceedCheckout.
  ///
  /// In ar, this message translates to:
  /// **'متابعة الدفع'**
  String get cartProceedCheckout;

  /// No description provided for @designAbout.
  ///
  /// In ar, this message translates to:
  /// **'عن هذا التصميم'**
  String get designAbout;

  /// No description provided for @designTags.
  ///
  /// In ar, this message translates to:
  /// **'الوسوم'**
  String get designTags;

  /// No description provided for @designApply.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق التصميم على منتج'**
  String get designApply;

  /// No description provided for @designsLibrary.
  ///
  /// In ar, this message translates to:
  /// **'مكتبة التصاميم'**
  String get designsLibrary;

  /// No description provided for @profileEditAccount.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الحساب'**
  String get profileEditAccount;

  /// No description provided for @profileMyOrders.
  ///
  /// In ar, this message translates to:
  /// **'طلباتي'**
  String get profileMyOrders;

  /// No description provided for @profileMyDesigns.
  ///
  /// In ar, this message translates to:
  /// **'تصميماتي'**
  String get profileMyDesigns;

  /// No description provided for @profileChangeLanguage.
  ///
  /// In ar, this message translates to:
  /// **'تغيير اللغة'**
  String get profileChangeLanguage;

  /// No description provided for @profileLogout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get profileLogout;

  /// No description provided for @profileErrorLoading.
  ///
  /// In ar, this message translates to:
  /// **'خطأ في تحميل الملف الشخصي'**
  String get profileErrorLoading;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
