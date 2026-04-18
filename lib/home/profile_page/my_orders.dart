// import 'package:flutter/material.dart';
// import 'package:get/get.dart';


// class MyOrdersPage extends StatelessWidget {
//   MyOrdersPage({super.key});

//   final selectedTab = 0.obs; // 0 = Delivered, 1 = Processing, 2 = Cancelled

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           children: [
//             buildTopSection(),

//             const SizedBox(height: 10),

//             buildTabs(),
//           ],
//         ),
//       ),
//     );
//   }

//   // ================= HEADER =================
//   Widget buildTopSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [

//         // ================= TOP ROW =================
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [

//             // 🔥 Wrap ONLY this in left padding = 0
//             IconButton(
//               padding: EdgeInsets.zero,
//               constraints: const BoxConstraints(),
//               icon: const Icon(Icons.arrow_back_ios_new),
//               onPressed: () {
//                 Get.back();
//               },
//             ),

//             // Right side search (keep spacing)
//             Padding(
//               padding: const EdgeInsets.only(right: 12),
//               child: IconButton(
//                 icon: const Icon(Icons.search),
//                 onPressed: () {},
//               ),
//             ),
//           ],
//         ),

//         const SizedBox(height: 10),

//         // ================= TITLE =================
//         const Padding(
//           padding: EdgeInsets.only(left: 12), // ✅ only title has left padding
//           child: Text(
//             "My Orders",
//             style: TextStyle(
//               fontSize: 28,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   // ================= TABS =================
//   Widget buildTabs() {
//     final tabs = ["Delivered", "Processing", "Cancelled"];

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 10),
//       child: Obx(() {
//         return Row(
//           children: List.generate(tabs.length, (index) {
//             final isSelected = selectedTab.value == index;

//             return Expanded(
//               child: GestureDetector(
//                 onTap: () {
//                   selectedTab.value = index;
//                 },
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(vertical: 10),
//                   alignment: Alignment.center,
//                   decoration: isSelected
//                       ? BoxDecoration(
//                           color: Colors.black, // ✅ selected = black
//                           borderRadius: BorderRadius.circular(30),
//                         )
//                       : null, // ✅ no background for others

//                   child: Text(
//                     tabs[index],
//                     style: TextStyle(
//                       color: isSelected ? Colors.white : Colors.black,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           }),
//         );
//       }),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:math'; // ✅ NEW


class MyOrdersPage extends StatelessWidget {
  MyOrdersPage({super.key});

  final selectedTab = 0.obs; // 0 = Delivered, 1 = Processing, 2 = Cancelled

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            buildTopSection(),

            const SizedBox(height: 10),

            buildTabs(),

            const SizedBox(height: 10), // ✅ NEW

            buildOrdersList(), // ✅ NEW
          ],
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget buildTopSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // ================= TOP ROW =================
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: const Icon(Icons.arrow_back_ios_new),
              onPressed: () {
                Get.back();
              },
            ),

            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: IconButton(
                icon: const Icon(Icons.search),
                onPressed: () {},
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        const Padding(
          padding: EdgeInsets.only(left: 12),
          child: Text(
            "My Orders",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  // ================= TABS =================
  Widget buildTabs() {
    final tabs = ["Delivered", "Processing", "Cancelled"];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Obx(() {
        return Row(
          children: List.generate(tabs.length, (index) {
            final isSelected = selectedTab.value == index;

            return Expanded(
              child: GestureDetector(
                onTap: () {
                  selectedTab.value = index;
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  alignment: Alignment.center,
                  decoration: isSelected
                      ? BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(30),
                        )
                      : null,

                  child: Text(
                    tabs[index],
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            );
          }),
        );
      }),
    );
  }

  // ================= ORDERS LIST =================
  Widget buildOrdersList() { // ✅ NEW
    return Expanded(
      child: Obx(() {
        final selected = selectedTab.value;

        String status;
        if (selected == 0) {
          status = "Delivered";
        } else if (selected == 1) {
          status = "Processing";
        } else {
          status = "Cancelled";
        }

        return ListView.builder(
          itemCount: 6,
          itemBuilder: (context, index) {
            return buildOrderCard(index: index, status: status);
          },
        );
      }),
    );
  }

  // ================= ORDER CARD =================
  Widget buildOrderCard({required int index, required String status}) { // ✅ NEW
    final random = Random();

    final orderNo = (10000000 + random.nextInt(90000000)).toString();

    const chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    String tracking = List.generate(
      12,
      (index) => chars[random.nextInt(chars.length)],
    ).join();

    final quantity = 1 + random.nextInt(4);
    final amount = 20 + random.nextInt(131);

    final date = DateTime.now().subtract(Duration(days: index));
    final formattedDate = "${date.day}/${date.month}/${date.year}";

    Color statusColor;
    switch (status) {
      case "Delivered":
        statusColor = Colors.green;
        break;
      case "Processing":
        statusColor = Colors.orange;
        break;
      default:
        statusColor = Colors.red;
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      padding: const EdgeInsets.all(14),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // TOP
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(
                      text: "Order No: ",
                      style: TextStyle(color: Colors.grey), // ✅ only this grey
                    ),
                    TextSpan(
                      text: orderNo,
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              Text(
                formattedDate,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // TRACKING
          Text.rich(
            TextSpan(
              children: [
                const TextSpan(
                  text: ("Tracking number: "),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),

                TextSpan(
                  text: (tracking),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black,
                  ),
                ),
              ]
            ),
          ),

          const SizedBox(height: 8),

          // QUANTITY + AMOUNT
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(
                      text: ("Quantity: "),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),

                    TextSpan(
                      text: quantity.toString(),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                      ),
                    ),
                  ]
                ),
              ),
              
              
              Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(
                      text: ("Total Amount: "),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),

                    TextSpan(
                      text: ("\$${amount.toString()}"),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                      ),
                    ),
                  ]
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // BUTTON + STATUS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "Details",
                  style: TextStyle(color: Colors.black),
                ),
              ),

              Text(
                status,
                style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}