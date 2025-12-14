import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/resources/assets_images.dart';
import '../../../core/resources/colors_manager.dart';
import '../../../l10n/app_localizations.dart';
import '../../../providers/app_provider.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  bool isPasswordVisible = false;
  int selectedAvatarIndex = 1;

  final List<String> avatars = [
    ImageAssets.avatar1,
    ImageAssets.avatar2,
    ImageAssets.avatar3,
    ImageAssets.avatar4,
    ImageAssets.avatar5,
    ImageAssets.avatar6,
  ];

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final rePasswordController = TextEditingController();
  final phoneController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    rePasswordController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    final appProvider = Provider.of<AppProvider>(context);

    return Scaffold(
      backgroundColor: ColorsManager.primaryColor,
      appBar: AppBar(
        backgroundColor: ColorsManager.primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: ColorsManager.yellow, size: 24.sp),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Text(
          locale.register,
          style: GoogleFonts.inter(
            color: ColorsManager.yellow,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Form(
            key: _formKey,
            child: ListView(
              physics: BouncingScrollPhysics(),
              children: [
                SizedBox(
                  height: 150.h,
                  child: CarouselSlider.builder(
                    itemCount: avatars.length,
                    options: CarouselOptions(
                      height: 180.h,
                      viewportFraction: 0.38,
                      initialPage: selectedAvatarIndex,
                      enableInfiniteScroll: false,
                      enlargeCenterPage: true,
                      enlargeFactor: 0.35,
                      onPageChanged: (index, _) =>
                          setState(() => selectedAvatarIndex = index),
                    ),
                    itemBuilder: (context, index, _) {
                      final isSelected = selectedAvatarIndex == index;
                      return GestureDetector(
                        onTap: () =>
                            setState(() => selectedAvatarIndex = index),
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 400),
                          curve: Curves.easeOutCubic,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected
                                  ? ColorsManager.yellow
                                  : Colors.white.withOpacity(0.3),
                              width: isSelected ? 6 : 3,
                            ),
                            boxShadow: isSelected
                                ? [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.4),
                                blurRadius: 20,
                                offset: Offset(0, 8),
                              ),
                            ]
                                : null,
                          ),
                          child: CircleAvatar(
                            backgroundImage:
                            AssetImage(avatars[index]),
                            radius: isSelected ? 60.r : 50.r,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 30.h),

                _textField(locale, nameController, locale.name, Icons.person),
                _textField(
                  locale,
                  emailController,
                  locale.email,
                  Icons.mail,
                  TextInputType.emailAddress,
                ),
                _passwordField(
                  locale,
                  passwordController,
                  locale.password,
                  isConfirm: false,
                ),
                _passwordField(
                  locale,
                  rePasswordController,
                  locale.rePassword,
                  isConfirm: true,
                ),
                _textField(
                  locale,
                  phoneController,
                  locale.phoneNumber,
                  Icons.phone,
                  TextInputType.phone,
                      (v) =>
                  v?.length != 11 ? locale.phoneMustBe11Digits : null,
                ),

                SizedBox(height: 18.h),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorsManager.yellow,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(locale.registrationSuccessful),
                        ),
                      );
                    }
                  },
                  child: Text(
                    locale.createAccount,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),

                SizedBox(height: 18.h),
                Center(
                  child: Text.rich(
                    TextSpan(
                      text: "${locale.haveAccount} ",
                      style: TextStyle(
                        color: ColorsManager.lightColor,
                        fontSize: 15.sp,
                      ),
                      children: [
                        TextSpan(
                          text: locale.login,
                          style: TextStyle(
                            color: ColorsManager.yellow,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () => Navigator.pushReplacementNamed(context, "/login",
                            ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 18.h),
                Center(
                  child: AnimatedToggleSwitch<String>.rolling(
                    current: appProvider.local,
                    values: ["en", "ar"],
                    iconList: [
                      Image.asset(ImageAssets.englogo, width: 48.w),
                      Image.asset(ImageAssets.arabiclogo, width: 48.w),
                    ],
                    onChanged: appProvider.changeLanguage,
                    style: ToggleStyle(
                      indicatorColor: ColorsManager.yellow,
                      borderColor: ColorsManager.yellow,
                      backgroundColor: Colors.transparent,
                    ),
                    height: 40.h,
                  ),
                ),

                SizedBox(height: 40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _textField(
      AppLocalizations locale,
      TextEditingController controller,
      String hint,
      IconData icon, [
        TextInputType type = TextInputType.text,
        String? Function(String?)? validator,
      ]) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: TextFormField(
        controller: controller,
        keyboardType: type,
        validator: validator ??
                (v) =>
            v == null || v.isEmpty ? locale.thisFieldRequired : null,
        style:
        TextStyle(color: ColorsManager.lightColor, fontSize: 16.sp),
        decoration: _inputDecoration(hint, icon),
      ),
    );
  }

  Widget _passwordField(
      AppLocalizations locale,
      TextEditingController controller,
      String hint, {
        required bool isConfirm,
      }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: TextFormField(
        controller: controller,
        obscureText: !isPasswordVisible,
        validator: (v) {
          if (v == null || v.isEmpty) {
            return locale.passwordRequired;
          }
          if (!isConfirm && v.length < 6) {
            return locale.passwordMin6;
          }
          if (isConfirm && v != passwordController.text) {
            return locale.passwordsNotMatch;
          }
          return null;
        },
        style:
        TextStyle(color: ColorsManager.lightColor, fontSize: 16.sp),
        decoration: _inputDecoration(hint, Icons.lock).copyWith(
          suffixIcon: IconButton(
            icon: Icon(
              isPasswordVisible
                  ? Icons.visibility
                  : Icons.visibility_off,
              color: ColorsManager.lightColor,
            ),
            onPressed: () =>
                setState(() => isPasswordVisible = !isPasswordVisible),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      filled: true,
      fillColor: ColorsManager.grey,
      prefixIcon:
      Icon(icon, color: ColorsManager.lightColor, size: 26.sp),
      hintText: hint,
      hintStyle: TextStyle(
        color: ColorsManager.lightColor.withOpacity(0.6),
        fontSize: 15.sp,
      ),
      contentPadding:
      EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide:
        BorderSide(color: ColorsManager.yellow, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: Colors.red, width: 2),
      ),
    );
  }
}
