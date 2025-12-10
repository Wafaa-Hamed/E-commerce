import 'package:flutter/material.dart';
import 'package:flutter_app/Providers/AppProvider.dart';
import 'package:flutter_app/Services/HttpService.dart';
import 'package:flutter_app/Ui/Screens/details.dart';
import 'package:provider/provider.dart';
// showSearch(context: context, delegate: SearchWidget());

class SearchWidget extends SearchDelegate {
  final String initialQuery;
  SearchWidget({this.initialQuery = ''}){
    query=initialQuery;
  }
  @override
  List<Widget>? buildActions(BuildContext context) {

    return [
      IconButton(
          onPressed: () {
            query = '';
          },
          icon: Icon(Icons.clear))
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
        onPressed: () => Navigator.of(context).pop(),
        icon: Icon(Icons.arrow_back));
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = Provider.of<AppProvider>(context, listen: false)
        .products
        .where((e) => e.name!.toLowerCase().contains(query.toLowerCase()))
        .toList();
    if (results.isEmpty) {
      return Center(child: Text("nothings  😢"));
    }
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final product = results[index];
        return Card(
          child: ListTile(
            leading: Image.network(
              "${HttpService.service.BASE_URL}/${product.url}",
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
            title: Text(product.name ?? ""),
            subtitle: Text("${product.price}"),
            onTap: () {
              Navigator.of(context).push(
                PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (_, __, ___) => Details(data: product),
                ),
              );
            },
          ),
        );
      },
    );
    // throw UnimplementedError();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context, listen: false);

    final suggestions = appProvider.products
        .where((p) => p.name!.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        final product = suggestions[index];
        return ListTile(
          title: Text(product.name ?? ""),
          onTap: () {
            query = product.name ?? '';
            showResults(context);
          },
        );
      },
    );
  }
}
