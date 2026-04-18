import 'package:upi_pay/upi_pay.dart';

class PaymentService {
  final UpiPay _upiPay = UpiPay();

  Future<UpiTransactionResponse?> makePayment({
    required double amount,
  }) async {
    try {
      final apps = await _upiPay.getInstalledUpiApplications();

      if (apps.isEmpty) {
        print("No UPI apps found");
        return null;
      }

      final app = apps.first;

      final response = await _upiPay.initiateTransaction(
        amount: amount.toString(),
        app: app.upiApplication,
        receiverName: "BuyKaro",
        receiverUpiAddress: "yourupi@upi",
        transactionRef: "TXN123456",
        transactionNote: "Shopping Payment",
      );

      return response;

    } catch (e) {
      print("Payment Error: $e");
      return null;
    }
  }
}