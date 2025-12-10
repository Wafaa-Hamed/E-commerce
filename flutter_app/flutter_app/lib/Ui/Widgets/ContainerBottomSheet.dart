import 'package:flutter/material.dart';
import 'package:flutter_app/Providers/AppProvider.dart';
import 'package:provider/provider.dart';

class ContainerBottomSheet extends StatelessWidget {
  VoidCallback onTap;
  String text;
   ContainerBottomSheet({super.key,required this.onTap,required this.text});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:onTap,
      child: Container(
        alignment: Alignment.topLeft,
        padding: EdgeInsets.all(10),
        child: Text(
          text,
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
