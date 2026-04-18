import '../home/main_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'payment_service.dart';
// import 'package:upi_india/upi_india.dart';
import 'package:upi_pay/upi_pay.dart';
import '../home/controller/home_controller.dart';


class PaymentPage extends StatelessWidget {
  PaymentPage({super.key});

  final PaymentService _paymentService = PaymentService();

  void startPayment(BuildContext context) async {
    final response = await _paymentService.makePayment(amount: 10.0);

    if (response == null) {
      Get.snackbar("Error", "Payment failed to start");
      return;
    }

    switch (response.status) {
      case UpiTransactionStatus.success:
        final controller = Get.find<HomeController>();
        controller.bagProducts.clear();

        Get.offAll(() => const Main());
        break;

      case UpiTransactionStatus.failure:
        Get.snackbar("Failed", "Payment Failed");
        break;

      case UpiTransactionStatus.submitted:
        Get.snackbar("Pending", "Payment Submitted");
        break;

      default:
        Get.snackbar("Cancelled", "Payment Cancelled");
    }
  }

  // AppBar
  PreferredSizeWidget buildAppBar() {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new), // "<"
        onPressed: () {
          Get.back();
        },
      ),
      centerTitle: true,
      title: const Text("Payment"),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      body: Center(
        child: ElevatedButton(
          onPressed: () => startPayment(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            padding: const EdgeInsets.symmetric(
              horizontal: 40,
              vertical: 15,
            ),
          ),
          child: const Text(
            "Pay ₹10",
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}