import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/detailsPage.dart';
import 'package:news_app/searchpage.dart';
import 'package:news_app/widgets.dart';

import 'Modals/curatedmodal.dart';
import 'apisHeplper.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController _searchController = TextEditingController();

@override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  //   getData();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Wallpapers'),
      ),
      body: Column(
        children: [
          SearchWidget(),
          Container(
            color: Colors.black,
            width: double.infinity,
            height: 110,
            child: ListView.builder(
              itemCount: 4,
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.all(10),
                itemBuilder: (context , index){
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    color: Colors.red,
                    width: 120,
                    height: 50,
                  ),
                );
                },
            ),
          ),
          Expanded(
            child: FutureBuilder<Curatedmodal>(
              future: getData(),
              builder: (context,AsyncSnapshot<Curatedmodal> snapshot) {

                if(snapshot.connectionState == ConnectionState.waiting){
                  return const Center(child: CircularProgressIndicator());
                }else{
                  return GridView.builder(
                    itemCount: snapshot.data!.photos!.length,
                    padding:const EdgeInsets.all(5),
                    gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 2,
                      childAspectRatio: 2/3,
                      mainAxisSpacing: 2,
                    ),
                    itemBuilder: (context , index){
                     final url = snapshot.data!.photos![index].src!.portrait.toString();
                      return GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>DetailsPage(url: url)));
                        },
                        child: Container(
                          child: Image.network(snapshot.data!.photos![index].src!.portrait.toString()),
                        ),
                      );
                    },
                  );
                }
              }
            ),
          ),
        ],
      ),
    );
  }
}
