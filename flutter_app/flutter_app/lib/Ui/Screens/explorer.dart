import 'package:flutter/material.dart';
import 'package:flutter_app/Enums/filter_type.dart';
import 'package:flutter_app/Providers/AppProvider.dart';
import 'package:flutter_app/Ui/Widgets/ContainerBottomSheet.dart';
import 'package:provider/provider.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       home: Explorer(),
//     ),
//   );
// }

class Explorer extends StatelessWidget {
  const Explorer({super.key});

  @override
  Widget build(BuildContext context) {
    Provider.of<AppProvider>(context, listen: false).externalApi();
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Center(
            child: Text(
          'Explorer',
          style: TextStyle(fontWeight: FontWeight.bold),
        )),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  InkWell(onDoubleTap: (){
                     Provider.of<AppProvider>(context,
                                              listen: false)
                                          .filterType(FilterType.all);
                  },
                    onTap: () {

                      showModalBottomSheet(
                        context: context,
                        builder: (cnx) {
                          return Container(
                            padding: EdgeInsets.all(20),
                            width: double.infinity,
                            height: 250,
                            child: Column(
                              children: [
                                ContainerBottomSheet(
                                    onTap: () {
                                      Provider.of<AppProvider>(context,
                                              listen: false)
                                          .filterType(FilterType.mensClothing);
                                    },
                                    text: "men's clothing"),
                                Divider(),
                                ContainerBottomSheet(
                                    onTap: () {
                                      Provider.of<AppProvider>(context,
                                              listen: false)
                                          .filterType(FilterType.jewelery);
                                    },
                                    text: "Jewelery"),
                                Divider(),
                                ContainerBottomSheet(
                                    onTap: () {
                                      Provider.of<AppProvider>(context,
                                              listen: false)
                                          .filterType(FilterType.electronics);
                                    },
                                    text: "electronics"),
                                Divider(),
                              ],
                            ),
                          );
                        },
                      );
                    },
                    child: Container(
                      width: 120,
                      height: 45,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                                blurRadius: 2,
                                color: const Color.fromARGB(255, 208, 205, 205))
                          ]),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(12.0, 0, 12, 0),
                        child: Row(
                          children: [
                            Icon(Icons.filter),
                            SizedBox(
                              width: 10,
                            ),
                            Text('Filter')
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  InkWell(onDoubleTap: (){
                     Provider.of<AppProvider>(context,
                                              listen: false)
                                          .filterType(FilterType.all);
                  },
                    onTap: (){
                      showModalBottomSheet(
                        context: context,
                        builder: (cnx) {
                          return Container(
                            padding: EdgeInsets.all(20),
                            width: double.infinity,
                            height: 250,
                            child: Column(
                              children: [
                                ContainerBottomSheet(
                                    onTap: () {
                                      Provider.of<AppProvider>(context,
                                              listen: false)
                                          .filterType(FilterType.highestRating);
                                    },
                                    text: "highest rating"),
                            
                              ]));});
                    },
                    child: Container(
                      width: 170,
                      height: 45,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                                blurRadius: 2,
                                color: const Color.fromARGB(255, 208, 205, 205))
                          ]),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text('Default Sorting'),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  InkWell(
                    child: Container(
                      width: 50,
                      height: 45,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                                blurRadius: 2,
                                color: const Color.fromARGB(255, 208, 205, 205))
                          ]),
                      child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Icon(Icons.list)),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, childAspectRatio: 0.65),
                  itemCount:
                      Provider.of<AppProvider>(context).externalIrems.length,
                  itemBuilder: (_, index) {
                    final item =
                        Provider.of<AppProvider>(context).externalIrems[index];
                    return Container(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                                child: Image.network(
                              item['image'],
                              width: 150,
                              height: 150,
                            )),
                            Text(
                              item["title"],
                              maxLines: 2,
                              style: TextStyle(overflow: TextOverflow.ellipsis),
                            ),
                            // SizedBox(height: 10,),
                            Row(
                              children: [
                                Icon(
                                  Icons.attach_money,
                                  color: Colors.red,
                                  size: 20,
                                ),
                                Text(
                                  '${item["price"]}',
                                  style: TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20),
                                )
                              ],
                            ),
                            // Row(
                            //   children: [
                            //     Icon(Icons.attach_money,
                            //         color: const Color.fromARGB(
                            //             255, 184, 182, 181),
                            //         size: 20),
                            //     // Text(
                            //     //   '${item.price1}',
                            //     //   style: TextStyle(
                            //     //       decoration: TextDecoration.lineThrough,
                            //     //       color: Colors.grey),
                            //     // )
                            //   ],
                            // ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(8.0, 0, 8, 0),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                    size: 20,
                                  ),
                                  Text(
                                    "${item["rating"]["rate"]}",
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              item["description"],
                              maxLines: 1,
                              style: TextStyle(
                                  overflow: TextOverflow.ellipsis,
                                  color:
                                      const Color.fromARGB(255, 112, 111, 111)),
                            )
                          ],
                        ),
                      ),
                    );
                  }),
            )
          ],
        ),
      ),
    );
  }
}
