import 'package:flutter/material.dart';

class Sectionheader extends StatelessWidget {
  final Title;
  const Sectionheader({super.key,required this.Title});

  @override
  Widget build(BuildContext context) {
    return   Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      color: Colors.grey[300],
      child: Text(Title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black54)),
    );
  }
}