import 'package:buy_karo/authentication/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './profile_page/my_orders.dart';
import 'package:firebase_auth/firebase_auth.dart';


class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  // 🔥 Dummy values (later replace with Firebase user)
  final isLoggedIn = false.obs;

  final userName = "Praveen Kumar".obs;
  final userEmail = "praveen@email.com".obs;
  final userImage = "".obs; // empty = no image

  final profileOptions = [
    {
      "title": "My orders",
      "subtitle": "Already have 12 orders",
    },
    {
      "title": "Shipping addresses",
      "subtitle": "3 addresses",
    },
    {
      "title": "Payment methods",
      "subtitle": "Visa **34",
    },
    {
      "title": "Promocodes",
      "subtitle": "You have special promocodes",
    },
    {
      "title": "My reviews",
      "subtitle": "Reviews for 4 items",
    },
    {
      "title": "Settings",
      "subtitle": "Notifications, password",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
      body: SafeArea(
        child: ListView(
          children: [
            buildTitle(),

            const SizedBox(height: 10),

            buildUserInfo(),

            ...profileOptions.map((item) {
              return buildProfileOption(
                title: item["title"]!,
                subtitle: item["subtitle"]!,
                onTap: () {
                     if (item["title"] == "My orders") {
                      Get.to(() => MyOrdersPage());
                    }
                },
              );
            }).toList(),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  // ================= TITLE =================
  Widget buildTitle() {
    return const Padding(
      padding: EdgeInsets.only(left: 16, top: 60),
      child: Text(
        "My profile",
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget buildUserInfo() {
    final user = FirebaseAuth.instance.currentUser;

    final name = user?.displayName ?? "User name";
    final email = user?.email ?? "";
    final image = user?.photoURL ?? "";

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          // PROFILE IMAGE
          CircleAvatar(
            radius: 35,
            backgroundColor: Colors.grey.shade300,
            backgroundImage:
                image.isNotEmpty ? NetworkImage(image) : null,
            child: image.isEmpty
                ? const Icon(Icons.person, size: 40, color: Colors.grey)
                : null,
          ),

          const SizedBox(width: 15),

          // NAME + EMAIL
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                if (email.isNotEmpty)
                  SizedBox(
                    width: 160, // 🔥 CONTROL WIDTH HERE
                    child: Text(
                      email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // ================= LOGOUT BUTTON =================
          GestureDetector(
            onTap: () async {
              await FirebaseAuth.instance.signOut();
              Get.offAll(() => SignUp());
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4), // subtle shadow
                    blurRadius: 6,
                    offset: const Offset(0, 3), // slight downward shadow
                  ),
                ],
              ),
              child: const Text(
                "LOGOUT",
                style: TextStyle(
                  color: Colors.white,
                ),
                
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============= Profile Option ==============
  Widget buildProfileOption({
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [

            // ================= TEXT =================
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            // ================= ARROW =================
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.black54,
            ),
          ],
        ),
      ),
    );
  }

  
}