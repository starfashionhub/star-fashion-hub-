import 'package:get/get.dart';

class PaymentController extends GetxController {
  /// Reactive variable (RxString)
  var selectedPayment = "Google Pay".obs;

  /// Update payment method
  void setPayment(String payment) {
    selectedPayment.value = payment;
  }

  /// GET method to fetch current selected payment
  String get getPayment => selectedPayment.value;
}
