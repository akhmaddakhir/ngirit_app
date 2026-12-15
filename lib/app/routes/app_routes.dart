part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const navigation = _Paths.navigation;
  static const auth = _Paths.auth;
  static const permission = _Paths.permission;
  static const home = _Paths.home;
  static const quota = _Paths.quota;
  static const quotaDetail = _Paths.quotaDetail;
  static const quotaHistory = _Paths.quotaHistory;
  static const negotiate = _Paths.negotiate;
  static const negotiateDetail = _Paths.negotiateDetail;
  static const negotiateHistory = _Paths.negotiateHistory;
  static const profile = _Paths.profile;
  static const editProfile = _Paths.editProfile;
  static const settings = _Paths.settings;
  static const security = _Paths.security;
  static const help = _Paths.help;
  static const notifications = _Paths.notifications;
}

abstract class _Paths {
  _Paths._();
  static const navigation = '/';
  static const auth = '/auth';
  static const permission = '/permission';
  static const home = '/home';
  static const quota = '/quota';
  static const quotaDetail = '/quota/detail';
  static const quotaHistory = '/quota/history';
  static const negotiate = '/negotiate';
  static const negotiateDetail = '/negotiate/detail';
  static const negotiateHistory = '/negotiate/history';
  static const profile = '/profile';
  static const editProfile = '/profile/edit';
  static const settings = '/profile/settings';
  static const security = '/profile/security';
  static const help = '/profile/help';
  static const notifications = '/notifications';
}
