import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/Providers/AppProvider.dart';
import 'package:flutter_app/Services/HttpService.dart';
import 'package:flutter_app/Ui/Screens/OrderHistory.dart';
import 'package:flutter_app/Ui/Screens/login.dart';
import 'package:flutter_app/Ui/Widgets/ListTileProfile.dart';
import 'package:flutter_app/Ui/Widgets/SectionHeader.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);
    if (Provider.of<AppProvider>(context).userInfo == null) {
      Provider.of<AppProvider>(context, listen: false).userInformation();
    }
    return Scaffold(
      backgroundColor: Provider.of<AppProvider>(context).isDarkMode
          ? Colors.grey[900]
          : Colors.grey[200],
      appBar: AppBar(centerTitle: true,
        backgroundColor: Colors.amber,
        title:  Text('Profile'.tr(),
            style: TextStyle( fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 55,
                  backgroundImage: Provider.of<AppProvider>(context)
                              .userInfo
                              .url ==
                          "assets/images/default-profile.jpg"
                      ? AssetImage("assets/images/default-profile.jpg")
                      : NetworkImage(HttpService.service.BASE_URL +
                              "/" +
                              Provider.of<AppProvider>(context).userInfo.url)
                          as ImageProvider,
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: InkWell(
                    onTap: () async {
                      final picker = ImagePicker();
                      final picked =
                          await picker.pickImage(source: ImageSource.gallery);
                      if (picked != null) {
                        // Provider.of<AppProvider>(context, listen: false)
                        //     .setProfilePicture(picked.path);

                        await Provider.of<AppProvider>(context, listen: false)
                            .updateUserInfo({}, File(picked.path));
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.amber,
                      ),
                      padding: EdgeInsets.all(6),
                      child:
                          Icon(Icons.camera_alt, color: Colors.white, size: 20),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text("${Provider.of<AppProvider>(context).userInfo.name}",
                style: TextStyle(
                    color: Provider.of<AppProvider>(context).isDarkMode
                        ? Colors.white
                        : Colors.black,
                    fontSize: 22,
                    fontWeight: FontWeight.bold)),
            Text("${Provider.of<AppProvider>(context).userInfo.email}",
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                showEditDialog(context, appProvider);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              ),
              child:  Text("edit_profile".tr()),
            ),
            const SizedBox(height: 25),
            Sectionheader(Title: "account".tr()),
            Listtileprofile(
                icon: Icons.history,
                title: "order_history".tr(),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => Orderhistory()),
                  );
                }),
            const SizedBox(height: 10),
            Sectionheader(Title: "preferences".tr()),
            Listtileprofile(
                icon: Icons.language,
                title: "language".tr(),
                onTap: () {
                  if (context.locale == Locale("ar")) {
                    context.setLocale(Locale("en"));
                  } else {
                    context.setLocale(Locale("ar"));
                  }
                }),
            SwitchListTile(
                title:  Text("dark_mode".tr()),
                secondary: const Icon(Icons.dark_mode),
                value: Provider.of<AppProvider>(context).isDarkMode,
                onChanged: (bool value) {
                  // print(value);
                  Provider.of<AppProvider>(context, listen: false)
                      .SwitchMode(value);
                }),
            IconButton(
              onPressed: () {
                Provider.of<AppProvider>(context, listen: false).logout();
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => Login()),
                );
              },
              icon: Icon(Icons.logout),
            )
          ],
        ),
      ),
    );
  }

  void showEditDialog(BuildContext context, AppProvider appProvider) {
    final nameController =
        TextEditingController(text: appProvider.userInfo.name);
    final emailController =
        TextEditingController(text: appProvider.userInfo.email);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Profile"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              await appProvider.updateUserInfo({
                "name": nameController.text,
                "email": emailController.text,
              }, null);
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }
}
