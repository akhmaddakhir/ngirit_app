import 'package:get/get.dart';

import '../modules/auth/bindings/auth_binding.dart';
import '../modules/auth/views/auth_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/navigation/bindings/navigation_binding.dart';
import '../modules/navigation/views/navigation_view.dart';
import '../modules/negotiate/bindings/negotiate_binding.dart';
import '../modules/negotiate/views/negotiate_detail_view.dart';
import '../modules/negotiate/views/negotiate_history_view.dart';
import '../modules/negotiate/views/negotiate_view.dart';
import '../modules/notifications/bindings/notifications_binding.dart';
import '../modules/notifications/views/notifications_view.dart';
import '../modules/permission/bindings/permission_binding.dart';
import '../modules/permission/views/permission_view.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/edit_profile_view.dart';
import '../modules/profile/views/help_view.dart';
import '../modules/profile/views/profile_view.dart';
import '../modules/profile/views/security_view.dart';
import '../modules/profile/views/settings_view.dart';
import '../modules/quota/bindings/quota_binding.dart';
import '../modules/quota/views/quota_detail_view.dart';
import '../modules/quota/views/quota_history_view.dart';
import '../modules/quota/views/quota_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.navigation;

  static final routes = [
    GetPage(
      name: _Paths.navigation,
      page: () => const NavigationView(),
      binding: NavigationBinding(),
    ),
    GetPage(
      name: _Paths.auth,
      page: () => const AuthView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: _Paths.permission,
      page: () => const PermissionView(),
      binding: PermissionBinding(),
    ),
    GetPage(
      name: _Paths.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.quota,
      page: () => const QuotaView(),
      binding: QuotaBinding(),
    ),
    GetPage(
      name: _Paths.quotaDetail,
      page: () => const QuotaDetailView(),
    ),
    GetPage(
      name: _Paths.quotaHistory,
      page: () => const QuotaHistoryView(),
    ),
    GetPage(
      name: _Paths.negotiate,
      page: () => const NegotiateView(),
      binding: NegotiateBinding(),
    ),
    GetPage(
      name: _Paths.negotiateDetail,
      page: () => const NegotiateDetailView(),
    ),
    GetPage(
      name: _Paths.negotiateHistory,
      page: () => const NegotiateHistoryView(),
    ),
    GetPage(
      name: _Paths.profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.editProfile,
      page: () => const EditProfileView(),
    ),
    GetPage(
      name: _Paths.settings,
      page: () => const SettingsView(),
    ),
    GetPage(
      name: _Paths.security,
      page: () => const SecurityView(),
    ),
    GetPage(
      name: _Paths.help,
      page: () => const HelpView(),
    ),
    GetPage(
      name: _Paths.notifications,
      page: () => const NotificationsView(),
      binding: NotificationsBinding(),
    ),
  ];
}
