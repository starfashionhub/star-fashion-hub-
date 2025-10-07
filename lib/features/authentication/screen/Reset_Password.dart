import 'package:flutter/material.dart';
import 'package:try001/features/authentication/screen/Login.dart';

import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/sizes.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: EdgeInsets.only(
            top: Tsize.appBarHeight,
            left: Tsize.defaultSpace,
            bottom: Tsize.defaultSpace,
            right: Tsize.defaultSpace,
          ),
          child: Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image(
                    height: 150,
                    image: AssetImage(TImages.emailsent),
                  ),
                  Text(
                    "Password Reset Email Sent",
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: Tsize.sm),
                ],
              ),
              const SizedBox(height: Tsize.spaceBtwItems),
              Text("Don't worry! sometime people can forget too.enter your email and we will send you a password reset link.",style: Theme.of(context).textTheme.labelMedium,textAlign: TextAlign.center),
              const SizedBox(height: Tsize.spaceBtwItems),



              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => Login()));
                  },
                  child: const Text("Sign in"),
                ),
              ),
              const SizedBox(height: Tsize.spaceBtwItems),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => ResetPassword()));
                  },
                  child: const Text("Resend Email"),
                ),
              ),
              const SizedBox(height: Tsize.spaceBtwSections),
            ],
                  ),
                ),
              ),

          );



  }
}
