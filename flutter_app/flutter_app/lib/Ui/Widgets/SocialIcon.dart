import 'package:flutter/material.dart';
import 'package:flutter_app/Constants.dart';

class Socialicon extends StatelessWidget {
  final String assetImage;
  const Socialicon({super.key,required this.assetImage});

  @override
  Widget build(BuildContext context) {
    return Container(
                      width: 50,
                      height: 50,
                      child: Center(
                          child: Image(
                        image: AssetImage(assetImage),
                        width: 25,
                        height: 25,
                      )),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(
                                Constants.colorAlpha,
                                Constants.colorR,
                                Constants.colorG,
                                Constants.colorB),
                            blurRadius: 2,
                          ),
                        ],
                      ));
  }
}