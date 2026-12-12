import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'models/cart_item.dart';
import 'models/product.dart';
import 'view_models/cart_view_model.dart';
import 'views/cart_view.dart';
import 'views/register_view.dart';
import 'views/splash_view.dart';

class AppPalette {
  const AppPalette._();

  static const Color mint = Color(0xFFA9FFF7);
  static const Color canvas = Color(0xFFF3F7F0);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF0E2F33);
  static const Color inkMuted = Color(0xFF4D6B68);
  static const Color border = Color(0xFFD5E3DA);
  static const Color errorBg = Color(0xFFFEE2E2);
  static const Color errorInk = Color(0xFFDC2626);
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const UtsMolaApp());
}

class UtsMolaApp extends StatelessWidget {
  const UtsMolaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final fontFamily = GoogleFonts.outfit().fontFamily;
    final textTheme = ThemeData.light().textTheme.apply(
          fontFamily: fontFamily,
          bodyColor: AppPalette.ink,
          displayColor: AppPalette.ink,
        );

    return ChangeNotifierProvider<CartViewModel>(
      create: (_) => CartViewModel(
        initialItems: const [
          CartItem(
            product: Product(
              id: 1,
              name: 'Produk Contoh 1',
              slug: 'produk-contoh-1',
              price: 125000,
              stock: 10,
              weight: 500,
              isActive: true,
            ),
            quantity: 1,
          ),
          CartItem(
            product: Product(
              id: 2,
              name: 'Produk Contoh 2',
              slug: 'produk-contoh-2',
              price: 75000,
              stock: 5,
              weight: 250,
              isActive: true,
            ),
            quantity: 2,
          ),
        ],
      ),
      child: MaterialApp(
        title: 'UTS Mola',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: AppPalette.canvas,
          fontFamily: fontFamily,
          textTheme: textTheme,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppPalette.mint,
            primary: AppPalette.ink,
            onPrimary: AppPalette.mint,
            surface: AppPalette.surface,
            onSurface: AppPalette.ink,
          ),
          cardTheme: CardThemeData(
            color: AppPalette.surface,
            elevation: 0,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(color: AppPalette.border),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: AppPalette.surface,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppPalette.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppPalette.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppPalette.ink, width: 1.5),
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppPalette.ink,
              foregroundColor: AppPalette.mint,
              elevation: 0,
              minimumSize: const Size.fromHeight(50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: GoogleFonts.outfit(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          outlinedButtonTheme: OutlinedButtonThemeData(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppPalette.ink,
              side: const BorderSide(color: AppPalette.ink),
              minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: GoogleFonts.outfit(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          snackBarTheme: SnackBarThemeData(
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppPalette.ink,
            contentTextStyle: GoogleFonts.outfit(
              color: AppPalette.mint,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        initialRoute: '/splash',
        routes: {
          '/splash': (context) => SplashView(
                onCompleted: () {
                  Navigator.of(context).pushReplacementNamed('/register');
                },
              ),
          '/register': (context) => RegisterView(
                onRegisterSuccess: () {
                  Navigator.of(context).pushReplacementNamed('/cart');
                },
                onLoginTap: () {
                  Navigator.of(context).pushNamed('/cart');
                },
              ),
          '/cart': (context) => CartView(
                onShopTap: () {
                  Navigator.of(context).pushReplacementNamed('/register');
                },
              ),
        },
      ),
    );
  }
}
