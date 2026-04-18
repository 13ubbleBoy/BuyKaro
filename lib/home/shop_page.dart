import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './controller/home_controller.dart';
import './controller/navigation_controller.dart';


class ShopPage extends StatelessWidget {
  ShopPage({super.key});

  final selectedTab = 0.obs; // 0 = Women, 1 = Men, 2 = Kids

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            buildHeader(),

            buildTabs(),

            const SizedBox(height: 5,),

            buildSummerSaleBanner(),

            buildCategoryCards(),

            const SizedBox(height: 10,),
          ],
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          // Back Button
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new),
            onPressed: () {
              final navController = Get.find<NavigationController>();
              navController.changeIndex(0); // go back to Home
            },
          ),

          // Title
          const Text(
            "Categories",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          // Search Icon
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // later: open search
            },
          ),
        ],
      ),
    );
  }

  // ================= TABS =================
  Widget buildTabs() {
    final tabs = ["Women", "Men", "Kids"];

    return Obx(() {
      return Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = selectedTab.value == index;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                selectedTab.value = index;
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // TEXT
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      tabs[index],
                      textAlign: TextAlign.center, // ✅ CENTER TEXT
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.black : Colors.grey,
                      ),
                    ),
                  ),

                  // FULL WIDTH UNDERLINE
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 4,
                    width: double.infinity, // ✅ FULL WIDTH
                    color: isSelected ? Colors.red : Colors.transparent,
                  ),
                ],
              ),
            ),
          );
        }),
      );
    });
  }

  // ============== Sale Banner ==============
  Widget buildSummerSaleBanner() {
    return Padding(
      padding: const EdgeInsets.all(14), // ✅ 10 padding from all sides
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: const [
            Text(
              "SUMMER SALE",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            SizedBox(height: 5),
            Text(
              "Up to 50% off",
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============ Category
  Widget buildCategoryCards() {
    final controller = Get.find<HomeController>(); // ✅ GET DATA

    return Expanded(
      child: Obx(() {
        final products = controller.products;

        if (products.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          itemCount: products.length > 6 ? 6 : products.length,
          itemBuilder: (context, index) {
            final product = products[index];

            String title = product.title;
            if (title.isNotEmpty) {
              title = title[0].toUpperCase() + title.substring(1);
            }

            return buildCategoryCard(title, product.image);
          },
        );
      }),
    );
  }

  Widget buildCategoryCard(String title, String imageUrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [

            // ================= LEFT (TEXT) =================
            Expanded(
              child: Center(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // ================= RIGHT (IMAGE FROM API) =================
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
                child: (imageUrl.isNotEmpty)
                    ? Image.network(
                        imageUrl,
                        height: double.infinity,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.image_not_supported);
                        },
                      )
                    : const Icon(Icons.image_not_supported),
              ),
            ),
          ],
        ),
      ),
    );
  }
}