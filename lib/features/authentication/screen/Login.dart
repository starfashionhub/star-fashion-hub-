import 'package:flutter/material.dart';
import 'package:try001/features/authentication/screen/Creat_account.dart';
import 'package:try001/features/authentication/screen/store/loginController.dart';
import 'package:try001/navigation_menu.dart';
import 'package:try001/utils/constants/colors.dart';
import 'package:try001/utils/constants/image_strings.dart';
import 'package:try001/utils/constants/sizes.dart';

import 'Forgot_password.dart';
import 'package:get/get.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController mobileController =
  TextEditingController(text: "6359646511");
  TextEditingController passwordController =
  TextEditingController(text: "123456789");

  Logincontroller logincontroller = Get.put(Logincontroller());

  bool _obscurePassword = true; // 👈 for show/hide password

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            top: Tsize.appBarHeight,
            left: Tsize.defaultSpace,
            bottom: Tsize.defaultSpace,
            right: Tsize.defaultSpace,
          ),
          child: Column(
            children: [
              // 🔹 Logo & Heading
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image(
                    height: 150,
                    image: AssetImage(
                      Theme.of(context).brightness == Brightness.dark
                          ? TImages.lightAppLogo
                          : TImages.darkAppLogo,
                    ),
                  ),
                  Text(
                    "Welcome back!",
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: Tsize.sm),
                ],
              ),

              // 🔹 Form
              Form(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: Tsize.spaceBtwSections,
                  ),
                  child: Column(
                    children: [
                      TextField(
                        controller: mobileController,
                        decoration: const InputDecoration(
                          labelText: 'Mobile Number',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.phone),
                        ),
                      ),
                      const SizedBox(height: Tsize.spaceBtwInputFields),
                      TextField(
                        controller: passwordController,
                        obscureText: _obscurePassword, // 👈 apply here
                        decoration: InputDecoration(
                          labelText: 'Password',
                          border: const OutlineInputBorder(),
                          prefixIcon: const Icon(Icons.lock),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: Tsize.spaceBtwInputFields / 2),

                      // 🔹 Remember Me + Forgot Password
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Checkbox(value: true, onChanged: (value) {}),
                              const Text("Remember Me"),
                            ],
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) =>
                                      Forgot_passwordScreen()));
                            },
                            child: const Text("Forgot Password?"),
                          ),
                        ],
                      ),

                      const SizedBox(height: Tsize.spaceBtwSections),

                      // 🔹 Sign In Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () async {
                            String mobile = mobileController.text;
                            String password = passwordController.text;

                            if (mobile.isEmpty || password.isEmpty) {
                              Get.defaultDialog(
                                  title: "Enter both  Fields",
                                  content: Column(
                                    children: [
                                      ElevatedButton(
                                          onPressed: () {
                                            Get.back();
                                          },
                                          child: const Text("Ok"))
                                    ],
                                  ));
                            } else {
                              await logincontroller.postdata(
                                  mobileController.text,
                                  passwordController.text);
                              if (logincontroller.isLoggedIn.value == true) {
                                Get.off(NavigationMenu());
                              }
                            }
                          },
                          child: const Text("Sign in"),
                        ),
                      ),
                      const SizedBox(height: Tsize.spaceBtwItems),

                      // 🔹 Create Account
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => SignupScreen()));
                          },
                          child: const Text("Create Account"),
                        ),
                      ),
                      const SizedBox(height: Tsize.spaceBtwSections),
                    ],
                  ),
                ),
              ),

              // 🔹 Divider with text
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Divider(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Tcolors.darkgrey
                          : Tcolors.grey,
                      thickness: 0.5,
                      indent: 60,
                      endIndent: 5,
                    ),
                  ),
                  Text(
                    "or sign in with",
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  Flexible(
                    child: Divider(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Tcolors.darkgrey
                          : Tcolors.grey,
                      thickness: 0.5,
                      indent: 5,
                      endIndent: 60,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: Tsize.spaceBtwSections),

              // 🔹 Social login
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Tcolors.grey),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: const Image(
                        width: Tsize.fontSizeMd,
                        height: Tsize.iconMd,
                        image: AssetImage(TImages.google),
                      ),
                    ),
                  ),
                  const SizedBox(width: Tsize.spaceBtwItems),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Tcolors.grey),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: const Image(
                        width: Tsize.fontSizeMd,
                        height: Tsize.iconMd,
                        image: AssetImage(TImages.whatsapp),
                      ),
                    ),
                  ),
                  const SizedBox(width: Tsize.spaceBtwItems),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
