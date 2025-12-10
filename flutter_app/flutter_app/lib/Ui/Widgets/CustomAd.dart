import 'package:flutter/material.dart';

class CustomAd extends StatelessWidget {
  final String name;
  final discount;
  final price;
  final description;
  final ImagePath;
  final bool addButtom ;
  const CustomAd(
      {super.key,
      this.name = "FABIRIC BED",
      this.price = 260,
      this.discount = 30,
      this.ImagePath =
          "https://images.kemitt.com/img/product/images-1717924095387.png",
      this.description = "DJHGKJ JDHJKH DHJHGHJD HJHDH JFKD",
      this.addButtom=false});

  @override
  Widget build(BuildContext context) {
    return Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(0),
                    gradient: LinearGradient(colors: [
                      Colors.white,
                      const Color.fromARGB(255, 217, 209, 209)
                    ])),
                height: 100,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        // width: 200,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(name),
                                Text(
                                  '\$${price}',
                                  style: TextStyle(color: Colors.grey),
                                )
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    // Text('DISCOUNT '),
                                    Text(
                                      '${discount}% ',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.red),
                                    ),
                                    Text(
                                      'OFF ',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.red),
                                    ),
                                  ],
                                ),
                                //  Text(
                                //   '\$219.05',
                                //   style: TextStyle(
                                //       fontWeight: FontWeight.bold,
                                //       color: Colors.green),
                                // )
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: 100,
                                  child: Text(
                                    description,
                                    maxLines: 2,
                                    style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 10,
                                        overflow: TextOverflow.ellipsis),
                                  ),
                                ),
                               addButtom?
                                SizedBox(
                                    width: 50,
                                    height: 25,
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      child: Text(
                                        'shop now',
                                        style: TextStyle(fontSize: 9),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                          padding: EdgeInsets.zero,
                                          backgroundColor: Colors.amber,
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(5))),
                                    )):SizedBox.shrink(),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                        child: Image(
                            fit: BoxFit.fill,
                            image: NetworkImage(
                                ImagePath)))
                  ],
                ),
              );
//       child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
//         Expanded(
//           child: Container(
//             decoration: BoxDecoration(
//                 gradient: LinearGradient(colors: [
//               Colors.white,
//               const Color.fromARGB(255, 217, 209, 209)
//             ])),
//             height: 100,
//             child: Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: SizedBox(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(name),
//                             Text(
//                               '\$${price}',
//                               style: TextStyle(color: Colors.grey),
//                             )
//                           ],
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Text('DISCOUNT '),
//                                 Text(
//                                   'OFF ',
//                                   style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       color: Colors.red),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             SizedBox(
//                               width: 100,
//                               child: Text(
//                                 description,
//                                 maxLines: 2,
//                                 style: TextStyle(
//                                     color: Colors.grey,
//                                     fontSize: 10,
//                                     overflow: TextOverflow.ellipsis),
//                               ),
//                             ),
//                           ],
//                         )
//                       ],
//                     ),
//                   ),
//                 ),
//                 Image(
//                     width: 60,
//                     height: 90,
//                     fit: BoxFit.fill,
//                     image: NetworkImage(
//                         ImagePath))
//               ],
//             ),
//           ),
//         )
//       ]),
//     );
  }
}



