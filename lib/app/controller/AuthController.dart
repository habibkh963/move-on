import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:moveon/view/Home/Screens/HomePage.dart';

import 'USerController.dart';

class AuthController extends GetxController {
  static AuthController instance = Get.find();
  // late Rx<User?> _user;
  bool loading = false;
  String? _token;
  DateTime? _expiryDate;
  String? _userId;

  Timer? _authTimer;

  bool get isAuth {
    return token != null;
  }

  navigate() {
    isAuth
        ? {Get.put(UserController()), UserController.instance.assignUser()}
        : null;
  }

  Future<void> addUser({Map<String, dynamic>? newUser}) async {
    var body = jsonEncode(newUser);

    var response = await http.post(Uri.parse(''), body: body);

    if (response.statusCode == 200) {
      var results = jsonDecode(response.body);
    } else {
      throw Exception();
    }
  }

  String? get token {
    if (_expiryDate != null &&
        _expiryDate!.isAfter(DateTime.now()) &&
        _token != null) {
      return _token;
    }
    return null;
  }

  String? get userId {
    return _userId;
  }

  void logupdate() {
    loading = !loading;
    update();
  }

  // User? get user => auth.currentUser;
  // FirebaseAuth auth = FirebaseAuth.instance;
  bool sighnUp = false;
  void changToSignUp() {
    sighnUp = !sighnUp;
    update();
  }

  Future<void> register(
      {required String email, required String password}) async {
    const url = "";
    try {
      final response = await http.post(Uri.parse(url),
          body: json.encode({
            'email': email,
            'password': password,
            'returnSecureToken': true
          }));
      final responseData = json.decode(response.body);
      if (responseData['error'] != null) {
        throw HttpException(responseData['error']['message']);
      }

      _token = responseData['idToken'];
      _userId = responseData['localId'];

      print(_userId);
      _expiryDate = DateTime.now().add(Duration(
        seconds: int.parse(
          responseData['expiresIn'],
        ),
      ));
    } catch (e) {
      Get.snackbar("Try Again", "Sign Up failed", backgroundColor: Colors.red);

      print(e);
    }
  }

  Future<void> login({required String email, required String password}) async {
    const url = "";

    try {
      final response = await http.post(Uri.parse(url),
          body: json.encode({
            'email': email,
            'password': password,
            'returnSecureToken': true
          }));
      final responseData = json.decode(response.body);
      // if (responseData['error'] != null) {
      //   if (responseData['error']['message']
      //       .toString()
      //       .contains("EMAIL_NOT_FOUND")) {
      //     Get.snackbar("EMAIL NOT FOUND", "Sorry");
      //   }
      //   if (responseData['error']['message']
      //       .toString()
      //       .contains("INVALID_PASSWORD")) {
      //     Get.snackbar("INVALID PASSWORD", "Sorry");
      //   }
      //   if (responseData['error']['message']
      //       .toString()
      //       .contains("USER_DISABLED")) {
      //     Get.snackbar("USER DISABLED", "Sorry");
      //   }
      // }

      _token = responseData['idToken'];
      _userId = responseData['localId'];
      print('ssssssssssss');
      print(_userId);
      _expiryDate = DateTime.now().add(Duration(
        seconds: int.parse(
          responseData['expiresIn'],
        ),
      ));
    } catch (e) {}
  }
}
