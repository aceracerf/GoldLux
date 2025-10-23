import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:goldlux/utils/app_textstyles.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LoginController extends GetxController {
  var username = ''.obs;
  var password = ''.obs;
  var isLoading = false.obs;

  Future<void> login() async {
    if (username.isEmpty || password.isEmpty) {
      Get.defaultDialog(
        title: "เข้าสู่ระบบล้มเหลว",
        titleStyle: AppTextStyles.bodyBold().copyWith(color: Colors.white),
        backgroundColor: Color(0xFF555555),
        contentPadding: EdgeInsets.all(16),
        barrierDismissible: false,
        radius: 8,
        content: Column(
          children: [
            Text(
              'กรุณากรอก username และ password ก่อน',
              style: AppTextStyles.semi().copyWith(color: Colors.white),
            ),
            SizedBox(height: 16),
            PreferredSize(
              preferredSize: const Size.fromHeight(1.0),
              child: Container(
                height: 1.0,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xffF9F295),
                      Color(0xffE0AA3E),
                      Color(0xffFAF398),
                      Color(0xffE8AF55),
                    ],
                    stops: [0.0, 0.23, 0.72, 1.00],
                  ),
                ),
              ),
            ),
          ],
        ),
        textConfirm: "โอเค",
        confirmTextColor: Colors.white,
        onConfirm: () => Get.back(),
      );

      return;
    }

    try {
      isLoading(true);

      var url = Uri.parse("https://fakestoreapi.com/auth/login");
      var response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          "username": username.value,
          "password": password.value,
        }),
      );

      print("Status code: ${response.statusCode}");
      print("Body: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = json.decode(response.body);
        if (data["token"] != null) {
          Get.offAllNamed('/home');
        } else {
          Get.defaultDialog(
            title: "เข้าสู่ระบบล้มเหลว",
            titleStyle: AppTextStyles.bodyBold().copyWith(color: Colors.white),
            backgroundColor: Color(0xFF555555),
            contentPadding: EdgeInsets.all(16),
            barrierDismissible: false,
            radius: 8,
            content: Column(
              children: [
                Text(
                  'ไม่มี token ใน response',
                  style: AppTextStyles.semi().copyWith(color: Colors.white),
                ),
                SizedBox(height: 16),
                PreferredSize(
                  preferredSize: const Size.fromHeight(1.0),
                  child: Container(
                    height: 1.0,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xffF9F295),
                          Color(0xffE0AA3E),
                          Color(0xffFAF398),
                          Color(0xffE8AF55),
                        ],
                        stops: [0.0, 0.23, 0.72, 1.00],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            textConfirm: "โอเค",
            confirmTextColor: Colors.white,
            onConfirm: () => Get.back(),
          );
        }
      } else if (response.statusCode == 401) {
        Get.defaultDialog(
          title: "เข้าสู่ระบบล้มเหลว",
          titleStyle: AppTextStyles.bodyBold().copyWith(color: Colors.white),
          backgroundColor: Color(0xFF555555),
          contentPadding: EdgeInsets.all(16),
          barrierDismissible: false,
          radius: 8,
          content: Column(
            children: [
              Text(
                'ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง',
                style: AppTextStyles.semi().copyWith(color: Colors.white),
              ),
              SizedBox(height: 16),
              PreferredSize(
                preferredSize: const Size.fromHeight(1.0),
                child: Container(
                  height: 1.0,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xffF9F295),
                        Color(0xffE0AA3E),
                        Color(0xffFAF398),
                        Color(0xffE8AF55),
                      ],
                      stops: [0.0, 0.23, 0.72, 1.00],
                    ),
                  ),
                ),
              ),
            ],
          ),
          textConfirm: "โอเค",
          confirmTextColor: Colors.white,
          onConfirm: () => Get.back(),
        );
      } else {
        Get.defaultDialog(
          title: "เข้าสู่ระบบล้มเหลว",
          titleStyle: AppTextStyles.bodyBold().copyWith(color: Colors.white),
          backgroundColor: Color(0xFF555555),
          contentPadding: EdgeInsets.all(16),
          barrierDismissible: false,
          radius: 8,
          content: Column(
            children: [
              Text(
                'API error: ${response.statusCode}',
                style: AppTextStyles.semi().copyWith(color: Colors.white),
              ),
              SizedBox(height: 16),
              PreferredSize(
                preferredSize: const Size.fromHeight(1.0),
                child: Container(
                  height: 1.0,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xffF9F295),
                        Color(0xffE0AA3E),
                        Color(0xffFAF398),
                        Color(0xffE8AF55),
                      ],
                      stops: [0.0, 0.23, 0.72, 1.00],
                    ),
                  ),
                ),
              ),
            ],
          ),
          textConfirm: "โอเค",
          confirmTextColor: Colors.white,
          onConfirm: () => Get.back(),
        );
      }
    } catch (e) {
      Get.defaultDialog(
        title: "เข้าสู่ระบบล้มเหลว",
        titleStyle: AppTextStyles.bodyBold().copyWith(color: Colors.white),
        backgroundColor: Color(0xFF555555),
        contentPadding: EdgeInsets.all(16),
        barrierDismissible: false,
        radius: 8,
        content: Column(
          children: [
            Text(
              e.toString(),
              style: AppTextStyles.semi().copyWith(color: Colors.white),
            ),
            SizedBox(height: 16),
            PreferredSize(
              preferredSize: const Size.fromHeight(1.0),
              child: Container(
                height: 1.0,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xffF9F295),
                      Color(0xffE0AA3E),
                      Color(0xffFAF398),
                      Color(0xffE8AF55),
                    ],
                    stops: [0.0, 0.23, 0.72, 1.00],
                  ),
                ),
              ),
            ),
          ],
        ),
        textConfirm: "โอเค",
        confirmTextColor: Colors.white,
        onConfirm: () => Get.back(),
      );
    } finally {
      isLoading(false);
    }
  }
}
