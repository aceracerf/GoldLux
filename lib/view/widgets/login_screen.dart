import 'package:flutter/material.dart';
import 'package:goldlux/controllers/login_controller.dart';
import 'package:goldlux/utils/app_textstyles.dart';
import 'package:goldlux/view/widgets/home_screen.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    final LoginController c = Get.put(LoginController());

    return Scaffold(
      backgroundColor: Color(0xFF0D0D0D),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(left: 24, right: 24),
            child: Column(
              children: [
                SizedBox(height: 50),
                Center(
                  child: Container(
                    width: 173,
                    height: 173,
                    child: Image.asset(
                      'assets/images/goldbar.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'ยินดีต้อนรับ',
                  style: AppTextStyles.h2Bold().copyWith(color: Colors.white),
                ),
                SizedBox(height: 8),
                Text(
                  'กรุณาเข้าสู่ระบบเพื่อเริ่มต้นใช้งาน!',
                  style: AppTextStyles.body().copyWith(color: Colors.white),
                ),
                SizedBox(height: 32),

                //Login form
                //Email
                Container(
                  width: double.infinity,
                  height: 52,
                  child: TextField(
                    style: AppTextStyles.body().copyWith(color: Colors.white),
                    onChanged: (val) => c.username.value = val,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Color(0xFF2C2C2C),
                      hintText: 'อีเมล',
                      hintStyle: AppTextStyles.body().copyWith(
                        color: Color(0xFF7A7A7A),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Color(0xFF555555),
                          width: 1,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 32),

                //Password
                Container(
                  width: double.infinity,
                  height: 52,
                  child: TextField(
                    style: AppTextStyles.body().copyWith(color: Colors.white),
                    onChanged: (val) => c.password.value = val,
                    obscureText: true,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Color(0xFF2C2C2C),
                      hintText: 'รหัสผ่าน',
                      hintStyle: AppTextStyles.body().copyWith(
                        color: Color(0xFF7A7A7A),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Color(0xFF555555),
                          width: 1,
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      'ลืมรหัสผ่าน?',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(height: 32),

                //Login button
                Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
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
                  child: Obx(
                    () => TextButton(
                      onPressed: c.isLoading.value ? null : c.login,
                      child: Text(
                        'เข้าสู่ระบบ',
                        style: AppTextStyles.bodyBold().copyWith(
                          color: Color(0xFF0D0D0D),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 32),

                //Register button
                Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Color(0xFF1A1A1E),
                    border: GradientBoxBorder(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xffF9F295),
                          Color(0xffE0AA3E),
                          Color(0xffFAF398),
                          Color(0xffE8AF55),
                        ],
                        stops: [0.0, 0.23, 0.72, 1.00],
                      ),
                      width: 1,
                    ),
                  ),
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      'สมัครสมาชิก',
                      style: AppTextStyles.bodyBold().copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
