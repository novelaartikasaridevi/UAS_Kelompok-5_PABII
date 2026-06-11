import 'package:flutter/material.dart';

import '../../services/auth_service.dart';
import '../../services/user_service.dart';

import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

import '../admin/admin_screen.dart';
import '../home/main_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  final AuthService authService =
      AuthService();

  final UserService userService =
      UserService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding:
              const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              const Icon(
                Icons.restaurant_menu,
                size: 80,
                color: Colors.orange,
              ),

              const SizedBox(height: 20),

              Text(
                "Welcome Back",
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(
                      fontWeight:
                          FontWeight.bold,
                    ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Sign in to continue",
              ),

              const SizedBox(height: 40),

              CustomTextField(
                controller:
                    emailController,
                hintText: "Email",
                icon: Icons.email,
              ),

              const SizedBox(height: 20),

              CustomTextField(
                controller:
                    passwordController,
                hintText: "Password",
                icon: Icons.lock,
                obscureText: true,
              ),

              const SizedBox(height: 30),

              CustomButton(
                text: "Login",

                onPressed: () async {

                  try {

                    final credential =
                        await authService
                            .login(
                      emailController.text
                          .trim(),
                      passwordController.text
                          .trim(),
                    );

                    final role =
                        await userService
                            .getUserRole(
                      credential.user!.uid,
                    );

                    if (!mounted) return;

                    if (role ==
                        'admin') {

                      Navigator
                          .pushReplacement(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                              const AdminScreen(),
                        ),
                      );

                    } else {

                      Navigator
                          .pushReplacement(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                              const MainScreen(),
                        ),
                      );
                    }

                  } catch (e) {

                    ScaffoldMessenger.of(
                            context)
                        .showSnackBar(
                      SnackBar(
                        content: Text(
                          e.toString(),
                        ),
                      ),
                    );
                  }
                },
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,

                children: [

                  const Text(
                    "Don't have an account? ",
                  ),

                  GestureDetector(
                    onTap: () {

                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                              const RegisterScreen(),
                        ),
                      );
                    },

                    child: const Text(
                      "Sign Up",

                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}