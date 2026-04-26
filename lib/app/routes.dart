import 'package:flutter/material.dart';
import '../features/home/screens/splash_screen.dart';
import '../features/home/screens/home_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/signup_screen.dart';
import '../features/auth/screens/forgot_password_screen.dart';
import '../features/product/screens/product_list_screen.dart';
import '../features/product/screens/product_detail_screen.dart';
import '../features/service/service_list_screen.dart';
import '../features/service/book_service_screen.dart';
import '../features/cart/cart_screen.dart';
import '../features/order/order_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/payment/screens/payment_screen.dart';
import '../features/payment/screens/payment_success_screen.dart';

class AppRouter {
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/home';
  static const String products = '/products';
  static const String productDetail = '/product-detail';
  static const String services = '/services';
  static const String bookService = '/book-service';
  static const String cart = '/cart';
  static const String orders = '/orders';
  static const String profile = '/profile';
  static const String payment = '/payment';
  static const String paymentSuccess = '/payment-success';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case signup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case products:
        return MaterialPageRoute(builder: (_) => const ProductListScreen());
      case productDetail:
        return MaterialPageRoute(builder: (_) => const ProductDetailScreen());
      case services:
        return MaterialPageRoute(builder: (_) => const ServiceListScreen());
      case bookService:
        return MaterialPageRoute(builder: (_) => const BookServiceScreen());
      case cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case orders:
        return MaterialPageRoute(builder: (_) => const OrderScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case payment:
        return MaterialPageRoute(builder: (_) => const PaymentScreen());
      case paymentSuccess:
        return MaterialPageRoute(builder: (_) => const PaymentSuccessScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for \${settings.name}')),
          ),
        );
    }
  }
}
