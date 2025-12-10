import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/Constants.dart';
import 'package:flutter_app/Providers/AppProvider.dart';
import 'package:flutter_app/Services/HttpService.dart';
import 'package:flutter_app/Ui/Widgets/CustomAd.dart';
import 'package:flutter_app/Ui/Widgets/CustomSearch.dart';
import 'package:flutter_app/Ui/Widgets/SearchWidget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

// void main() {
//   runApp(
//     ChangeNotifierProvider(
//       create: (_) => AppProvider()..loadCategories(),
//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
//         home: Homepage(),
//       ),
//     ),
//   );
// }


class Homepage extends StatelessWidget {
   Homepage({super.key});

  

  // @override
  @override
  
  Widget build(BuildContext context) {
    TextEditingController textController=TextEditingController();
  final appProvider = Provider.of<AppProvider>(context);
  if (appProvider.categories.isEmpty) {
      appProvider.loadCategories();
    }
 final pageCount = appProvider.categories.isEmpty
    ? 1
    : (appProvider.categories.length / 6).ceil();
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(95),
        child: AppBar(
          backgroundColor: Colors.amber,
          flexibleSpace: Padding(
            padding: const EdgeInsets.fromLTRB(8.0, 50, 8, 0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          'mart',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 30),
                        ),
                        Text(
                          'fury',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontSize: 30),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        InkWell(child: Icon(Icons.favorite)),
                        InkWell(child: Icon(Icons.double_arrow))
                      ],
                    )
                  ],
                ),
               Customsearch(textController: textController,onPressed: (){ showSearch(context: context, delegate: SearchWidget(initialQuery: textController.text));},),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              CustomAd(addButtom: true),
              SizedBox(
                height: Constants.tinyBoxHeight.h,
              ),
              Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomAd(),
                    ),
                    Expanded(
                      child: CustomAd(),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: Constants.tinyBoxHeight.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Featured_Categorise'.tr(),
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '1/2',
                    style: TextStyle(fontSize: 12),
                  )
                ],
              ),
              SizedBox(
                height: Constants.tinyBoxHeight.h,
              ),
              SizedBox(
                height: 260.h,
                child: PageView.builder(
                  controller:
                      appProvider.pageControllerH, //
                  itemCount:pageCount,
                  itemBuilder: (context, PageIndex) {
                    return GridView.builder(
                      itemCount: 6,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                      ),
                      itemBuilder: (context, index) {
                        int actualindex = PageIndex * (6) + index;
                        if (actualindex >=
                           appProvider
                                .categories
                                .length) {
                          return Container();
                        }
                        final item = appProvider
                            .categories[actualindex];
                        return Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                      color: const Color.fromARGB(
                                          255, 212, 210, 210),
                                      blurRadius: 3)
                                ]),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.network(
                                  "${HttpService.service.BASE_URL}/${item.url}",
                                  width: 70,
                                  height: 70,
                                ),
                                Text("${item.name}")
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              SmoothPageIndicator(
                controller: appProvider.pageControllerH,
                count: pageCount,
                effect: ExpandingDotsEffect(
                    dotColor: Colors.grey,
                    activeDotColor: Colors.amber,
                    dotWidth: 6,
                    dotHeight: 6),
              )
            ],
          ),
        ),
      ),
    );
  }
}
