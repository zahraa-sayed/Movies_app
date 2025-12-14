import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moviies_app/core/resources/assets_images.dart';
import 'package:moviies_app/core/resources/colors_manager.dart';

import '../../../l10n/app_localizations.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: ColorsManager.primaryColor,
      appBar: AppBar(
        backgroundColor: ColorsManager.primaryColor,
        title: Text(
          locale.forgetPassword,
          style: GoogleFonts.inter(
            color: ColorsManager.yellow,
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
        centerTitle: true,
        leading: Icon(Icons.arrow_back, color: ColorsManager.yellow,),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              ImageAssets.Forgotpassword,
              fit: BoxFit.cover,
            ),

            SizedBox(height: 24.h),
            SizedBox(
              width: 0.90.sw,
              child: TextFormField(
                keyboardType: TextInputType.emailAddress,
                style: TextStyle(color: ColorsManager.lightColor),
                decoration: InputDecoration(
                  prefixIcon: Icon(
                    Icons.mail_outline,
                    color: ColorsManager.lightColor,
                  ),
                  hintText: locale.email,
                  hintStyle: TextStyle(
                    color: ColorsManager.lightColor.withOpacity(0.6),
                  ),
                  filled: true,
                  fillColor: ColorsManager.grey,
                  contentPadding:
                  EdgeInsets.symmetric(vertical: 20.h, horizontal: 12.w),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide:
                    BorderSide(color: ColorsManager.yellow, width: 1),
                  ),
                ),
              ),
            ),

            SizedBox(height: 24.h),
            SizedBox(
              width: 0.90.sw,
              height: 50.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorsManager.yellow,
                  foregroundColor: ColorsManager.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  locale.verifyEmail,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

    );
  }
}
