import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'core/auth_service.dart';
import 'core/app_theme.dart';
import 'firebase_options.dart';
import 'screens/splash_screen.dart';
import 'screens/auth_gate.dart';
import 'screens/login_screen.dart';
import 'screens/sign_up_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/order_confirmed_screen.dart';
import 'screens/search_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/orders_screen.dart';
import 'screens/notifications_screen.dart';
import 'widgets/main_navigation.dart';
import 'models/product.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LEEZZA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(builder: (_) => const SplashScreen());
          case '/auth':
            return MaterialPageRoute(builder: (_) => const AuthGate());
          case '/login':
            return MaterialPageRoute(builder: (_) => const LoginScreen());
          case '/signup':
            return MaterialPageRoute(builder: (_) => const SignUpScreen());
          case '/home':
            final initialIndex = settings.arguments as int?;
            return _protectedRoute(
              MainNavigation(initialIndex: initialIndex ?? 0),
            );
          case '/product-detail':
            final product = settings.arguments;
            if (product is! Product) {
              return _protectedRoute(const MainNavigation(initialIndex: 1));
            }
            return _protectedRoute(ProductDetailScreen(product: product));
          case '/checkout':
            final total = settings.arguments;
            return _protectedRoute(
              CheckoutScreen(total: total is num ? total.toDouble() : 234.00),
            );
          case '/order-confirmed':
            return _protectedRoute(const OrderConfirmedScreen());
          case '/search':
            return _protectedRoute(const SearchScreen());
          case '/profile':
            return _protectedRoute(const ProfileScreen());
          case '/favorites':
            return _protectedRoute(const FavoritesScreen());
          case '/payment':
            return _protectedRoute(const PaymentScreen());
          case '/orders':
            return _protectedRoute(const OrdersScreen());
          case '/notifications':
            return _protectedRoute(const NotificationsScreen());
          default:
            return MaterialPageRoute(builder: (_) => const SplashScreen());
        }
      },
    );
  }

  MaterialPageRoute<dynamic> _protectedRoute(Widget page) {
    return MaterialPageRoute(
      builder: (_) {
        if (AuthService.instance.currentUser == null) {
          return const AuthGate();
        }
        return page;
      },
    );
  }
}
