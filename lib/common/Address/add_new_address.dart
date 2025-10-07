import 'package:flutter/material.dart';
import 'package:try001/utils/constants/sizes.dart';

import '../../utils/constants/sizes.dart';
import '../widgets/appbarforhomescreen.dart';

class UserNewAddress extends StatelessWidget {
  const UserNewAddress({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Sfhappbar(showBackArrow: true, title: Text("Add new Address")),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(Tsize.defaultSpace),
          child: Form(
            child: Column(
              children: [
                TextFormField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.man),
                    labelText: "Name",
                  ),
                ),
                const SizedBox(height: Tsize.spaceBtwInputFields),
                TextFormField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.mobile_friendly),
                    labelText: "Phone number",
                  ),
                ),
                const SizedBox(height: Tsize.spaceBtwInputFields),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.streetview),
                          labelText: "Street",
                        ),
                      ),
                    ),
                    const SizedBox(width: Tsize.spaceBtwInputFields),
                    Expanded(
                      child: TextFormField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.code),
                          labelText: "Postal Code",
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Tsize.spaceBtwInputFields),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.location_city),
                          labelText: "Street",
                        ),
                      ),
                    ),
                    const SizedBox(width: Tsize.spaceBtwInputFields),
                    Expanded(
                      child: TextFormField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.local_activity),
                          labelText: "Postal Code",
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Tsize.spaceBtwInputFields),
                TextFormField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.circle),
                    labelText: "Country",
                  ),
                ),
                const SizedBox(height: Tsize.defaultSpace),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(onPressed: () {}, child: Text("Save")),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
