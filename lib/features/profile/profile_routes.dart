import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/features/profile/presentation/pages/change_password_page.dart';
import 'package:bank_provita/features/profile/presentation/pages/change_phone_page.dart';
import 'package:bank_provita/features/profile/presentation/pages/delete_account_page.dart';
import 'package:bank_provita/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:bank_provita/features/profile/presentation/pages/login_history_page.dart';
import 'package:bank_provita/features/profile/presentation/pages/profile_page.dart';
import 'package:go_router/go_router.dart';

/// Tab Profil di bottom nav.
final profileTabRoutes = <RouteBase>[
  GoRoute(path: AppRoutes.profile, builder: (context, state) => const ProfilePage()),
];

/// Layar penuh di atas tab.
final profileRoutes = <RouteBase>[
  GoRoute(path: AppRoutes.editProfile, builder: (context, state) => const EditProfilePage()),
  GoRoute(path: AppRoutes.changePhone, builder: (context, state) => const ChangePhonePage()),
  GoRoute(path: AppRoutes.changePassword, builder: (context, state) => const ChangePasswordPage()),
  GoRoute(path: AppRoutes.loginHistory, builder: (context, state) => const LoginHistoryPage()),
  GoRoute(path: AppRoutes.deleteAccount, builder: (context, state) => const DeleteAccountPage()),
];
