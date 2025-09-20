import 'package:flutter/material.dart';


class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      title:Text('wallpapers'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Container(
              color: Colors.blue,
              width: double.infinity,
              height: 140,
            ),
          ),
          Expanded(
            child:GridView.builder(
              // itemCount: ,
              padding: EdgeInsets.all(5),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 2,
                childAspectRatio: 2/3,
                mainAxisSpacing: 2,
              ),
              itemBuilder: (context , index){
                return Container(
                  color: Colors.blue,
                );
              },
            ),
          ),

        ],
      ),
    );
  }
}
