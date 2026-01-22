
import 'package:blog_app/model/blog_model.dart';
import 'package:blog_app/provider/blog_provider.dart';
import 'package:blog_app/utils/blog_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

@override
  void initState() {
    
    super.initState();
    getBlogs();
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title, style: TextStyle(fontSize: 30, fontWeight: .bold),),
      ),
      body:Consumer<BlogProvider>(builder:(context, value, child) {
       var allBlogs= value.getBlogs();

        return allBlogs.isNotEmpty? ListView.builder(
          itemCount: allBlogs.length,
          itemBuilder: (context, index) => ListTile(
            leading: Text("${allBlogs[index].id}",  style: TextStyle(fontSize: 20, fontWeight: .w700)),
            title:Text(allBlogs[index].title , style: TextStyle(fontSize: 20 , fontWeight: .w600),),
            subtitle: Text(allBlogs[index].body, style: TextStyle(fontSize: 18),),
        ),) :Center(
          child: Text('No Blog found', style: TextStyle(fontSize: 30, fontWeight: .w700),));
        
      },),
    );
  }
  
  void getBlogs()async {
    List<BlogModel> data = await BlogUtil().getBlog();
    
    context.read<BlogProvider>().getAllBlog(data);
  }
}
