import 'package:flutter/material.dart';

class AppThemes {
  /// Base light theme
  static ThemeData get lightTheme => ThemeData(
        useMaterial3: false,
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xFFF5F3E8),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.black,
        ),
      );

  // 🎵 Naat (greens)
  static ThemeData get naatTheme => ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xFFEFEAC8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E6D48),
          primary: const Color(0xFF0A4E2E),
          secondary: const Color(0xFF1E6D48),
          surface: const Color(0xFFF5F3E8),
          background: const Color(0xFFEFEAC8),
          onPrimary: const Color(0xFFF5F3E8),
          onBackground: Colors.black,
          brightness: Brightness.light,
          tertiary: const Color(0xFF0A4E2E),
        ),

        
      );

  // 🙏 Hamd (gold)
  static ThemeData get hamdTheme => ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xFFF5E4B7),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFBB862B),
          primary: const Color(0xFFBB862B),
          secondary: const Color(0xFFA6791F),
          surface: const Color(0xFFF4E0A4),
          background: const Color(0xFFF5E4B7),
          onPrimary: const Color(0xFFF5F3E8),
          onBackground: Colors.black,
          brightness: Brightness.light,
          tertiary: const Color(0xFFF5E4B6),
        ),
      );

  // ❤️ Nohay (red/black)
  static ThemeData get nohayTheme => ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xFF000000),
        colorScheme: const ColorScheme(
          brightness: Brightness.dark,
          primary: Color(0xFFB70E0E),
          onPrimary: Color(0xFFFFFFFF),
          secondary: Color(0xFFE62929),
          onSecondary: Colors.white,
          surface: Color(0xFF121212),
          onSurface: Color(0xFFF5F3E8),
          error: Colors.red,
          onError: Colors.white,
          tertiary: Color(0xFF3A0A0A),
        ),
      );

  // 💙 Qawwali (navy/blue)
  static ThemeData get qawwaliTheme => ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xFF002635),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3A88B7),
          primary: const Color(0xFF1C4D68),
          secondary: const Color(0xFF3A88B7),
          surface: const Color(0xFF002635),
          background: const Color(0xFF002635),
          onPrimary: const Color(0xFFFFFFFF),
          onBackground: Colors.white,
          brightness: Brightness.dark,
          tertiary: const Color(0xFF00121C),
        ),
      );

  // 🔹 Gradients for PlayerScreen
  static List<Color> getNaatGradient() => const [Color(0xFF0A4E2E), Color(0xFF1E6D48)];
  static List<Color> getHamdGradient() => const [Color(0xFFBB862B), Color(0xFFA6791F)];
  static List<Color> getNohayGradient() => const [Color(0xFFB70E0E), Color(0xFFE62929)];
  static List<Color> getQawwaliGradient() => const [Color(0xFF00121C), Color(0xFF3A88B7)];

  /// ✅ Get gradient based on current theme
  static LinearGradient getGradient(BuildContext context) {
    final theme = Theme.of(context);

    if (theme.scaffoldBackgroundColor == naatTheme.scaffoldBackgroundColor) {
      return LinearGradient(colors: getNaatGradient(), begin: Alignment.topLeft, end: Alignment.bottomRight);
    } else if (theme.scaffoldBackgroundColor == hamdTheme.scaffoldBackgroundColor) {
      return LinearGradient(colors: getHamdGradient(), begin: Alignment.topLeft, end: Alignment.bottomRight);
    } else if (theme.scaffoldBackgroundColor == nohayTheme.scaffoldBackgroundColor) {
      return LinearGradient(colors: getNohayGradient(), begin: Alignment.topLeft, end: Alignment.bottomRight);
    } else if (theme.scaffoldBackgroundColor == qawwaliTheme.scaffoldBackgroundColor) {
      return LinearGradient(colors: getQawwaliGradient(), begin: Alignment.topLeft, end: Alignment.bottomRight);
    }

    // fallback
    return const LinearGradient(
      colors: [Color(0xFF141E30), Color(0xFF243B55), Color(0xFF3A6073)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }
}
