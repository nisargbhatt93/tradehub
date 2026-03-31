import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'presentation/screens/auth/splash_screen.dart';
import 'presentation/screens/auth/login_screen.dart';
import 'presentation/screens/auth/register_screen.dart';
import 'presentation/screens/home/navigation_shell.dart';

class TradeHubApp extends StatelessWidget {
  const TradeHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/register',
          builder: (context, state) => const RegisterScreen(),
        ),
        GoRoute(
          path: '/home',
          builder: (context, state) => const NavigationShell(),
        ),
        // Additional routes for listing detail, chat, checkout, etc. will be added later.
      ],
      redirect: (context, state) {
        final authProvider = context.read<AuthProvider>();
        final bool loggedIn = authProvider.isAuthenticated;
        final bool isLoggingIn = state.matchedLocation == '/login' || state.matchedLocation == '/register';

        if (!loggedIn && !isLoggingIn && state.matchedLocation != '/') {
          return '/login';
        }
        if (loggedIn && isLoggingIn) {
          return '/home';
        }
        return null;
      },
    );

    return MaterialApp.router(
      title: 'TradeHub',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: router,
    );
  }
}
