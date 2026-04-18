import 'package:flutter/material.dart';
import 'package:get/get.dart';


class BrandPage extends StatelessWidget {
  BrandPage({super.key});

  final searchText = ''.obs;
  final selectedBrands = <String>[].obs;

  // ============= End buttons ===========
Widget buildActionButtons() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 0, 10, 12), // ✅ tighter + cleaner

      child: Row(
        children: [

          // ================= DISCARD =================
          Expanded(
            child: GestureDetector(
              onTap: () {
                Get.back(); // or reset logic later
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(color: Colors.black12),
                ),
                child: const Text(
                  "Discard",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),


          const SizedBox(width: 10),

          // ================= APPLY =================
          Expanded(
            child: GestureDetector(
              onTap: () {
                Get.back(); // later apply filters
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: const Text(
                  "Apply",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brands = [
      "Nike",
      "Adidas",
      "Puma",
      "Reebok",
      "Zara",
      "H&M",
      "Levis",
      "Gucci",
      "Under Armour",
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Get.back(),
        ),
        centerTitle: true,
        title: const Text("Brand"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // ================= SEARCH =================
            TextField(
              onChanged: (value) {
                searchText.value = value;
              },
              decoration: InputDecoration(
                hintText: "Search",
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: Colors.white, // ✅ soft background
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: const BorderSide(color: Colors.black26), // ✅ default border
                ),

                enabledBorder: OutlineInputBorder( // ✅ when not focused
                  borderRadius: BorderRadius.circular(25),
                  borderSide: const BorderSide(color: Colors.black26),
                ),

                focusedBorder: OutlineInputBorder( // ✅ when focused
                  borderRadius: BorderRadius.circular(25),
                  borderSide: const BorderSide(color: Colors.red), // 🔴 highlight on focus
                ),
              ),
            ),

            const SizedBox(height: 10),

            // ================= BRAND LIST =================
            Expanded(
              child: Obx(() {
                final filtered = brands.where((brand) {
                  return brand
                      .toLowerCase()
                      .contains(searchText.value.toLowerCase());
                }).toList();

                return ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final brand = filtered[index];

                    return Obx(() { // ✅ moved here
                      final isSelected = selectedBrands.contains(brand);

                      return GestureDetector(
                        onTap: () {
                          if (isSelected) {
                            selectedBrands.remove(brand);
                          } else {
                            selectedBrands.add(brand);
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [

                              // Brand name
                              Text(
                                brand,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: isSelected ? Colors.red : Colors.grey, // ✅ FIXED
                                  fontWeight: FontWeight.w500,
                                ),
                              ),

                              // Selection box
                              Container(
                                width: 18,
                                height: 18,
                                decoration: BoxDecoration(
                                  color: isSelected ? Colors.red : Colors.white, // ✅ FIXED
                                  borderRadius: BorderRadius.circular(3),
                                  border: Border.all(color: Colors.black26),
                                ),
                                child: isSelected
                                    ? const Icon(
                                        Icons.check,
                                        size: 14,
                                        color: Colors.white,
                                      )
                                    : null,
                              ),
                            ],
                          ),
                        ),
                      );
                    });
                  },
                );
              }),
            ),

            buildActionButtons(),
          ],
        ),
      ),
    );
  }
}