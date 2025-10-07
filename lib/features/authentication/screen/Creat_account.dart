import 'package:flutter/material.dart';
import 'package:try001/features/authentication/screen/Login.dart';
import 'package:try001/features/authentication/screen/store/CreatAccountController.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/sizes.dart';
import 'package:get/get.dart';



class SignupScreen extends StatelessWidget {
   SignupScreen({super.key});

  TextEditingController firstnameController = TextEditingController();
  TextEditingController lastnameController = TextEditingController();
  TextEditingController mobilenumber = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  Creataccountcontroller creataccountcontroller = Get.put(Creataccountcontroller());

   @override
   Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(Tsize.defaultSpace),
          child: Column(
            children: [
              Text(
                "Let's create your account",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: Tsize.spaceBtwSections),

              Form(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: firstnameController,
                            expands: false,
                            decoration: const InputDecoration(
                              labelText: "First name",prefixIcon: Icon(Icons.man)
                            ),
                          ),
                        ),
                        const SizedBox(width: Tsize.spaceBtwInputFields),
                        Expanded(
                          child: TextFormField(
                            controller: lastnameController,
                            expands: false,
                            decoration: const InputDecoration(
                              labelText: "Last name",prefixIcon: Icon(Icons.man)
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: Tsize.spaceBtwInputFields),
                    TextFormField(
                      controller: email,
                      expands: false,
                      decoration: const InputDecoration(labelText: "Email id",prefixIcon: Icon(Icons.email)),
                    ),
                    const SizedBox(height: Tsize.spaceBtwInputFields),
                    TextFormField(
                      controller: mobilenumber,
                      expands: false,
                      decoration: const InputDecoration(labelText: "Phone No",prefixIcon: Icon(Icons.phone)),
                    ),
                    const SizedBox(height: Tsize.spaceBtwInputFields),
                    TextFormField(
                      controller: password,
                     obscureText: true,
                      decoration: const InputDecoration(
                        labelText: "Password",
                        prefixIcon: Icon(Icons.password),
                        suffixIcon: Icon(Icons.panorama_fish_eye_outlined),
                      ),
                      ),
                    const SizedBox(height: Tsize.spaceBtwInputFields),

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () async{
                          if (firstnameController.text.isEmpty ||
                              lastnameController.text.isEmpty ||
                              mobilenumber.text.isEmpty || email.text.isEmpty ||
                              password.text.isEmpty) {

                            Get.defaultDialog(
                              title:" Please input each field",
                              content: ElevatedButton(onPressed: (){
                                Get.back();
                              }, child: Text("Ok"))

                            );

                          }
                          else {
                           bool result = await creataccountcontroller.postdata(firstnameController.text,lastnameController.text, email.text, mobilenumber.text, password.text);

                           if(result){
                             Navigator.of(context).push(MaterialPageRoute(
                                 builder: (context) => Login()));

                           }
                          }
                        },
                        child: const Text("Create Account"),
                      ),
                    ),
                    const SizedBox(height: Tsize.spaceBtwSections),


                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Divider(
                      color:
                      Theme.of(context).brightness == Brightness.dark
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
                      color:
                      Theme.of(context).brightness == Brightness.dark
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
