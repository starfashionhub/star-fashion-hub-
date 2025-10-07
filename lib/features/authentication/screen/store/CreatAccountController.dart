import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:try001/features/authentication/screen/store/loginController.dart';

class Creataccountcontroller extends GetxController {
  Future<bool> postdata(
    String firstname,
    String lastname,
    String email,
    String mobile,
    String Password,
  ) async {
    //  isLoading.value =true;

    final response = await http.post(
      Uri.parse(
        'https://starfashion.sathwarainfotech.com/api/register',
      ),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        "first_name": firstname,
        "last_name": lastname,
        "email": email,
        "phone": mobile,
        "password": Password,
        "submit": true,
      }),
    );

    // var data = jsonDecode(response.body.toString());

    if (response.statusCode == 201) {
      print("Success");
      return true;
          //isLoggedIn.value=true;
    }
    print(response.body);
    return false;
  }
}
