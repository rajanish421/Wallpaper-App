import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:news_app/Modals/searchModal.dart';

import 'Modals/curatedmodal.dart';


Future<Curatedmodal> getData()async{

 Response res = await http.get(
    headers: {
      'Authorization': 'CSznQtMSBCbD7xFNKaknnZ9nqcvYZDWiVjdvJAbogshApcsMDduEzO90'
    },
     Uri.parse("https://api.pexels.com/v1/curated?per_page=80"),
 );
 var data = jsonDecode(res.body.toString());
 if(res.statusCode==200){
   return Curatedmodal.fromJson(data);
 }else{
    print('error');
    return Curatedmodal.fromJson(data);
 }

}


Future<SearchModal> getSearchData(String search)async{
  var data;
  print('function call');

  Response res = await http.get(
    headers: {
      'Authorization': 'CSznQtMSBCbD7xFNKaknnZ9nqcvYZDWiVjdvJAbogshApcsMDduEzO90'
    },
    Uri.parse("https://api.pexels.com/v1/search?query=$search&per_page=80"),
  );
  if(res.statusCode==200){
    print(res.body);
     data = jsonDecode(res.body.toString());
    return SearchModal.fromJson(data);
  }else{
    print(data.toString());
    return SearchModal.fromJson(data);
  }

}
