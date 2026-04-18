import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/home_controller.dart';
import '../payment/payment_page.dart';


class BagPage extends StatelessWidget {
  BagPage({super.key});

  final promoController = TextEditingController(); // ✅ NEW

  final searchText = ''.obs; // ✅ NEW

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            buildHeader(), // title + search
            const SizedBox(height: 10),
            buildProductList(controller), // product list

            buildActionButtons(controller),
          ],
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget buildHeader() {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "My Bag",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              final controller = Get.find<HomeController>();

              Get.bottomSheet(
                buildSearchSheet(controller),
                isScrollControlled: true,
              );
            },
          ),
        ],
      ),
    );
  }

  // ================== Search Icon ====================
  Widget buildSearchSheet(HomeController controller) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(Get.context!).viewInsets.bottom,
      ),
      child: SafeArea(
        top: true,
        child: Container(
          constraints: BoxConstraints(
            maxHeight: Get.height * 0.85, // ✅ flexible height
          ),
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 20), // ✅ pushes content down

              // ================= SEARCH FIELD =================
              TextField(
                onChanged: (value) {
                  searchText.value = value;
                },
                decoration: InputDecoration(
                  hintText: "Search in bag...",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // ================= RESULTS =================
              Expanded(
                child: Obx(() {
                  final text = searchText.value.trim();

                  if (text.isEmpty) {
                    return const Center(
                      child: Text("Start typing to search"),
                    );
                  }

                  final results = controller.bagProducts.where((product) {
                    return product.title
                        .toLowerCase()
                        .contains(text.toLowerCase());
                  }).toList();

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

  // ================= PRODUCT LIST =================
  Widget buildProductList(HomeController controller) {
    return Expanded(
      child: Obx(() {
        final list = controller.bagProducts; // ✅ USE BAG LIST

        if (list.isEmpty) {
          return const Center(child: Text("Your bag is empty"));
        }

        return ListView.builder(
          itemCount: list.length,
          itemBuilder: (context, index) {
            final product = list[index];
            return buildProductCard(controller, product);
          },
        );
      }),
    );
  }

  // ================= PRODUCT CARD =================
  Widget buildProductCard(HomeController controller, product) {
    RxInt quantity = 1.obs; // local state for quantity

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      height: 120,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [

          // ================= IMAGE =================
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            ),
            child: Image.network(
              product.image,
              width: 100,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 10),

          // ================= DETAILS =================
          Expanded(
            child: Stack(
              children: [

                Padding(
                  padding: const EdgeInsets.only(right: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      // Title
                      Text(
                        product.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Quantity controls
                      Obx(() => Row(
                            children: [

                              // Minus
                              GestureDetector(
                                onTap: () {
                                  if (quantity.value > 1) {
                                    quantity.value--;
                                  }
                                },
                                child: buildQtyButton("-"),
                              ),

                              const SizedBox(width: 10),

                              Text(
                                quantity.value.toString(),
                                style: const TextStyle(fontSize: 14),
                              ),

                              const SizedBox(width: 10),

                              // Plus
                              GestureDetector(
                                onTap: () {
                                  quantity.value++;
                                },
                                child: buildQtyButton("+"),
                              ),
                            ],
                          )),
                    ],
                  ),
                ),

                // ================= PRICE =================
                Positioned(
                  bottom: 8,
                  right: 8, // ✅ moved to right
                  child: Text(
                    "\$${product.price.toInt() % 100}",
                    style: const TextStyle(
                      color: Colors.grey, // ✅ grey color
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                // ================= MENU =================
                Positioned(
                  top: 0,
                  right: 0,
                  child: PopupMenuButton(
                    icon: const Icon(Icons.more_vert, size: 18),
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'fav',
                        child: Text("Add to favourites"),
                      ),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Text("Delete from the list"),
                      ),
                    ],
                    onSelected: (value) {
                      if (value == 'fav') {
                        controller.toggleFavourite(product);
                      } else if (value == 'delete') {
                        controller.bagProducts.remove(product);

                        Get.snackbar(
                          "",
                          "Removed from My Bag",
                          titleText: const SizedBox.shrink(), // ✅ removes title space
                          messageText: const Text(
                            "Removed from My Bag",
                            style: TextStyle(color: Colors.white),
                          ),
                          snackPosition: SnackPosition.BOTTOM,
                          duration: const Duration(milliseconds: 1000),
                          backgroundColor: Colors.black87,
                          margin: const EdgeInsets.all(10),
                          borderRadius: 16,
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =================== CHECK OUT Button ==================
  Widget buildActionButtons(HomeController controller) { // ✅ PASS CONTROLLER
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),

      decoration: BoxDecoration(
        color: Colors.white, // ✅ important for shadow visibility
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15), // ✅ stronger shadow
            blurRadius: 10,
            offset: const Offset(0, -4), // ✅ TOP SHADOW
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ================= PROMO CODE =================
          Container(
            padding: const EdgeInsets.only(left: 12), // ✅ remove right padding
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.black12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.12), // ✅ slightly stronger
                  blurRadius: 8,
                  spreadRadius: 0,
                  offset: const Offset(0, -3), // ✅ better top shadow
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.centerRight,
              children: [

                // ================= TEXT FIELD =================
                Row(
                  children: [

                    const Icon(
                      Icons.local_offer_outlined,
                      size: 14, // ✅ smaller icon
                      color: Colors.grey,
                    ),

                    const SizedBox(width: 6),

                    // ================= TEXT FIELD =================
                    Expanded(
                      child: SizedBox(
                        height: 28,
                        child: TextField(
                          controller: promoController,
                          textAlignVertical: TextAlignVertical.center,
                          decoration: const InputDecoration(
                            hintText: "Apply Promo Code",
                            hintStyle: TextStyle(fontSize: 12),
                            border: InputBorder.none,
                            isCollapsed: true,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                // ================= BUTTON INSIDE FIELD =================
                Padding(
                  padding: const EdgeInsets.only(right: 0),
                  child: GestureDetector(
                    onTap: () {
                      final code = promoController.text.trim();

                      if (code.isNotEmpty) {
                        Get.snackbar(
                          "",
                          "Promo Applied",
                          titleText: const SizedBox.shrink(),
                          messageText: const Text(
                            "Promo Applied",
                            style: TextStyle(color: Colors.white),
                          ),
                          snackPosition: SnackPosition.BOTTOM,
                          duration: const Duration(milliseconds: 800),
                          backgroundColor: Colors.black87,
                          margin: const EdgeInsets.all(10),
                          borderRadius: 16,
                        );
                      }
                    },
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: const BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_forward,
                        size: 16, // ✅ smaller arrow
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ================= TOTAL AMOUNT =================
          Obx(() {
            double total = 0;

            for (var product in controller.bagProducts) {
              total += (product.price.toInt() % 100);
            }

            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, // ✅ left-right alignment
              children: [
                const Text(
                  "Total amount:",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey, // optional softer label
                  ),
                ),
                Text(
                  "\$${total.toInt()}",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold, // ✅ bold
                    color: Colors.black, // ✅ black
                  ),
                ),
              ],
            );
          }),

          const SizedBox(height: 10),

          // ================= BUTTONS =================
          Row(
            children: [

              // APPLY (CHECKOUT)
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Get.to(() => PaymentPage());
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: const Text(
                      "CHECK OUT",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10,),
            ],
          ),
        ],
      ),
    );
  }

  // ================= QUANTITY BUTTON =================
  Widget buildQtyButton(String text) {
    return Container(
      width: 26,
      height: 26,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black26),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}