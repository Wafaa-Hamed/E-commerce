import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_app/Models/ProductModel.dart';
import 'package:flutter_app/Providers/AppProvider.dart';
import 'package:flutter_app/Services/HttpService.dart';
import 'package:provider/provider.dart';

class Details extends StatefulWidget {
  final ProductModel data;

  Details({super.key, required this.data});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(builder: (context, provider, child) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          children: [
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
              child: Container(
                color: Colors.black.withOpacity(0.3),
              ),
            ),
            Center(
              child: Container(
                width: 300,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white.withOpacity(0.3),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Align(
                        alignment: Alignment.topRight,
                        child: InkWell(
                            onTap: () => Navigator.of(context).pop(),
                            child: Icon(Icons.close))),
                    Image.network(
                      "${HttpService.service.BASE_URL}/${widget.data.url}",
                      width: 150,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "${widget.data.name}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "\$ ${widget.data.price}",
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        try {
                          await provider.additem(widget.data.id!);
                        } catch (e) {
                          print("خطأ أثناء الإضافة: $e");
                        }
                      },
                      child: provider.addedItems.contains(widget.data.id)
                          ? Text("Added to cart ✔️",
                              style: TextStyle(color: Colors.white))
                          : Text("Add to cart",
                              style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(200, 30),
                        backgroundColor:
                            provider.addedItems.contains(widget.data.id)
                                ? Colors.green[200]
                                : const Color.fromARGB(255, 178, 175, 175),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
