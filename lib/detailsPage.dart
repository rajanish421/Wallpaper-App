import 'package:flutter/material.dart';
class DetailsPage extends StatelessWidget {
  String url;
   DetailsPage({super.key,required this.url});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            color: Colors.yellow,
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: Image.network(url,fit: BoxFit.cover,),
          ),
          Positioned(
            bottom: 20,
            left:15,
            right: 15,
            child: MaterialButton(onPressed: (){},
              child: Text('Set Wallpaper'),
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
          ),
        ],
      ),
    );
  }
}
