import 'package:flutter/material.dart';
import 'package:flutter_app/Providers/AppProvider.dart';
import 'package:provider/provider.dart';

class Listtileprofile extends StatelessWidget {
  final icon;
  final title;
  final VoidCallback onTap;
  const Listtileprofile({super.key,required this.icon,required this.title,required this.onTap});

  @override
  Widget build(BuildContext context) {
    return  ListTile(
      leading: Icon(icon, color:Provider.of<AppProvider>(context).isDarkMode?Colors.white:Colors.black),
      title: Text(title ,style: TextStyle(color:  Provider.of<AppProvider>(context).isDarkMode?Colors.white:Colors.black,),),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}