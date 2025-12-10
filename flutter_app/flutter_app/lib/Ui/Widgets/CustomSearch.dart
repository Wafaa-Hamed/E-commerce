import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class Customsearch extends StatelessWidget {
  const Customsearch(
      {super.key, required this.onPressed, required this.textController});
  final VoidCallback onPressed;
  final TextEditingController textController;
 

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8.0, 0, 8, 0),
                child: TextField(
                  readOnly: true,
                  onTap: () => onPressed(),
                  controller: textController,
                  decoration: InputDecoration(
                      hintText: "Iam_shopping_for".tr(),
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none),
                ),
              ),
            ),
            Container(
              width: 50,
              height: 50,
              child: Icon(
                Icons.search,
                color: Colors.white,
              ),
              decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(5),
                      bottomRight: Radius.circular(5))),
            )
          ],
        ),
      ),
    );
  }
}
