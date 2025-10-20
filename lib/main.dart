import 'package:flutter/material.dart';
import 'package:homestep/categories.dart';
import 'package:homestep/home/home_page.dart';
import 'package:homestep/my_orderpage.dart';
import 'package:homestep/product_details.dart';
import 'package:homestep/splash/splash_screen.dart';
import 'package:homestep/user_profilepage.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ToHomeStep',
      theme: ThemeData(
        primaryColor: const Color(0xFF2D5F5D),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2D5F5D),
          primary: const Color(0xFF2D5F5D),
          secondary: const Color(0xFFD97136),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2D5F5D),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFFD97136),
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Color(0xFF1E4D4A),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Color(0xFF1E4D4A)),
        ),
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const ToHomeStepSplash(),
        '/home': (context) => const HomeScreen(),
        '/categories': (context) => const CategoriesPage(),
        '/profile': (context) => const ProfilePage(),
        '/orders': (context) => const OrdersPage(),
        '/product': (context) => ProductDetailPage(
              product: ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>,
            ),
      },
    );
  }
}