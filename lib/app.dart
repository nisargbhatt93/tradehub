import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'presentation/screens/auth/splash_screen.dart';
import 'presentation/screens/auth/login_screen.dart';
import 'presentation/screens/auth/register_screen.dart';
import 'presentation/screens/home/navigation_shell.dart';
import 'presentation/screens/home/create_listing_screen.dart';
import 'presentation/screens/home/product_detail_screen.dart';
import 'presentation/screens/search/search_screen.dart';
import 'presentation/screens/chat/chat_room_screen.dart';
import 'presentation/screens/payment/checkout_screen.dart';
import 'presentation/screens/payment/payment_success_screen.dart';
import 'presentation/screens/payment/order_tracking_screen.dart';
import 'presentation/screens/profile/write_review_screen.dart';
import 'presentation/screens/profile/my_listings_screen.dart';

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
        GoRoute(
          path: '/create-listing',
          builder: (context, state) => const CreateListingScreen(),
        ),
        GoRoute(
          path: '/product/:id',
          builder: (context, state) => ProductDetailScreen(
            productId: state.pathParameters['id']!,
          ),
        ),
        GoRoute(
          path: '/search',
          builder: (context, state) => const SearchScreen(),
        ),
        GoRoute(
          path: '/chat/:id',
          builder: (context, state) => ChatRoomScreen(
            roomId: state.pathParameters['id']!,
          ),
        ),
        GoRoute(
          path: '/checkout/:id',
          builder: (context, state) => CheckoutScreen(
            productId: state.pathParameters['id']!,
          ),
        ),
        GoRoute(
          path: '/payment-success/:id',
          builder: (context, state) => PaymentSuccessScreen(
            orderId: state.pathParameters['id']!,
          ),
        ),
        GoRoute(
          path: '/order-tracking/:id',
          builder: (context, state) => OrderTrackingScreen(
            orderId: state.pathParameters['id']!,
          ),
        ),
        GoRoute(
          path: '/write-review/:sellerId',
          builder: (context, state) => WriteReviewScreen(
            sellerId: state.pathParameters['sellerId']!,
            productId: state.uri.queryParameters['productId'],
            productTitle: state.uri.queryParameters['productTitle'],
          ),
        ),
        GoRoute(
          path: '/my-listings',
          builder: (context, state) => const MyListingsScreen(),
        ),
      ],
      redirect: (context, state) {
        final authProvider = context.read<AuthProvider>();
        final bool loggedIn = authProvider.isAuthenticated;
        final bool isLoggingIn =
            state.matchedLocation == '/login' || state.matchedLocation == '/register';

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
