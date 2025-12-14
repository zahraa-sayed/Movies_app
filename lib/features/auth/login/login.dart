import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/resources/assets_images.dart';
import '../../../core/resources/colors_manager.dart';
import '../../../l10n/app_localizations.dart';
import '../../../providers/app_provider.dart';



class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool securePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppProvider>(context);
    var locale = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.grey[900],
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Image.asset(
                ImageAssets.appLogo,
                width: 140,
              ),
              SizedBox(height: 40),
              TextFormField(
                controller: emailController,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.mail, color: Colors.white),
                  hintText: locale.email,
                  hintStyle: TextStyle(color: Colors.white70),
                  filled: true,
                  fillColor: ColorsManager.primaryColor,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white54),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: ColorsManager.yellow),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 16),
              TextFormField(
                obscureText: securePassword,
                controller: passwordController,
                style: TextStyle(color: ColorsManager.lightColor),
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock, color: ColorsManager.lightColor),
                  hintText: locale.password,
                  hintStyle: TextStyle(color: ColorsManager.lightColor),
                  filled: true,
                  fillColor: ColorsManager.primaryColor,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: ColorsManager.lightColor),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: ColorsManager.yellow),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  suffixIcon: IconButton(
                    onPressed: _onPasswordIconClicked,
                    icon: Icon(
                      securePassword ? Icons.visibility_off : Icons.visibility,color: ColorsManager.lightColor,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  locale.forgetPassword,
                  style: TextStyle(
                    color: ColorsManager.yellow,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorsManager.yellow,
                    foregroundColor: ColorsManager.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    locale.login,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),

              InkWell(
                child: Text.rich(
                  TextSpan(
                    text: locale.haveAccount,
                    style: TextStyle(color: ColorsManager.lightColor),
                    children: [
                      TextSpan(
                        text: locale.createAccount,
                        style: TextStyle(
                          color: ColorsManager.yellow,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),

              Row(
                children: [
                  Expanded(child: Divider(color: ColorsManager.yellow, thickness: 0.7)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      locale.or,
                      style: TextStyle(color: ColorsManager.yellow),
                    ),
                  ),
                  Expanded(child: Divider(color: ColorsManager.yellow, thickness: 0.7)),
                ],
              ),
              SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorsManager.yellow,
                    foregroundColor: ColorsManager.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {},
                  icon: Icon(Icons.g_mobiledata, size: 32),
                  label: Text(
                    locale.loginWithGoogle,
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
              SizedBox(height: 20),

              AnimatedToggleSwitch<String>.rolling(
                indicatorIconScale: 1.2,
                current: provider.local,
                values: ["en", "ar"],
                iconList: [
                  Image.asset(ImageAssets.englogo),
                  Image.asset(ImageAssets.arabiclogo),
                ],
                onChanged: (value) => provider.changeLanguage(value),
                style: ToggleStyle(
                  backgroundColor: Colors.transparent,
                  indicatorColor: ColorsManager.yellow,
                  borderColor: ColorsManager.yellow,
                ),
                textDirection: TextDirection.ltr,
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
  void _onPasswordIconClicked() {
    setState(() {
      securePassword = !securePassword;
    });
  }
}
