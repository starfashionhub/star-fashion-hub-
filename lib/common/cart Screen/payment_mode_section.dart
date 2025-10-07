import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/features/authentication/controllers/payment_controller.dart';

class PaymentModeSection extends StatelessWidget {
  PaymentModeSection({super.key});

  /// Controller instance (already put in main.dart)
  final PaymentController controller = Get.find<PaymentController>();

  void _showPaymentOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return SafeArea(
          child: Container(
            width: double.infinity,            // important
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.5, // half screen
            ),
            child: Obx(() => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.money),
                  title: const Text("Cash on Delivery"),
                  trailing: controller.getPayment == "COD"
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : const Icon(Icons.circle_outlined),
                  onTap: () {
                    controller.setPayment("COD");
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.credit_card),
                  title: const Text("Visa"),
                  trailing: controller.getPayment == "Visa"
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : const Icon(Icons.circle_outlined),
                  onTap: () {
                    controller.setPayment("Visa");
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.payment),
                  title: const Text("Google Pay"),
                  trailing: controller.getPayment == "Google Pay"
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : const Icon(Icons.circle_outlined),
                  onTap: () {
                    controller.setPayment("Google Pay");
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(height: 10),
              ],
            )),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Payment Method: ${controller.getPayment}",
          style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold),
        ),
        TextButton(
          onPressed: () => _showPaymentOptions(context),
          child: const Text("Change"),
        ),
      ],
    ));
  }
}
