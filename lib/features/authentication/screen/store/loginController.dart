import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../../navigation_menu.dart';


class Logincontroller extends GetxController {

  var isLoggedIn = false.obs;

  Future<void> postdata(String mobile, String password) async {
    final response = await http.post(
      Uri.parse(
       "https://starfashion.sathwarainfotech.com/api/login",
      ),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({"phone": mobile, "password": password,"submit":true}),
    );
    if (response.statusCode == 200) {
      print("Success");
      isLoggedIn.value=true;
    }
  }
}
