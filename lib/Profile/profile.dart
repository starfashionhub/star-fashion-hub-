import 'package:flutter/material.dart';
import 'package:try001/common/text/Section_heading.dart';
import 'package:try001/common/widgets/images/t_circuler_image.dart';
import 'package:try001/utils/constants/sizes.dart';

import '../common/widgets/appbarforhomescreen.dart';
import '../utils/constants/image_strings.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Sfhappbar(showBackArrow: true, title: Text("Profile")),

      ///-body
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(Tsize.defaultSpace),
          child: Column(
            children: [
              ///profile Picture
              Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      children: [
                        TCirculerImage(
                          image: TImages.onBoardingImage1,
                          width: 80,
                          height: 80,
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text("change Profile Picture"),
                        ),
                      ],
                    ),
                  ),

                  ///-- details
                  const SizedBox(height: Tsize.spaceBtwItems / 2),
                  const Divider(),
                  const SizedBox(height: Tsize.spaceBtwItems),
                  const TsectionHeading(
                    title: "Profile Information",
                    showActionButton: false,
                  ),
                  const SizedBox(height: Tsize.spaceBtwItems),

                  TProfileMenu(
                    title: "Name",
                    value: "Star Fashion hub",
                    onPressed: () {},
                  ),
                  TProfileMenu(
                    title: "User Name",
                    value: "Star Fashion hub",
                    onPressed: () {},
                  ),

                  const SizedBox(height: Tsize.spaceBtwItems),
                  const Divider(),
                  const SizedBox(height: Tsize.spaceBtwItems),

                  const TsectionHeading(
                    title: "Personal Information",
                    showActionButton: false,
                  ),
                  const SizedBox(height: Tsize.spaceBtwItems),

                  TProfileMenu(
                    title: "User Id",
                    value: "001",
                    onPressed: () {},
                  ),
                  TProfileMenu(
                    title: "E-mail",
                    value: "coding_with_t",
                    onPressed: () {},
                  ),
                  TProfileMenu(
                    title: "Phone Number",
                    value: "+91 6359646511",
                    onPressed: () {},
                  ),
                  TProfileMenu(
                    title: "Gender",
                    value: "Male",
                    onPressed: () {},
                  ),
                  TProfileMenu(
                    title: "Date of Birth",
                    value: "02 -02 - 1997",
                    onPressed: () {},
                  ),
                  const Divider(),
                  const SizedBox(height: Tsize.spaceBtwItems),

                  Center(
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Close Account",
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TProfileMenu extends StatelessWidget {
  const TProfileMenu({
    super.key,
    this.icon = Icons.arrow_right,
    required this.onPressed,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String title, value;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: Tsize.spaceBtwItems / 1.5,
        ),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodySmall,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(
              flex: 5,
              child: Text(
                value,
                style: Theme.of(context).textTheme.bodySmall,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(child: Icon(icon, size: 18)),
          ],
        ),
      ),
    );
  }
}
