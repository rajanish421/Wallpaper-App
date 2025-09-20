import 'package:flutter/material.dart';
import 'package:news_app/apisHeplper.dart';
import 'package:news_app/detailsPage.dart';
import 'package:news_app/widgets.dart';

import 'Modals/searchModal.dart';
class SearchPage extends StatefulWidget {
  SearchModal searchdata;
   SearchPage({super.key,required this.searchdata});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getSearchData(searchController.text);
  }
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    print('object');
    print(widget.searchdata.photos);
    return Scaffold(
      appBar: AppBar(
        title: Text('Wallpaper'),
      ),
      body: Column(
        children: [
          SearchWidget(),
          Expanded(
            child: FutureBuilder(
              future: getSearchData(searchController.text),
              builder: (context,AsyncSnapshot<SearchModal> snapshot) {
                if(snapshot.connectionState==ConnectionState.waiting){
                  return Center(child: CircularProgressIndicator());
                }else{
                  print(snapshot.data);
                  if(!snapshot.hasData || snapshot.data!.photos!.length<1){
                    return Center(child: Text('Image not found'));
                  }else{
                    print(snapshot.data!.photos);
                    return GridView.builder(
                      itemCount: snapshot.data!.photos!.length,
                      padding: EdgeInsets.all(5),
                      gridDelegate:const  SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 2,
                        childAspectRatio: 2/3,
                        mainAxisSpacing: 2,
                      ),
                      itemBuilder: (context , index){
                        return GestureDetector(
                          onTap: (){
                             Navigator.of(context).push(MaterialPageRoute(builder: (context) => DetailsPage(url: snapshot.data!.photos![index].src!.portrait.toString()),));
                          },
                          child: Container(
                            color: Colors.blue,
                            child: Image.network(snapshot.data!.photos![index].src!.portrait.toString()),
                          ),
                        );
                      },
                    );
                  }
                }
              },

            ),
          ),
        ],
      ),
    );
  }
}
