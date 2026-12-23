import 'package:aieque/controller.dart';
import 'package:aieque/utils/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'Login.dart';

class SignupPage extends StatelessWidget {
  final AuthController _authController = Get.put(AuthController());
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _companyController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 50.h,),
            Image.asset(
              'assets/Aieque.jpeg',
              width: 200.w,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Get started with a free account',
                    style: AppTypography.mainHead
                  ),
                  SizedBox(height: 15.h),
                  _buildTextField(
                    controller: _nameController,
                    label: 'Full Name',
                    icon: Icons.person,
                  ),
                  SizedBox(height: 10.h),
                  _buildTextField(
                    controller: _companyController,
                    label: 'Company Name',
                    icon: Icons.business,
                  ),
                  SizedBox(height: 10.h),
                  _buildTextField(
                    controller: _emailController,
                    label: 'Email',
                    icon: Icons.email,
                  ),
                  SizedBox(height: 10.h),
                  _buildTextField(
                    controller: _mobileController,
                    label: 'Mobile Number',
                    icon: Icons.phone,
                  ),
                  SizedBox(height: 10.h),
                  PasswordTextField(
                    controller: _passwordController,
                    label: 'Password',
                  ),
                  SizedBox(height: 15.h),
                  Obx(() {
                    return _authController.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                _authController.signup(
                                  fullName: _nameController.text,
                                  companyName: _companyController.text,
                                  email: _emailController.text,
                                  mobile: _mobileController.text,
                                  password: _passwordController.text,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor:  Color(0xff356C8A),
                                padding: EdgeInsets.symmetric(vertical: 16.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                              ),
                              child: Text(
                                'Sign Up',
                                style: AppTypography.buttonText
                              ),
                            ),
                          );
                  }),
                  SizedBox(height: 5.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Already have an account?", style: AppTypography.smallBodyText),
                      TextButton(
                        onPressed: () {
                          Get.back();
                        },
                        child: Text(
                          'Login',
                          style: AppTypography.tableheadText
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color:  Color(0xff356C8A)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color:  Color(0xff356C8A), width: 2),
        ),
      ),
    );
  }
}
