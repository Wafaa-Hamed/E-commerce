import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/Constants.dart';
import 'package:flutter_app/Ui/Screens/login.dart';
import 'package:flutter_app/Ui/Screens/verfiy.dart';
import 'package:flutter_app/Ui/Widgets/CustomButton%20.dart';
import 'package:flutter_app/Ui/Widgets/CustomTextField.dart';
import 'package:flutter_app/Ui/Widgets/SocialIcon.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:flutter_app/Providers/AppProvider.dart';
import 'package:http/http.dart';


class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(Constants.screenPadding),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: Constants.largeBoxHeight.h,
              ),
              Text(
                "sign_up".tr(),
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: Constants.titleFontSize.sp),
              ),
              SizedBox(
                height: Constants.tinyBoxHeight.h,
              ),
              Text(
                "welcome".tr(),
                style: TextStyle(
                    fontSize: Constants.subtitleFontSize.sp,
                    color: Colors.grey),
              ),
              SizedBox(
                height: Constants.smallBoxHeight.h,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("name".tr()),
                  SizedBox(
                    height: Constants.tinyBoxHeight.h,
                  ),
                  CustomTextField(
                      hint: "Enter_your_name".tr(),
                      controller:
                          Provider.of<AppProvider>(context).nameController)
                ],
              ),
              SizedBox(
                height: Constants.smallBoxHeight.h,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("email".tr()),
                  SizedBox(
                    height: Constants.microBoxHeight.h,
                  ),
                  CustomTextField(
                      controller:
                          Provider.of<AppProvider>(context).emailController,
                      hint: "name@gmail.com")
                ],
              ),
              SizedBox(
                height: Constants.smallBoxHeight.h,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("password".tr()),
                  SizedBox(
                    height: Constants.microBoxHeight.h,
                  ),
                  CustomTextField(
                    controller:
                        Provider.of<AppProvider>(context).passwordController,
                    hint: "***",
                    obscureText: true,
                  )
                ],
              ),
              SizedBox(
                height: Constants.mediumBoxHeight.h,
              ),
              CustomButton(
                title: "sign_up".tr(),
                onPressed: () async {
                  final Response res =
                      await Provider.of<AppProvider>(context, listen: false)
                          .signUp();
                  if (res.statusCode == 200) {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => verfiy()));
                  } else {
                    showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                              title: Text("Warning".tr()),
                              content: Text("email_already_exist".tr()),
                              actions: [
                                TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    child: Text("try_again".tr()))
                              ],
                            ));
                  }
                },
              ),
              Row(
                children: [
                  Expanded(
                    child: Divider(
                        color: const Color.fromARGB(
                            Constants.colorAlpha,
                            Constants.colorR,
                            Constants.colorG,
                            Constants.colorB)),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "or_continue_with".tr(),
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: const Color.fromARGB(Constants.colorAlpha,
                          Constants.colorR, Constants.colorG, Constants.colorB),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Socialicon(assetImage: 'assets/images/google.png'),
                  Socialicon(assetImage: 'assets/images/facebook.png'),
                  Socialicon(assetImage: 'assets/images/apple-logo.png'),
                  Socialicon(assetImage: 'assets/images/twitter.png'),
                ],
              ),
              SizedBox(
                height: Constants.tinyBoxHeight,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Have_a_account".tr(),
                    style: TextStyle(color: Colors.grey),
                  ),
                  TextButton(
                      onPressed: () {
                          Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (context) => Login()));
                      },
                      child: Text("sign_in".tr()),
                      style: ButtonStyle(
                          foregroundColor:
                              WidgetStateProperty.all(Colors.amber)))
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
