import 'package:buy_karo/home/controller/home_controller.dart';
import 'package:buy_karo/home/controller/navigation_controller.dart';
import './shop_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:math';
import './favourite_page.dart';
import './bag_page.dart';
import './profile_page.dart';

class Main extends StatelessWidget {
  const Main({super.key});

  // ===================== BOTTOM NAV =====================

  Widget buildBottomBar(NavigationController controller) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      child: Padding(
        padding: const EdgeInsets.only(top: 2, bottom: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            navItem(controller, 0, "Home", Icons.home, Icons.home_outlined),
            navItem(
              controller,
              1,
              "Shop",
              Icons.shopping_cart,
              Icons.shopping_cart_outlined,
            ),
            navItem(
              controller,
              2,
              "Bag",
              Icons.shopping_bag,
              Icons.shopping_bag_outlined,
            ),
            navItem(
              controller,
              3,
              "Favourite",
              Icons.favorite,
              Icons.favorite_outline,
            ),
            navItem(
              controller,
              4,
              "Profile",
              Icons.person,
              Icons.person_outline,
            ),
          ],
        ),
      ),
    );
  }

  Widget navItem(
    NavigationController controller,
    int index,
    String label,
    IconData activeIcon,
    IconData inactiveIcon,
  ) {
    final isSelected = controller.selectedIndex.value == index;

    return GestureDetector(
      onTap: () => controller.changeIndex(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isSelected ? activeIcon : inactiveIcon,
            color: isSelected ? Colors.red : Colors.grey,
            size: 26,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.red : Colors.grey,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // ===================== HOME CONTENT =====================

  Widget buildHomeContent(BuildContext context, HomeController controller) {
    if (controller.isLoading.value) {
      return const Center(child: CircularProgressIndicator());
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildBanner(context),

          Obx(() {
            if (!controller.isSaleActive.value) return const SizedBox();

            return Column(
              children: [
                buildSectionHeader("Sale", "Super sale"),
                buildHorizontalProducts(controller, isSale: true),
              ],
            );
          }),

          buildSectionHeader("New", "You've never seen it before!"),
          buildHorizontalProducts(controller),
          buildSectionHeader("Popular", ""),
          buildProductGrid(controller),
        ],
      ),
    );
  }

  // ===================== BANNER =====================

  Widget buildBanner(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Obx(() {
      final isSale = controller.isSaleActive.value;

      return Stack(
        children: [
          Image.asset(
            "assets/fashion_sale.jpg",
            height: MediaQuery.of(context).size.height * (isSale ? 0.3 : 0.7),
            width: double.infinity,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),

          // ORIGINAL TEXT (ONLY WHEN NOT SHRUNK)
          if (!isSale)
            Positioned(
              left: 20,
              bottom: 30,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Fashion",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 50,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Text(
                    "sale",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: 190,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        controller.toggleSale();
                      },
                      child: const Text("Check"),
                    ),
                  ),
                ],
              ),
            ),

          // NEW SMALL TEXT WHEN SHRUNK (UPDATED)
          if (isSale)
            Positioned(
              left: 20,
              bottom: 10,
              child: RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: "Fashion ",
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        shadows: [
                          Shadow(
                            blurRadius: 4,
                            color: Colors.black38,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: "sale",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        shadows: [
                          Shadow(
                            blurRadius: 4,
                            color: Colors.black38,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      );
    });
  }

  // ===================== SECTION =====================

  Widget buildSectionHeader(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center, // important fix
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.only(right: 6),
                  minimumSize: const Size(0, 0),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: () {},
                child: const Text("View all"),
              ),
            ],
          ),
          if (subtitle.isNotEmpty) ...[
            Text(
              subtitle,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 2),
          ],
        ],
      ),
    );
  }

  // ===================== GRID =====================

  Widget buildHorizontalProducts(
    HomeController controller, {
    bool isSale = false,
  }) {
    return SizedBox(
      height: 360,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        // itemCount: controller.products.length,
        itemCount: controller.products.length > 10
            ? 10
            : controller.products.length,
        itemBuilder: (context, index) {
          final product = controller.products[index];

          return Container(
            width: 150,
            margin: EdgeInsets.only(
              left: 10,
              right:
                  index ==
                      (controller.products.length > 10
                              ? 10
                              : controller.products.length) -
                          1
                  ? 10
                  : 0,
            ),
            child: buildProductCard(product, isNew: !isSale, isSale: isSale),
          );
        },
      ),
    );
  }

  Widget buildHorizontalProductCard(product) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
            child: Image.network(
              product.image,
              height: 240,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 5),

          // Rating
          buildRating(),

          // Brand
          buildBrand(product),

          // Title
          buildTitle(product),

          // Price
          buildPrice(product),
        ],
      ),
    );
  }

  Widget buildProductGrid(HomeController controller) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(10),
      itemCount: controller.products.length > 20
          ? 20
          : controller.products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.55,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final product = controller.products[index];
        return buildProductCard(product);
      },
    );
  }

  // ===================== CARD =====================

  Widget buildProductCard(product, {bool isNew = false, bool isSale = false}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildProductImageWithShadow(product, isNew: isNew, isSale: isSale),
          const SizedBox(height: 6),
          buildRating(),
          buildBrand(product),
          buildTitle(product),
          buildPrice(product, isSale: isSale),
        ],
      ),
    );
  }

  Widget buildProductImageWithShadow(
    product, {
    bool isNew = false,
    bool isSale = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: (product.image.isNotEmpty)
                ? Image.network(
                    product.image,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return buildFallbackImage();
                    },
                  )
                : buildFallbackImage(),
          ),

          if (isSale)
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "-${10 + Random().nextInt(30)}%",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
          else if (isNew)
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "NEW",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

          // Favourite icon
          Positioned(
            bottom: 6,
            right: 6,
            child: Obx(() {
              final controller = Get.find<HomeController>();
              final isFav = controller.isFavourite(product);

              return GestureDetector(
                onTap: () {
                  controller.toggleFavourite(product);
                },
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red : Colors.grey,
                    size: 18,
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget buildFallbackImage() {
    return Container(
      height: 200,
      width: double.infinity,
      color: Colors.grey.shade200,
      child: const Center(
        child: Icon(Icons.image_not_supported, size: 40, color: Colors.grey),
      ),
    );
  }

  Widget buildRating() {
    final random = Random();
    final rating = 3.5 + (random.nextDouble());
    final votes = 50 + random.nextInt(151);

    int fullStars = rating.floor();
    bool hasHalf = (rating - fullStars) >= 0.5;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Row(
        children: [
          // Stars
          ...List.generate(
            fullStars,
            (index) => const Icon(Icons.star, color: Colors.amber, size: 16),
          ),

          if (hasHalf)
            const Icon(Icons.star_half, color: Colors.amber, size: 16),

          // Empty stars
          ...List.generate(
            5 - fullStars - (hasHalf ? 1 : 0),
            (index) => const Icon(Icons.star_border, size: 16),
          ),

          const SizedBox(width: 4),

          // Votes
          Text(
            "($votes)",
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget buildBrand(product) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Text(
        product.brand
            .replaceAll(RegExp(r'%0d|%0a'), '')
            .replaceAll(RegExp(r'Set-Cookie.*'), '')
            .replaceAll(RegExp(r'[^a-zA-Z0-9\s]'), '')
            .trim(),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
    );
  }

  Widget buildTitle(product) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Text(
        product.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 14),
      ),
    );
  }

  Widget buildPrice(product, {bool isSale = false}) {
    final original = product.price.toInt() % 100;

    if (!isSale) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Text(
          "\$$original",
          style: const TextStyle(
            fontSize: 13,
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    final discount = 10 + Random().nextInt(30);
    final discounted = (original * (100 - discount) ~/ 100);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Row(
        children: [
          Transform.translate(
            offset: const Offset(0, -1), // moves line slightly up
            child: Stack(
              alignment: Alignment.center,
              children: [
                Text(
                  "\$$original",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Container(
                  height: 1.5,
                  width: 28, // adjust if needed
                  color: Colors.grey,
                ),
              ],
            ),
          ),
          const SizedBox(width: 5),
          Text(
            "\$$discounted",
            style: const TextStyle(
              fontSize: 13,
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // ===================== MAIN =====================

  @override
  Widget build(BuildContext context) {
    final navController = Get.put(NavigationController());
    final homeController = Get.put(HomeController());

    return Obx(
      () => Scaffold(
        body: SafeArea(
          top: false,
          child: () {
            switch (navController.selectedIndex.value) {
              case 0:
                return buildHomeContent(context, homeController);

              case 1:
                return ShopPage();

              case 2:
                return BagPage();

              case 3:
                return const FavouritePage();

              case 4:
                return ProfilePage();

              default:
                return const SizedBox();
            }
          }(),
        ),
        bottomNavigationBar: SizedBox(
          // height: 80,
          child: buildBottomBar(navController),
        ),
      ),
    );
  }
}
