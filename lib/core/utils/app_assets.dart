import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// نظام الأصول المطور - Modern Assets Management
/// تنظيم هرمي وسهل للوصول لجميع موارد التطبيق
class AppAssets {
  AppAssets._();

  // ==================== IMAGE ASSETS ====================
  static const images = _Images();

  // ==================== ICON ASSETS ====================
  static const icons = _Icons();

  // ==================== HELPER METHODS ====================

  /// عرض صورة عادية
  static Widget image(
    String path, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    Color? color,
  }) => Image.asset(path, width: width, height: height, fit: fit, color: color);

  /// عرض أيقونة SVG
  static Widget svg(
    String path, {
    double? width,
    double? height,
    Color? color,
    BoxFit fit = BoxFit.contain,
  }) => SvgPicture.asset(
    path,
    width: width,
    height: height,
    fit: fit,
    colorFilter: color != null
        ? ColorFilter.mode(color, BlendMode.srcIn)
        : null,
  );
}

class _Images {
  const _Images();

  final String _base = 'assets/images';

  String get splash => '$_base/splash.png';
  String get splashWhite => '$_base/splash_white.png';
  String get logo => '$_base/logo.png';
  String get logoSvg => '$_base/logo.svg';
  String get logoWhite => '$_base/logoWhite.png';

  String get onboarding1 => '$_base/onboarding1.svg';
  String get onboarding2 => '$_base/onboarding2.svg';

  String get placeholder => '$_base/placeholder.png';
  String get error => '$_base/error.png';
  String get success => '$_base/success.png';
  String get loading => '$_base/loading.png';

  String get banner1 => '$_base/banner1.png';
  String get boat1 => '$_base/boat1.png';
  String get jeyBoat1 => '$_base/jet_boat1.png';
  String get yacht1 => '$_base/yacht1.png';

  String get loginVictor => '$_base/login_victor.svg';
}

class _Icons {
  const _Icons();

  final String _base = 'assets/icons';

  String get home => '$_base/home.svg';
  String get profile => '$_base/profile.svg';
  String get settings => '$_base/settings.svg';
  String get search => '$_base/search.svg';
  String get notification => '$_base/notification.svg';

  String get back => '$_base/back.svg';
  String get forward => '$_base/forward.svg';
  String get close => '$_base/close.svg';
  String get menu => '$_base/menu.svg';

  String get success => '$_base/success.svg';
  String get error => '$_base/error.svg';
  String get warning => '$_base/warning.svg';
  String get info => '$_base/info.svg';

  String get location => '$_base/location.svg';
  String get refresh => '$_base/refresh.svg';
  String get favorite => '$_base/favorite.svg';
  String get witherInfo => '$_base/wither_info.svg';
  String get addLocation => '$_base/add_location.svg';
  String get mapFullScreen => '$_base/map_full_screen.svg';

  String get diving => '$_base/diving.svg';
  String get fishing => '$_base/fishing.svg';
  String get safari => '$_base/safari.svg';
  String get seaTrips => '$_base/sea_trips.svg';

  String get filter => '$_base/filter.svg';
  String get marinaLogo => '$_base/marina_logo.svg';
  String get money => '$_base/money.svg';
  String get mail => '$_base/mail.svg';

  String get rateIcon => '$_base/rate_icon.svg';
  String get arrowLeft => '$_base/arrow_left.svg';
  String get arrowRight => '$_base/arrow_right.svg';
  String get breakfast => '$_base/breakfast.svg';
  String get calender => '$_base/calender.svg';
  String get clock => '$_base/clock.svg';
  String get juice => '$_base/juice.svg';
  String get routing => '$_base/routing.svg';
  String get waterGames => '$_base/water_games.svg';

  String get person => '$_base/person.svg';
  String get love => '$_base/love.svg';
  String get star => '$_base/star.svg';
  String get user => '$_base/user.svg';
}
