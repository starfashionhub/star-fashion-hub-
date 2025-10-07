import 'package:flutter/material.dart';
import 'package:try001/features/authentication/screen/Reset_Password.dart';
import 'package:try001/utils/constants/sizes.dart';
import 'package:get/get.dart';
import '../controllers/forgotPasswordcontroller.dart';

class Forgot_passwordScreen extends StatelessWidget {
   Forgot_passwordScreen({super.key});

  final ForgotPasswordController controller = Get.put(ForgotPasswordController());
  final TextEditingController emailController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
        body: Padding(
            padding: const EdgeInsets.all(Tsize.defaultSpace),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Forgot Password?",style: Theme.of(context).textTheme.headlineMedium,textAlign: TextAlign.center),
                const SizedBox(height: Tsize.spaceBtwItems),
                Text("Don't worry! sometime people can forget too.enter your email and we will send you a password reset link.",style: Theme.of(context).textTheme.labelMedium,textAlign: TextAlign.center),
                const SizedBox(height: Tsize.spaceBtwItems),
                TextFormField(
                  expands: false,
                  decoration: const InputDecoration(labelText: "Email id",prefixIcon: Icon(Icons.email)),
                ),
                const SizedBox(height: Tsize.spaceBtwInputFields),
                SizedBox(
                  width: double.infinity,
                  child: Obx(() => ElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : () => controller.sendResetLink(emailController.text.trim()),
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text("Continue"),
                  )),
                ),
                const SizedBox(height: Tsize.spaceBtwItems),
              ],
            ),
        ),
    );
  }
}

