import 'dart:convert';

import 'package:blog_app/model/blog_model.dart';
import 'package:http/http.dart'as http;

class BlogUtil {

Future<List<BlogModel>> getBlog ()async{

     List<BlogModel> blogList =[];
    try{
      var request = http.Request("GET", Uri.parse('https://jsonplaceholder.typicode.com/posts'));

      http.StreamedResponse response = await request.send();

      if(response.statusCode ==200){
        // print(await response.stream.bytesToString());

        var rowData = await response.stream.bytesToString();
        List<dynamic> data = jsonDecode(rowData);
        data.forEach((element){
       BlogModel model =  BlogModel.fromJson(element);

       blogList.add(model);

        });
        return blogList;
      }else{
        print(response.reasonPhrase);
        return [];
      }

    }catch (err){
      print('Exception in blog :$err');

      throw err;
    }
  }
}