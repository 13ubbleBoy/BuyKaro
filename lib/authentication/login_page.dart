import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './forgotpassword_page.dart';
import '../home/main_page.dart';


class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  // email and password controller
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // email and password ValueNotifier
  final ValueNotifier<bool> isEmailValid = ValueNotifier(true);
  final ValueNotifier<bool> isPasswordValid = ValueNotifier(false);

  final FirebaseAuth auth = FirebaseAuth.instance;
  
  // Email validation
  void validateEmail(String value) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    isEmailValid.value = emailRegex.hasMatch(value);
  }

  // Password Validation
  void validatePassword(String value) { // Not fully working
    isPasswordValid.value = value.length >= 4;
  }

  // Error message
  void showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Email textfield
  Widget buildTextField({required String label, bool isPassword = false}) {
    final controller = isPassword ? passwordController : emailController;
    final notifier = isPassword ? isPasswordValid : isEmailValid;
    final validator = isPassword ? validatePassword : validateEmail;

    return ValueListenableBuilder(
      valueListenable: notifier,
      builder: (context, value, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                controller: controller,
                obscureText: isPassword,
                onChanged: validator,
                decoration: InputDecoration(
                  labelText: label,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  suffixIcon: isPassword ? null
                      : (controller.text.isNotEmpty && value ? const Icon(Icons.check, color: Colors.green,)
                      : null),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Forgot your password?
  Widget buildForgotPassword() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          onPressed: () {
            Get.to(() => ForgotPassword());
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Forgot your password? ",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Transform.translate(
                offset: const Offset(4, 0),
                child: const Icon(
                  Icons.arrow_right_alt,
                  color: Colors.red,
                  size: 30,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Login button
  Widget buildLoginButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
        ),
        onPressed: () async {
          try {
            await auth.signInWithEmailAndPassword(
              email: emailController.text.trim(),
              password: passwordController.text.trim(),
            );

            if(!context.mounted) return;

            showMessage(context, "Login successful");

            Get.offAll(() => const Main());
          } catch (e) {
            if(!context.mounted) return;

            showMessage(context, e.toString());
          }
        },
        child: const Text(
          "LOGIN",
          style: TextStyle(letterSpacing: 1),
        ),
      ),
    );
  }

  // Google and facebook logo
  Widget buildLogo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Google
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 25,
            vertical: 15,
          ),
          margin: const EdgeInsets.only(right: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                spreadRadius: 2,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Image.asset('assets/google_icon.png', height: 24),
        ),
        // Facebook
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 25,
            vertical: 15,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                spreadRadius: 2,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Image.asset(
            'assets/facebook_icon.png',
            height: 24,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView( // If content overflows then rectangluar box appears with tilted yellow and black lines.
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(20, 80, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start, // places the content at the start
                  children: [

                    // Login text
                    const Text(
                      "Login",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                        letterSpacing: 1,
                      ),
                    ),

                    const SizedBox(height: 60,),

                    // Email
                    buildTextField(label: "Email"),

                    const SizedBox(height: 20,),

                    // Password
                    buildTextField(label: "Password", isPassword: true),

                    const SizedBox(height: 20,),

                    // Forgot password
                    buildForgotPassword(),

                    const SizedBox(height: 40,),

                    // Login button
                    buildLoginButton(context),

                    // const Spacer(), // It takes all remaining empty space, Top content stays at top and Bottom content moves to bottom (same position in all screens)
                    const SizedBox(height: 138,),

                    // Social text
                    Center(
                      child: const Text("Or login with social account"),
                    ),

                    const SizedBox(height: 20,),

                    // Google and facebook logo
                    buildLogo(),
                  ],
                ),
              ),

              // Back button
              Positioned(
                top: 10,
                left: 5,
                child: IconButton(
                  icon: const Icon(Icons.chevron_left, size: 30,),
                  onPressed: () {
                    Get.back();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}