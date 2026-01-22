import 'package:blog_app/model/blog_model.dart';
import 'package:flutter/material.dart';

class BlogProvider extends ChangeNotifier{
  List<BlogModel> _blogList =[];

List<BlogModel> getBlogs()=>_blogList;


  void getAllBlog(List<BlogModel> blogList){
    _blogList = blogList;
    notifyListeners();

  }
}