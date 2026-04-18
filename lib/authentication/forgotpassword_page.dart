import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ForgotPassword extends StatelessWidget {
  ForgotPassword({super.key});

  final emailController = TextEditingController();
  final ValueNotifier<bool> isEmailValid = ValueNotifier(true);

  // Firebase instance
  final FirebaseAuth auth = FirebaseAuth.instance;
  
  // Email validation
  void validateEmail(String value) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (value.isEmpty) {
      isEmailValid.value = true;
    } else {
      isEmailValid.value = emailRegex.hasMatch(value);
    }
  }

  // Error message
  void showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      )
    );
  }

  // Email field
  Widget buildTextField() {
    return ValueListenableBuilder(
      valueListenable: isEmailValid,
      builder: (context, value, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: emailController.text.isEmpty
                      ? Colors.transparent
                      : value
                          ? Colors.transparent
                          : Colors.red,
                  width: 1.5,
                ),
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
                controller: emailController,
                onChanged: validateEmail,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  suffixIcon: emailController.text.isEmpty
                      ? null
                      : value
                          ? null
                          : const Icon(
                              Icons.close,
                              color: Colors.red,
                            ),
                ),
              ),
            ),

            const SizedBox(height: 5),

            // Error message
            SizedBox(
              height: 20, // fixed height (adjust if needed)
              child: Center(
                child: emailController.text.isNotEmpty && !value
                    ? const Text(
                        "Not a valid email address",
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 12,
                        ),
                      )
                    : const SizedBox(),
              ),
            ),
          ],
        );
      },
    );
  }

  // Send button
  Widget buildSendButton(BuildContext context) {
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
           await auth.sendPasswordResetEmail(
            email: emailController.text.trim(),
          );

          if(!context.mounted) return;

          showMessage(context, "Reset mail sent");

         } catch (e) {
          if(!context.mounted) return;

          showMessage(context, e.toString());
         }
        },
        child: const Text(
          "SEND",
          style: TextStyle(letterSpacing: 1),
        ),
      ),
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
                      "Forgot password",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                        letterSpacing: 1,
                      ),
                    ),

                    const SizedBox(height: 60,),

                    // Text
                    const Text(
                      "Please, enter your email address. You will receive a link to create a new password via email.",
                      style: TextStyle(
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 20,),

                    // Email
                    buildTextField(),

                    const SizedBox(height: 40,),

                    // send button
                    buildSendButton(context),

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