import 'package:buy_karo/home/filter_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/home_controller.dart';
import 'controller/navigation_controller.dart';


class FavouritePage extends StatelessWidget {
  const FavouritePage({super.key});

  // ================= SEARCH SHEET =================
  Widget buildSearchSheet(HomeController controller) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(Get.context!).viewInsets.bottom, // ✅ NEW
      ),
      child: SafeArea(
        child: Container(
          height: Get.height * 0.85,
          padding: const EdgeInsets.fromLTRB(16, 40, 16, 16), // ✅ CHANGED
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Search Field
              TextField(
                onChanged: (value) {
                  controller.searchText.value = value; // ✅ NEW
                },
                decoration: InputDecoration(
                  hintText: "Search favourites...",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Results
              Expanded(
                child: Obx(() {
                  final text = controller.searchText.value.trim(); // ✅ NEW

                  // ✅ NEW: show nothing before typing
                  if (text.isEmpty) {
                    return const Center(child: Text("Start typing to search"));
                  }

                  final results = controller.filteredFavourites;

                  if (results.isEmpty) {
                    return const Center(child: Text("No results"));
                  }

                  return ListView.builder(
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final product = results[index];

                      return ListTile(
                        leading: Image.network(
                          product.image,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                        title: Text(product.title),
                        subtitle: Text("\$${product.price.toInt() % 100}"),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- Title ---------------
  Widget buildTitle(HomeController controller) {
    // ✅ CHANGED
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 60, right: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "Favourites",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),

          GestureDetector(
            // ✅ NEW
            onTap: () {
              Get.bottomSheet(
                buildSearchSheet(controller), // ✅ NEW
                isScrollControlled: true,
              );
            },
            child: const Icon(Icons.search, size: 26),
          ),
        ],
      ),
    );
  }

  // ================= CAPSULE WIDGET =================
  Widget buildCapsule(String text) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }

  Widget buildCategoryScroll() {
    return SizedBox(
      height: 34,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        children: [
          buildCapsule("All"),
          buildCapsule("Summer"),
          buildCapsule("T-Shirts"),
          buildCapsule("Shirts"),
          buildCapsule("Pants"),
          buildCapsule("Shoes"),
          buildCapsule("Accessories"),
        ],
      ),
    );
  }

  Widget buildFilterBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 4,
            spreadRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector( // ✅ CHANGED
            onTap: () {
              Get.to(() => FilterPage()); // ✅ NAVIGATION
            },
            child: Row(
              children: const [
                Icon(Icons.filter_list, size: 18),
                SizedBox(width: 5),
                Text("Filters"),
              ],
            ),
          ),
          GestureDetector(
            // ✅ CHANGED
            onTap: () {
              final controller = Get.find<HomeController>();
              controller.togglePriceSort(); // ✅ NEW
            },
            child: Row(
              children: const [
                Icon(Icons.swap_vert, size: 18),
                SizedBox(width: 5),
                Text("Price: low to high"),
              ],
            ),
          ),

          // Grid and List view
          Obx(() { // ✅ NEW
            final controller = Get.find<HomeController>();

            return GestureDetector(
              onTap: () {
                controller.toggleView(); // ✅ NEW
              },
              child: Icon(
                controller.isGridView.value
                    ? Icons.view_list // ✅ when grid active → show list icon
                    : Icons.grid_view, // ✅ default
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget buildProductList(HomeController controller) {
    return Expanded(
      child: Obx(() {
        final list = controller.filteredFavourites;

        if (list.isEmpty) {
          return const Center(child: Text("No favourites yet"));
        }

        // ✅ CLEAN SWITCH
        return controller.isGridView.value
            ? buildGridView(controller, list) // ✅ NEW
            : buildListView(controller, list); // ✅ NEW
      }),
    );
  }

  // ---------- List View ----------
  Widget buildListView(HomeController controller, List list) { // ✅ NEW
    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (context, index) {
        final product = list[index];

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          padding: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  bottomLeft: Radius.circular(10),
                ),
                child: Image.network(
                  product.image,
                  width: 100,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: SizedBox(
                  height: 120,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Stack(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 30),
                              child: Text(
                                product.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              product.brand,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: const [
                                Icon(Icons.star, size: 14, color: Colors.amber),
                                Icon(Icons.star, size: 14, color: Colors.amber),
                                Icon(Icons.star, size: 14, color: Colors.amber),
                                Icon(Icons.star_half, size: 14, color: Colors.amber),
                                Icon(Icons.star_border, size: 14),
                                SizedBox(width: 4),
                                Text("(120)", style: TextStyle(fontSize: 10)),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "\$${product.price.toInt() % 100}",
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        Positioned(
                          top: 6,
                          right: 5,
                          child: GestureDetector(
                            onTap: () {
                              controller.toggleFavourite(product);
                            },
                            child: const Icon(
                              Icons.close,
                              size: 18,
                              color: Colors.black38,
                            ),
                          ),
                        ),

                        Positioned(
                          bottom: 6,
                          right: 4,
                          child: GestureDetector( // ✅ ADDED
                            onTap: () {
                              controller.addToBag(product);

                              Get.snackbar(
                                "",
                                "Added to bag",
                                titleText: const SizedBox.shrink(), // ✅ removes title space
                                messageText: const Text(
                                  "Added to bag",
                                  style: TextStyle(color: Colors.white),
                                ),
                                snackPosition: SnackPosition.BOTTOM,
                                duration: const Duration(milliseconds: 1000),
                                backgroundColor: Colors.black87,
                                margin: const EdgeInsets.all(10),
                                borderRadius: 16,
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.shopping_bag_outlined,
                                size: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ---------- Grid view ----------
  Widget buildGridView(HomeController controller, List list) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.6,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final product = list[index];

        return Container(
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ================= IMAGE =================
              Expanded(
                flex: 4,
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        product.image,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    Positioned(
                      top: 6,
                      right: 6,
                      child: GestureDetector(
                        onTap: () {
                          controller.toggleFavourite(product);
                        },
                        child: const Icon(
                          Icons.close,
                          size: 18,
                          color: Colors.black45,
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: 6,
                      right: 6,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.shopping_bag_outlined,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ================= TEXT =================
              Expanded(
                flex: 3, // ✅ FIXED (gives proper space)
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(6, 6, 6, 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min, // ✅ FIXED
                    children: [

                      // TITLE (flexible)
                      Flexible( // ✅ IMPORTANT FIX
                        child: Text(
                          product.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),

                      const SizedBox(height: 2), // ✅ reduced spacing

                      Text(
                        product.brand,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(height: 2),

                      Row(
                        children: const [
                          Icon(Icons.star, size: 12, color: Colors.amber),
                          Icon(Icons.star, size: 12, color: Colors.amber),
                          Icon(Icons.star, size: 12, color: Colors.amber),
                          Icon(Icons.star_half, size: 12, color: Colors.amber),
                          Icon(Icons.star_border, size: 12),
                        ],
                      ),

                      const SizedBox(height: 2),

                      Text(
                        "\$${product.price.toInt() % 100}",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTitle(controller),

            const SizedBox(height: 10),

            buildCategoryScroll(),

            const SizedBox(height: 10),

            buildFilterBar(),

            const SizedBox(height: 10),

            buildProductList(controller),
          ],
        ),
      ),
    );
  }
}
