import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/Constants.dart';
import 'package:flutter_app/Providers/AppProvider.dart';
import 'package:flutter_app/Ui/Screens/RootPage.dart';
import 'package:flutter_app/Ui/Widgets/CustomButton%20.dart';
import 'package:flutter_app/Ui/Widgets/CustomTextField.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

// void main() {
//   runApp(MaterialApp(
//     home: verfiy(),
//   ));
// }

class verfiy extends StatelessWidget {
  verfiy({super.key});

  final codeController = TextEditingController();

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
            height: 70.h,
          ),
          Text(
            "",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
          ),
          SizedBox(
            height: Constants.tinyBoxHeight.h,
          ),
          Text(
            "welcome_!_please_enter_your_code".tr(),
            style: TextStyle(
                fontSize: 16, color: const Color.fromARGB(255, 54, 51, 51)),
          ),
          SizedBox(
            height: Constants.smallBoxHeight.h,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('code'.tr()),
              SizedBox(
                height: Constants.tinyBoxHeight.h,
              ),
              CustomTextField(
                  controller: Provider.of<AppProvider>(context).codeController,
                  hint: 'Enter_code'.tr())
            ],
          ),
          SizedBox(
            height: Constants.smallBoxHeight.h,
          ),
          CustomButton(
            title: 'Verfiy '.tr(),
            onPressed: () async {
              try {
                // final res =
                Provider.of<AppProvider>(context, listen: false).verfiy();

                Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => Rootpage()));
              } catch (e) {
                showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                          title: Text("Warning".tr()),
                          content: Text("Verification_failed".tr()),
                          actions: [
                            TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text("try_again".tr()))
                          ],
                        ));
              }
              ;
            },
          )
        ],
      )),
    ));
  }
}
