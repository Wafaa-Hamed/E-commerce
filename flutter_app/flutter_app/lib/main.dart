import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import 'package:flutter_app/Providers/AppProvider.dart';
import 'package:flutter_app/Ui/Screens/signup.dart';
void main() async{
   WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized(); 

  runApp(
    EasyLocalization(
      supportedLocales:[Locale('ar'),Locale('en')],
      path:"assets/translations",
      startLocale: Locale("en"),
      child:MultiProvider(
      providers: [ChangeNotifierProvider(create: (context)=>AppProvider())],
      child:
      MyWidget())
    )

  );
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return 
     ScreenUtilInit(
      designSize:Size(393, 851),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => 
      
        
         MaterialApp(
          debugShowCheckedModeBanner: false,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          home: child,
        ),
      
      child: Signup(),
    );
  }
}

