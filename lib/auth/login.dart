import 'dart:convert';

import 'package:delivery_app_frontend/pages/RiderDashboard.dart';
import 'package:delivery_app_frontend/pages/AdminDashboard.dart';
import 'package:delivery_app_frontend/pages/BusinessOwnerDashboard.dart';
import 'package:delivery_app_frontend/pages/fleetManagerDashboard.dart';
import 'package:delivery_app_frontend/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  bool obscurePassword = true;
  bool isLoading = false;

  String? errorMessage;

  // ------------------------------------------------------------
  // CHANGE THIS TO YOUR LARAVEL SERVER
  // ------------------------------------------------------------

  // Android emulator:
  // http://10.0.2.2:8000/api/login

  // Physical phone:
  // http://YOUR_COMPUTER_IP:8000/api/login

  // Example:
  // http://192.168.1.10:8000/api/login

  // ------------------------------------------------------------
  // LOGIN
  // ------------------------------------------------------------
  final storage = const FlutterSecureStorage();
  Future<void> login() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await http.post(
        Uri.parse("$baseUrl/login"),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': emailController.text.trim(),
          'password': passwordController.text,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == true) {
        final String token = data['token'];

        final String role = data['user']['role'];

        await storage.write(key: 'token', value: token);
        await storage.write(key: 'role', value: role);

        print('LOGIN TOKEN: $token');
        print('USER ROLE: $role');

        if (!mounted) return;

        routeUserByRole(role, token, data['user']);
      } else {
        setState(() {
          errorMessage = data['message'] ?? 'Login failed.';
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Unable to connect to the server.';
      });

      print('LOGIN ERROR: $e');
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  // ------------------------------------------------------------
  // ROUTE USER BASED ON ROLE
  // ------------------------------------------------------------

  void routeUserByRole(String role, String token, dynamic user) {
    switch (role) {
      case 'business_owner':
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => BusinessOwnerDashboard(
              token: token,
                user: user,
            ),
          ),
          (route) => false,
        );
        break;

      case 'fleet_manager':
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => FleetManagerDashboard(
               token: token,
                user: user,
            ),
          ),
          (route) => false,
        );
        break;

      case 'rider':
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => RiderDashboard(
              token: token,
              user: user,
            ),
          ),
          (route) => false,
        );
        break;

      case 'admin':
        // For now send admins to the fleet dashboard.
        // Later we can create a proper admin dashboard.
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => AdminDashboard(
              token: token,
              user: user,
            ),
          ),
          (route) => false,
        );
        break;

      default:
        setState(() {
          errorMessage = 'Unknown user role: $role';
        });
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // ------------------------------------------------------------
  // UI
  // ------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071017),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF070D18), Color(0xFF09131A), Color(0xFF0A1D16)],
            ),
          ),
          child: Stack(
            children: [
              // Decorative glow
              Positioned(
                top: 35,
                right: 40,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFB8FF00),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFB8FF00).withOpacity(0.6),
                        blurRadius: 15,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                ),
              ),

              SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 28,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Back button
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: const Color(0xFF111B19),
                            borderRadius: BorderRadius.circular(13),
                            border: Border.all(color: const Color(0xFF26352F)),
                          ),
                          child: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),

                      const SizedBox(height: 35),

                      // Logo
                      const SwiftDropLogo(),

                      const SizedBox(height: 45),

                      const Text(
                        'Welcome\nback.',
                        style: TextStyle(
                          color: Color(0xFFF4F7FA),
                          fontSize: 40,
                          height: 1.02,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -1.5,
                        ),
                      ),

                      const SizedBox(height: 13),

                      const Text(
                        'Log in to manage your deliveries '
                        'and keep everything moving.',
                        style: TextStyle(
                          color: Color(0xFF738292),
                          fontSize: 14,
                          height: 1.55,
                        ),
                      ),

                      const SizedBox(height: 35),

                      // Error message
                      if (errorMessage != null)
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 18),
                          padding: const EdgeInsets.all(13),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF4C25).withOpacity(0.08),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFFFF4C25).withOpacity(0.35),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.error_outline,
                                color: Color(0xFFFF4C25),
                                size: 19,
                              ),
                              const SizedBox(width: 9),
                              Expanded(
                                child: Text(
                                  errorMessage!,
                                  style: const TextStyle(
                                    color: Color(0xFFFF8064),
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                      // Email
                      const FieldLabel(label: 'Email address'),

                      const SizedBox(height: 8),

                      LoginInputField(
                        controller: emailController,
                        hint: 'you@example.com',
                        icon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your email';
                          }

                          if (!value.contains('@')) {
                            return 'Enter a valid email';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      // Password
                      const FieldLabel(label: 'Password'),

                      const SizedBox(height: 8),

                      LoginInputField(
                        controller: passwordController,
                        hint: 'Enter your password',
                        icon: Icons.lock_outline,
                        obscureText: obscurePassword,
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              obscurePassword = !obscurePassword;
                            });
                          },
                          icon: Icon(
                            obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: const Color(0xFF65736F),
                            size: 20,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 12),

                      // Forgot password
                      Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: () {
                            // TODO:
                            // Forgot password
                          },
                          child: const Text(
                            'Forgot password?',
                            style: TextStyle(
                              color: Color(0xFFB8FF00),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Login button
                      SizedBox(
                        width: double.infinity,
                        height: 57,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : login,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFB8FF00),
                            disabledBackgroundColor: const Color(0xFF647D00),
                            foregroundColor: Colors.black,
                            elevation: 10,
                            shadowColor: const Color(0xFFB8FF00),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(17),
                            ),
                          ),
                          child: isLoading
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    color: Colors.black,
                                  ),
                                )
                              : const Text(
                                  'Log In',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      // Register
                      Center(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/register');
                          },
                          child: RichText(
                            text: const TextSpan(
                              style: TextStyle(fontSize: 13),
                              children: [
                                TextSpan(
                                  text: "Don't have an account? ",
                                  style: TextStyle(color: Color(0xFF738292)),
                                ),
                                TextSpan(
                                  text: 'Create one',
                                  style: TextStyle(
                                    color: Color(0xFFB8FF00),
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      Center(
                        child: Text(
                          'SwiftDrop • Fast. Local. Delivered.',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.20),
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// LOGO
// ============================================================================

class SwiftDropLogo extends StatelessWidget {
  const SwiftDropLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 37,
          height: 37,
          decoration: BoxDecoration(
            color: const Color(0xFFB8FF00),
            borderRadius: BorderRadius.circular(11),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFB8FF00).withOpacity(0.3),
                blurRadius: 18,
              ),
            ],
          ),
          child: const Icon(Icons.near_me, color: Color(0xFF071017), size: 22),
        ),

        const SizedBox(width: 10),

        RichText(
          text: const TextSpan(
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.8,
            ),
            children: [
              TextSpan(
                text: 'swift',
                style: TextStyle(color: Color(0xFFEAF0F4)),
              ),
              TextSpan(
                text: 'drop',
                style: TextStyle(color: Color(0xFFB8FF00)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// FIELD LABEL
// ============================================================================

class FieldLabel extends StatelessWidget {
  final String label;

  const FieldLabel({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: Color(0xFFDCE3E7),
        fontSize: 13,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

// ============================================================================
// INPUT FIELD
// ============================================================================

class LoginInputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const LoginInputField({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      style: const TextStyle(color: Colors.white, fontSize: 14),
      cursorColor: const Color(0xFFB8FF00),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF52616B), fontSize: 13),
        prefixIcon: Icon(icon, color: const Color(0xFF65736F), size: 20),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: const Color(0xFF101B19),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 17,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFF26352F)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFF26352F)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFB8FF00), width: 1.2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFFF4C25)),
        ),
      ),
    );
  }
}
