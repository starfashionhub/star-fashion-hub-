import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/common/cart%20Screen/billing_screen.dart';
import 'package:try001/common/cart%20Screen/cart_screen.dart';
import 'package:try001/common/cart%20Screen/payment_mode_section.dart';
import 'package:try001/common/cart%20Screen/success%20screen.dart';
import 'package:try001/common/widgets/product_cards/rounded_container.dart';
import 'package:try001/features/authentication/controllers/order_controller.dart';
import 'package:try001/navigation_menu.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

import '../../utils/constants/colors.dart';
import '../../utils/constants/image_strings.dart';
import '../../utils/constants/sizes.dart';
import '../widgets/appbarforhomescreen.dart';
import 'billing_address_section.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final orderCtrl = Get.find<OrderController>(); // ✅ Same instance
  //late Razorpay _razorpay;

  // @override
  // void initState() {
  //   super.initState();
  //   _razorpay = Razorpay();
  //
  //   _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
  //   _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
  //   _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  // }
  //
  // void _handlePaymentSuccess(PaymentSuccessResponse response) {
  //   // ✅ Payment successful
  //   debugPrint("Payment Success: ${response.paymentId}");
  // }
  //
  // void _handlePaymentError(PaymentFailureResponse response) {
  //   // ❌ Payment failed
  //   debugPrint("Payment Error: ${response.message}");
  // }
  //
  // void _handleExternalWallet(ExternalWalletResponse response) {
  //   // 🔗 External wallet selected
  //   debugPrint("External Wallet: ${response.walletName}");
  // }
  //
  // @override
  // void dispose() {
  //  // _razorpay.clear(); // Removes all listeners
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Sfhappbar(
        showBackArrow: true,
        title: Text(
          "Order Review",
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(Tsize.defaultSpace),
          child: Column(
            children: [
              const CartScreen(showAddRemoveButtons: false),
              const SizedBox(height: Tsize.spaceBtwSections),
              TRoundedContainer(
                showBorder: true,
                padding: const EdgeInsets.all(Tsize.md),
                backgroundColor:
                Theme.of(context).brightness == Brightness.dark
                    ? Tcolors.black
                    : Tcolors.white,
                child: Column(
                  children: [
                    const BillingScreen(),
                    const SizedBox(height: Tsize.spaceBtwSections),
                    const Divider(),
                    const SizedBox(height: Tsize.spaceBtwItems),
                    PaymentModeSection(),
                    const SizedBox(height: Tsize.spaceBtwItems),
                    const BillingAddressSection(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(Tsize.defaultSpace),
        child: ElevatedButton(
          onPressed: () {
            // var options = {
            //   'key': '<YOUR_KEY_HERE>',
            //   'amount': 450 * 100,
            //   'name': 'Star fashion hub',
            //   'description': 'Pakistani suits',
            //   'prefill': {
            //     'contact': '6359646511',
            //     'email': 'test@razorpay.com'
            //   }
            // };
            //_razorpay.open(options);
          },
          child: const Text("Check Out >>"),
        ),
      ),
    );
  }
}
