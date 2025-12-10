import 'package:flutter/material.dart';
import 'package:flutter_app/Providers/AppProvider.dart';
import 'package:flutter_app/Services/HttpService.dart';
import 'package:flutter_app/Ui/Widgets/CustomSearch.dart';
import 'package:flutter_app/Ui/Screens/details.dart';
import 'package:flutter_app/Ui/Widgets/SearchWidget.dart';
import 'package:provider/provider.dart';


class Categories extends StatelessWidget {
   Categories({super.key});
 
final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {

    final appProvider = Provider.of<AppProvider>(context);
    if (appProvider.categories.isEmpty) {
      appProvider.loadCategories();
    }    if (appProvider.products.isEmpty) {
      appProvider.allProducts(); 
    }


    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Customsearch(textController: controller,onPressed: (){ showSearch(context: context, delegate: SearchWidget(initialQuery: controller.text));},),
      
      ),
      body: Row(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: Provider.of<AppProvider>(context ).categories.length, //*
              itemBuilder: (context, index) {

                final data =Provider.of<AppProvider>(context,listen: false).categories[index]; //*
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                    onTap: () {
                      // setState(() {
                      appProvider.selectIndex(index);
                      appProvider.setname("${data.name}");
                      // });
                    },
                    child: Column(
                      children: [
                        Center(
                            child: Image.network(
                          "${HttpService.service.BASE_URL}/${data.url}",
                          width: 70,
                          height: 70,
                        )),
                        Text(
                          "${data.name}",
                          style: TextStyle(
                              color: appProvider.selectindex == index
                                  ? Colors.amber
                                  : Colors.black),
                        )
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return Divider();
              },
            ),
          ),
          VerticalDivider(),
          Container(
            width: 270,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        appProvider.name,
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.arrow_back_ios_new_outlined))
                    ],
                  ),
                  Expanded(
                    child: ListView.builder(
                        itemBuilder: (context, index) {
                          final item =
                              appProvider.categories[index].products;
                          return Column(
                            children: [
                              if (appProvider.selectindex == index) ...[
                                for (var it in item!)
                                  InkWell(
                                    onTap: () {
                                      Navigator.of(context).push(
                                        PageRouteBuilder(
                                          opaque:
                                              false, // مهم عشان الصفحة اللي ورا تظل باينة
                                          pageBuilder: (_, __, ___) =>
                                              Details(data: it),
                                        ),
                                      );
                                    },
                                    child: Card(
                                      child: ListTile(
                                        leading: Image.network(
                                          "${HttpService.service.BASE_URL}/${it.url}",
                                          fit: BoxFit.fill,
                                        ),
                                        title: Text("${it.name}"),
                                        trailing: Text("${it.price}"),
                                      ),
                                    ),
                                  )
                              ]
                            ],
                          );
                        },
                        itemCount: appProvider.categories.length),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
