import 'dart:convert';

import 'package:delivery_app_frontend/constants.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController firstnameController = TextEditingController();
  final TextEditingController lastnameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool obscurePassword = true;

  bool isLoading = false;

  String? errorMessage;

  String selectedRole = 'business_owner';
  @override
  void dispose() {
    firstnameController.dispose();
    lastnameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> register() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/register'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'first_name': firstnameController.text.trim(),
          'last_name': lastnameController.text.trim(),
          'email': emailController.text.trim(),
          'password': passwordController.text,
          'phone': phoneController.text.trim(),
          'role': selectedRole,
        }),
      );

      final data = jsonDecode(response.body);

      debugPrint('STATUS CODE: ${response.statusCode}');
      debugPrint('RESPONSE: $data');

      if (response.statusCode == 201 && data['status'] == true) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Account created successfully!'),
            backgroundColor: Color(0xFFB8FF00),
          ),
        );

        // We will use this later to take the user
        // to their role-specific setup page.

        await Future.delayed(const Duration(milliseconds: 700));

        if (!mounted) return;

        Navigator.pop(context);
      } else {
        setState(() {
          errorMessage = data['message'] ?? 'Registration failed.';
        });
      }
    } catch (e) {
      debugPrint('REGISTRATION ERROR: $e');

      setState(() {
        errorMessage = 'Unable to connect to the server.';
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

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
                top: 40,
                right: 35,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: const Color(0xFFB8FF00),
                    shape: BoxShape.circle,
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

                      const SizedBox(height: 30),

                      // Logo
                      const _SwiftDropLogo(),

                      const SizedBox(height: 35),

                      const Text(
                        'Create your\naccount.',
                        style: TextStyle(
                          color: Color(0xFFF4F7FA),
                          fontSize: 36,
                          height: 1.05,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -1.2,
                        ),
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        'Join SwiftDrop and get deliveries moving faster.',
                        style: TextStyle(
                          color: Color(0xFF738292),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Name
                      const _FieldLabel(label: 'First Name'),

                      const SizedBox(height: 8),

                      _InputField(
                        controller: firstnameController,
                        hint: 'Enter your name',
                        icon: Icons.person_outline,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your first name';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 18),
                      const _FieldLabel(label: 'Last Name'),

                      const SizedBox(height: 8),

                      _InputField(
                        controller: lastnameController,
                        hint: 'Enter your name',
                        icon: Icons.person_outline,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your last name';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      // Email
                      const _FieldLabel(label: 'Email address'),

                      const SizedBox(height: 8),

                      _InputField(
                        controller: emailController,
                        hint: 'you@example.com',
                        icon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your email';
                          }

                          if (!value.contains('@')) {
                            return 'Enter a valid email address';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      // Phone
                      const _FieldLabel(label: 'Phone number'),

                      const SizedBox(height: 8),

                      _InputField(
                        controller: phoneController,
                        hint: '+254 7XX XXX XXX',
                        icon: Icons.phone_outlined,
                        keyboardType: TextInputType.phone,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your phone number';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      // Password
                      const _FieldLabel(label: 'Password'),

                      const SizedBox(height: 8),

                      _InputField(
                        controller: passwordController,
                        hint: 'Create a password',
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
                            return 'Please enter a password';
                          }

                          if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 26),

                      // Role
                      const _FieldLabel(label: 'I want to register as'),

                      const SizedBox(height: 12),

                      _RoleSelector(
                        title: 'Business Owner',
                        subtitle: 'Send products to your customers',
                        icon: Icons.storefront_outlined,
                        value: 'business_owner',
                        selectedRole: selectedRole,
                        onTap: () {
                          setState(() {
                            selectedRole = 'business_owner';
                          });
                        },
                      ),

                      const SizedBox(height: 10),

                      _RoleSelector(
                        title: 'Fleet Manager',
                        subtitle: 'Manage a group of delivery riders',
                        icon: Icons.groups_outlined,
                        value: 'fleet_manager',
                        selectedRole: selectedRole,
                        onTap: () {
                          setState(() {
                            selectedRole = 'fleet_manager';
                          });
                        },
                      ),

                      const SizedBox(height: 10),

                      _RoleSelector(
                        title: 'Rider',
                        subtitle: 'Deliver orders to customers',
                        icon: Icons.two_wheeler_outlined,
                        value: 'rider',
                        selectedRole: selectedRole,
                        onTap: () {
                          setState(() {
                            selectedRole = 'rider';
                          });
                        },
                      ),

                      const SizedBox(height: 28),

                      // Register button
                      SizedBox(
                        width: double.infinity,
                        height: 57,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : register,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFB8FF00),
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
                                  'Create Account',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // Login
                      Center(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: RichText(
                            text: const TextSpan(
                              style: TextStyle(fontSize: 13),
                              children: [
                                TextSpan(
                                  text: 'Already have an account? ',
                                  style: TextStyle(color: Color(0xFF738292)),
                                ),
                                TextSpan(
                                  text: 'Log in',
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

                      const SizedBox(height: 20),

                      Center(
                        child: Text(
                          'By continuing, you agree to our Terms & Privacy Policy',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.25),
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

// -----------------------------------------------------------------------------
// LOGO
// -----------------------------------------------------------------------------

class _SwiftDropLogo extends StatelessWidget {
  const _SwiftDropLogo();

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

// -----------------------------------------------------------------------------
// FIELD LABEL
// -----------------------------------------------------------------------------

class _FieldLabel extends StatelessWidget {
  final String label;

  const _FieldLabel({required this.label});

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

// -----------------------------------------------------------------------------
// INPUT
// -----------------------------------------------------------------------------

class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const _InputField({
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
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFFF4C25)),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// ROLE SELECTOR
// -----------------------------------------------------------------------------

class _RoleSelector extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final String value;
  final String selectedRole;
  final VoidCallback onTap;

  const _RoleSelector({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.value,
    required this.selectedRole,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final selected = value == selectedRole;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF192719) : const Color(0xFF101B19),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: selected ? const Color(0xFFB8FF00) : const Color(0xFF26352F),
            width: selected ? 1.2 : 1,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: const Color(0xFFB8FF00).withOpacity(0.08),
                    blurRadius: 15,
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Container(
              width: 43,
              height: 43,
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xFFB8FF00).withOpacity(0.12)
                    : const Color(0xFF17231F),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: selected
                    ? const Color(0xFFB8FF00)
                    : const Color(0xFF65736F),
                size: 21,
              ),
            ),

            const SizedBox(width: 13),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: selected ? Colors.white : const Color(0xFFDCE3E7),
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xFF687872),
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),

            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 21,
              height: 21,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected
                      ? const Color(0xFFB8FF00)
                      : const Color(0xFF46534E),
                  width: 1.5,
                ),
              ),
              child: selected
                  ? Center(
                      child: Container(
                        width: 11,
                        height: 11,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFB8FF00),
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
