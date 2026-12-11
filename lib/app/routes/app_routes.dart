part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const navigation = _Paths.navigation;
  static const home = _Paths.home;
}

abstract class _Paths {
  _Paths._();
  static const navigation = '/';
  static const home = '/home';
}
