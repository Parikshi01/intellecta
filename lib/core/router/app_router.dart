import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/splash/presentation/splash_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/signup_screen.dart';
import '../../features/interests/presentation/interests_screen.dart';
import '../../features/shell/presentation/main_shell.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/explore/presentation/explore_screen.dart';
import '../../features/ai_assistant/presentation/ai_assistant_screen.dart';
import '../../features/notifications/presentation/notifications_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/profile/presentation/edit_profile_screen.dart';
import '../../features/search/presentation/search_screen.dart';
import '../../features/communities/presentation/communities_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/messaging/presentation/messaging_list_screen.dart';
import '../../features/messaging/presentation/chat_screen.dart';
import '../../features/paper_reader/presentation/paper_reader_screen.dart';
import '../../features/create_post/presentation/create_post_screen.dart';

/// Central route table. Screen-level widgets stay unaware of navigation
/// mechanics — they just call context.push/go with named routes.
class AppRouter {
  AppRouter._();

  static final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();
  static final GlobalKey<NavigatorState> shellNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        pageBuilder: (context, state) => _fade(const SplashScreen()),
      ),
      GoRoute(
        path: '/login',
        pageBuilder: (context, state) => _fade(const LoginScreen()),
      ),
      GoRoute(
        path: '/signup',
        pageBuilder: (context, state) => _slideUp(const SignupScreen()),
      ),
      GoRoute(
        path: '/interests',
        pageBuilder: (context, state) => _slideUp(const InterestsScreen()),
      ),

      // Shell with bottom navigation
      ShellRoute(
        navigatorKey: shellNavigatorKey,
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(path: '/home', pageBuilder: (c, s) => _fade(const HomeScreen())),
          GoRoute(path: '/explore', pageBuilder: (c, s) => _fade(const ExploreScreen())),
          GoRoute(path: '/ai', pageBuilder: (c, s) => _fade(const AiAssistantScreen())),
          GoRoute(path: '/notifications', pageBuilder: (c, s) => _fade(const NotificationsScreen())),
          GoRoute(path: '/profile', pageBuilder: (c, s) => _fade(const ProfileScreen())),
        ],
      ),

      GoRoute(
        path: '/edit-profile',
        pageBuilder: (context, state) => _slideUp(const EditProfileScreen()),
      ),
      GoRoute(
        path: '/search',
        pageBuilder: (context, state) => _fade(const SearchScreen()),
      ),
      GoRoute(
        path: '/communities',
        pageBuilder: (context, state) => _slideUp(const CommunitiesScreen()),
      ),
      GoRoute(
        path: '/settings',
        pageBuilder: (context, state) => _slideUp(const SettingsScreen()),
      ),
      GoRoute(
        path: '/messages',
        pageBuilder: (context, state) => _slideUp(const MessagingListScreen()),
      ),
      GoRoute(
        path: '/chat/:id',
        pageBuilder: (context, state) {
          final id = state.pathParameters['id']!;
          return _slideRight(ChatScreen(conversationId: id));
        },
      ),
      GoRoute(
        path: '/paper/:id',
        pageBuilder: (context, state) => _slideRight(const PaperReaderScreen()),
      ),
      GoRoute(
        path: '/create-post',
        pageBuilder: (context, state) => _slideUp(const CreatePostScreen()),
      ),
    ],
  );

  static Page _fade(Widget child) {
    return CustomTransitionPage(
      child: child,
      transitionsBuilder: (context, animation, secondary, child) =>
          FadeTransition(opacity: animation, child: child),
      transitionDuration: const Duration(milliseconds: 260),
    );
  }

  static Page _slideUp(Widget child) {
    return CustomTransitionPage(
      child: child,
      transitionsBuilder: (context, animation, secondary, child) => SlideTransition(
        position: Tween(begin: const Offset(0, 0.08), end: Offset.zero)
            .chain(CurveTween(curve: Curves.easeOutCubic))
            .animate(animation),
        child: FadeTransition(opacity: animation, child: child),
      ),
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  static Page _slideRight(Widget child) {
    return CustomTransitionPage(
      child: child,
      transitionsBuilder: (context, animation, secondary, child) => SlideTransition(
        position: Tween(begin: const Offset(1, 0), end: Offset.zero)
            .chain(CurveTween(curve: Curves.easeOutCubic))
            .animate(animation),
        child: child,
      ),
      transitionDuration: const Duration(milliseconds: 280),
    );
  }
}

