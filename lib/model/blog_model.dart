import 'dart:convert';

BlogModel blogModelFromJson(String str)=> BlogModel.fromJson(json.decode(str));

String blogModelToJson (BlogModel blog)=>json.encode(blog);

class BlogModel {
   int userId;
   int id ;
   String title;
   String body;

   BlogModel({required this.id ,required this.body, required this.title, required this.userId});

   factory BlogModel.fromJson(Map<String, dynamic> json)=> BlogModel(
    id: json['id'],
    userId:json['userId'], 
      title: json['title'],
    body: json["body"]);

    Map<String, dynamic> toJson()=>{
      "userId":userId,
      "id":id,
      "title": title,
      "body":body
    };
}

