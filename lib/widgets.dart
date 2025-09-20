import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/searchpage.dart';

import 'Modals/searchModal.dart';
import 'apisHeplper.dart';

class SearchWidget extends StatelessWidget {
  TextEditingController _searchController = TextEditingController();
   SearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
            hintText: 'Search here',
            suffixIcon:IconButton(
              onPressed: ()async{
                String text = _searchController.text;
                SearchModal data=  await getSearchData(text);
                  Navigator.of(context).push(MaterialPageRoute(builder:(context)=>SearchPage(searchdata: data,)));
              },
              icon: Icon(Icons.search),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
            )
        ),
      ),
    );
  }
}
