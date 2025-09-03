import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../core/app_routes.dart';
import '../../services/firebase_auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authService = FirebaseAuthService();

  final bool _loading = false;
  bool _obscurePassword = true;

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  Future<void> _handleLogin() async {
  try {
    User? user = await _authService.login(
      _emailController.text.trim(),
      _passwordController.text.trim(),
    );

    if (user != null) {
      _showMessage("Login successful ✅");
      Navigator.pushReplacementNamed(context, '/home');
    }
  } catch (error) {
    String message;
    switch (error) {
      case "user-not-found":
        message = "No account found with this email.";
        break;
      case "wrong-password":
        message = "Incorrect password. Please try again.";
        break;
      case "invalid-email":
        message = "Invalid email format.";
        break;
      case "invalid-credential":
        message = "Invalid or expired login credentials. Try again.";
        break;
      default:
        message = "Login failed with error: $error";  // 👈 show exact code
    }
    _showMessage(message);
  }
}


  Future<void> _handleGoogleLogin() async {
    try {
      User? user = await _authService.signInWithGoogle();
      if (user != null) {
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      }
    } catch (e) {
      _showMessage(e.toString());
    }
  }

  Future<void> _handleGuestLogin() async {
    try {
      User? user = await _authService.signInAnonymously();
      if (user != null) {
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      }
    } catch (e) {
      _showMessage(e.toString());
    }
  }

  Future<void> _handleResetPassword() async {
    if (_emailController.text.isEmpty) {
      _showMessage("Please enter your email to reset password");
      return;
    }
    try {
      await _authService.resetPassword(_emailController.text.trim());
      _showMessage("Password reset email sent");
    } catch (e) {
      _showMessage(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      resizeToAvoidBottomInset: false, // handle scroll manually
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1E6D48), Color(0xFF0A4E2E)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                     /// Logo on top (animated shrinking)
Positioned(
  top: 0,
  left: 0,
  right: 0,
  child: AnimatedContainer(
    duration: const Duration(milliseconds: 200),
    height: MediaQuery.of(context).viewInsets.bottom == 0
        ? size.height * 0.3  // normal height
        : size.height * 0.15, // shrink when keyboard appears
    child: Image.asset(
      'assets/images/IslamifyLogo.png',
      fit: BoxFit.contain,
    ),
  ),
),


                      /// Scrollable Form
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          24,
                          0,
                          24,
                          MediaQuery.of(context).viewInsets.bottom + 24,
                        ),
                        child: Column(
                          children: [
                            SizedBox(height: size.height * 0.09),

                            /// App Name
                            const Text(
                              "ISLAMIFY",
                              style: TextStyle(
                                fontFamily: 'ElMessiri',
                                fontSize: 50,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                                letterSpacing: 1.5,
                              ),
                            ),

                            const SizedBox(height: 2),

                            /// Subtitle
                            const Text(
                              "Continue listening",
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 16,
                                color: Colors.white70,
                                fontWeight: FontWeight.w400,
                              ),
                            ),

                            const SizedBox(height: 25),

                            /// Email Field
                            TextField(
                              controller: _emailController,
                              style: const TextStyle(color: Colors.white, fontSize: 16),
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.email_outlined, color: Colors.white70),
                                hintText: "Enter your email",
                                hintStyle: const TextStyle(color: Colors.white54, fontSize: 14),
                                filled: true,
                                fillColor: Colors.white.withOpacity(0.1),
                                contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(color: Colors.white.withOpacity(0.3), width: 1.2),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: const BorderSide(color: Colors.white, width: 1.5),
                                ),
                              ),
                            ),

                            const SizedBox(height: 22),

                            /// Password Field
                            TextField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              style: const TextStyle(color: Colors.white, fontSize: 16),
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.lock_outline, color: Colors.white70),
                                hintText: "Enter your password",
                                hintStyle: const TextStyle(color: Colors.white54, fontSize: 14),
                                filled: true,
                                fillColor: Colors.white.withOpacity(0.1),
                                contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(color: Colors.white.withOpacity(0.3), width: 1.2),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: const BorderSide(color: Colors.white, width: 1.5),
                                ),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                    color: Colors.white70,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                ),
                              ),
                            ),

                            const SizedBox(height: 30),

                            /// Login Button
                            Center(
                              child: ElevatedButton(
                                onPressed: _loading ? null : _handleLogin,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.green.shade800,
                                  minimumSize: const Size(180, 50),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 4,
                                ),
                                child: _loading
                                    ? const CircularProgressIndicator(color: Colors.green)
                                    : const Text(
                                        "Login",
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontWeight: FontWeight.w600,
                                          fontSize: 20,
                                        ),
                                      ),
                              ),
                            ),

                            const SizedBox(height: 28),

                            /// Divider with OR
                            Row(
                              children: const [
                                Expanded(
                                  child: Divider(
                                    color: Colors.white54,
                                    thickness: 1,
                                    endIndent: 12,
                                  ),
                                ),
                                Text(
                                  "OR",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                                Expanded(
                                  child: Divider(
                                    color: Colors.white54,
                                    thickness: 1,
                                    indent: 12,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 28),

                            /// Continue with Google
                            OutlinedButton.icon(
                              onPressed: _handleGoogleLogin,
                              icon: Image.asset(
                                "assets/images/Google.png",
                                height: 20,
                                width: 20,
                              ),
                              label: const Text(
                                "Continue with Google",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Colors.white, width: 1),
                                minimumSize: const Size(double.infinity, 44),
                                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25),
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),

                            /// Continue as Guest
                            OutlinedButton(
                              onPressed: _handleGuestLogin,
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Colors.white, width: 1),
                                minimumSize: const Size(double.infinity, 44),
                                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25),
                                ),
                              ),
                              child: const Text(
                                "Continue as Guest",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      /// Bottom Links
                      Positioned(
                        bottom: 30,
                        left: 0,
                        right: 0,
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: _handleResetPassword,
                              child: const Text(
                                "Forgot your password?",
                                style: TextStyle(
                                  color: Colors.white,
                                  decoration: TextDecoration.underline,
                                  decorationColor: Colors.white,
                                  decorationThickness: 1.2,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "Create a new account? ",
                                  style: TextStyle(color: Colors.white70, fontSize: 14),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pushReplacementNamed(context, AppRoutes.signup);
                                  },
                                  child: const Text(
                                    "Sign Up",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      decoration: TextDecoration.underline,
                                      decorationColor: Colors.white,
                                      decorationThickness: 1.5,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
