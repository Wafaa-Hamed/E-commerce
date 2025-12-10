import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/Constants.dart';
import 'package:flutter_app/Providers/AppProvider.dart';
import 'package:flutter_app/Ui/Screens/RootPage.dart';
import 'package:flutter_app/Ui/Screens/signup.dart';
import 'package:flutter_app/Ui/Widgets/CustomButton%20.dart';
import 'package:flutter_app/Ui/Widgets/CustomTextField.dart';
import 'package:flutter_app/Ui/Widgets/SocialIcon.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart';
import 'package:provider/provider.dart';

class Login extends StatelessWidget {
  Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(Constants.screenPadding),
        child: Container(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: Constants.largeBoxHeight.h,
                ),
                Text(
                  'sign_in'.tr(),
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: Constants.titleFontSize.sp),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  'welcome back! please enter your details'.tr(),
                  style: TextStyle(fontSize: Constants.subtitleFontSize.sp, color: Colors.grey),
                ),
                SizedBox(
                  height: Constants.smallBoxHeight.h,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('email'.tr()),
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
                    Text('password'.tr()),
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
                Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                        onPressed: () {},
                        child: Text('forgot_password'.tr()),
                        style: ButtonStyle(
                            foregroundColor:
                                WidgetStateProperty.all(Colors.amber)))),

                CustomButton(title: "sign_in".tr(), onPressed:  () async {
                    final Response res =await Provider.of<AppProvider>(context, listen: false).logIn();
                    if (res.statusCode == 200) {
                      Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (context) => Rootpage()));
                    } else {
                      showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                                title: Text("Warning".tr()),
                                content: Text("wrong_credentials".tr()),
                                actions: [
                                  TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: Text("try_again".tr()))
                                ],
                              ));
                    }
                  },)   ,            
    
                SizedBox(
                  height: Constants.smallBoxHeight.h,
                ),
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                          color: const Color.fromARGB(
                        255,
                        232,
                        226,
                        226,
                      )),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'or_continue_with'.tr(),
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
                  height: Constants.tinyBoxHeight.h,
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
                  height: Constants.tinyBoxHeight.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'dont_have_account'.tr(),
                      style: TextStyle(color: Colors.grey),
                    ),
                    TextButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                  builder: (context) => Signup()));
                        },
                        child: Text('sign_up'.tr()),
                        style: ButtonStyle(
                            foregroundColor:
                                WidgetStateProperty.all(Colors.amber)))
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.arrow_back_ios,
                          color: Colors.amber,
                        )),
                    TextButton(
                        onPressed: () {},
                        child: Text('back_home'.tr()),
                        style: ButtonStyle(
                            foregroundColor:
                                WidgetStateProperty.all(Colors.amber))),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
