import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './brand_page.dart';


class FilterPage extends StatelessWidget {
  FilterPage({super.key});

  final selectedCategoryIndexes = <int>[].obs; // ✅ REQUIRED

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(), // ✅ CALL FUNCTION
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            buildPriceRange(), 

            const SizedBox(height: 20),

            buildColors(), 

            const SizedBox(height: 20),
            
            buildSizes(), 

            const SizedBox(height: 20,),

            buildCategory(),

            const SizedBox(height: 20,),

            buildBrandSection(),

            const SizedBox(height: 25,),

            buildActionButtons(),
          ],
        ),
      ),
    );
  }

  // ================= APP BAR =================
  PreferredSizeWidget buildAppBar() {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new), // "<"
        onPressed: () {
          Get.back();
        },
      ),
      centerTitle: true,
      title: const Text("Filters"),
    );
  }

  // ================= PRICE RANGE =================
  Widget buildPriceRange() {
    var range = const RangeValues(0, 200).obs;

    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Price range",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

        const SizedBox(height: 8),

        // ✅ RANGE TEXT ($0 - $200)
        Obx(
          () => Padding( // ✅ ADDED
            padding: const EdgeInsets.symmetric(horizontal: 18), // 👈 adjust this value
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("\$${range.value.start.round()}"),
                Text("\$${range.value.end.round()}"),
              ],
            ),
          ),
        ),

        // ✅ SLIDER THEME
        Obx(
          () => SliderTheme(
            data: SliderTheme.of(Get.context!).copyWith(
              activeTrackColor: Colors.red, // ✅ between circles
              inactiveTrackColor: Colors.grey, // ✅ outside range
              thumbColor: Colors.red, // ✅ circles
              overlayColor: Colors.red.withOpacity(0.2),

              rangeTrackShape: const RoundedRectRangeSliderTrackShape(),
              rangeThumbShape: const RoundRangeSliderThumbShape(
                enabledThumbRadius: 8,
              ),
            ),
            child: RangeSlider(
              values: range.value,
              min: 0,
              max: 200,
              onChanged: (values) {
                range.value = values;
              },
            ),
          ),
        ),

        buildBottomShadow(),
      ],
    );
  }

  // ================= COLORS =================
  Widget buildColors() {
    final colors = [
      Colors.black,
      Colors.grey[300],
      Colors.cyan[200],
      Colors.purple[200],
      Colors.green[300],
      Colors.brown[200],
    ];

    RxInt selectedIndex = (-1).obs;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Colors",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Obx(
          () => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(colors.length, (index) {
              return GestureDetector(
                onTap: () {
                  selectedIndex.value = index;
                },
                child: Transform.translate(
                  offset: const Offset(0, -4), // ✅ MOVE UP
                  child: Container(
                    width: 35,
                    height: 35,
                    decoration: BoxDecoration(
                      color: colors[index],
                      shape: BoxShape.circle,
                      border: selectedIndex.value == index
                          ? Border.all(color: Colors.red, width: 2)
                          : null,
                    ),
                  ),
                ),
              );
            }),
          ),
        ),

        buildBottomShadow(),
      ],
    );
  }

  // ================= SIZES =================
  Widget buildSizes() {
    final sizes = ["XS", "S", "M", "L", "XL"];
    var selectedIndexes = <int>[].obs; // ✅ MULTI SELECT

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Sizes",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Obx(
          () => Wrap(
            spacing: 10,
            children: List.generate(sizes.length, (index) {
              final isSelected = selectedIndexes.contains(index);

              return GestureDetector(
                onTap: () {
                  if (selectedIndexes.contains(index)) {
                    selectedIndexes.remove(index); // ✅ DESELECT
                  } else {
                    selectedIndexes.add(index); // ✅ SELECT
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.red : Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 4),
                    ],
                  ),
                  child: Text(
                    sizes[index],
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              );
            }),
          ),
        ),

        buildBottomShadow(),
      ],
    );
  }

  // =============== Category =================
  Widget buildCategory() {
    final categories = ["All", "Women", "Men", "Boys", "Girls"];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Category",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 2.5,
          ),
          itemBuilder: (context, index) {
            return Obx(() { // ✅ MOVED HERE
              final isSelected =
                  selectedCategoryIndexes.contains(index);

              return GestureDetector(
                onTap: () {
                  if (isSelected) {
                    selectedCategoryIndexes.remove(index);
                  } else {
                    selectedCategoryIndexes.add(index);
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.red : Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 4),
                    ],
                  ),
                  child: Text(
                    categories[index],
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              );
            });
          },
        ),

        buildBottomShadow(),
      ],
    );
  }

  // ============== Brand Selection =============
  Widget buildBrandSection() {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            Get.to(() => BrandPage()); // ✅ NAVIGATE
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Brand",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Icon(Icons.arrow_forward_ios, size: 16), // ">"
            ],
          ),
        ),

        const SizedBox(height: 8,),

        buildBottomShadow(),
      ],
    );
  }

  // ============== End buttons ================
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

  // Bottom shadow
  Widget buildBottomShadow() { // ✅ NEW FUNCTION
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      height: 1,
      width: double.infinity,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.40),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
    );
  }
}
