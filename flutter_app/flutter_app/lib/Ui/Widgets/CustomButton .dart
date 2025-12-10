import 'package:flutter/material.dart';
import 'package:flutter_app/Constants.dart';

class CustomButton  extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  const CustomButton ({super.key,required this.title,required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
                onPressed: onPressed,
                child: Text(
                  title,
                  style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54),
                ),
                style: ElevatedButton.styleFrom(
                    minimumSize:
                        Size(Constants.buttonWidth, Constants.buttonHeight),
                    backgroundColor: Colors.amber,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(
                      Radius.circular(Constants.buttonBorderRadius),
                    ))),
              );
  }
}