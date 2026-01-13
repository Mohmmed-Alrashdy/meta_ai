import 'package:flutter/material.dart';
import 'package:meta_ai/draower.dart';
import 'package:meta_ai/fouttur.dart';

class Home extends StatelessWidget {
  const Home({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(

        
        appBar: AppBar(
          backgroundColor: Colors.black,
          iconTheme: IconThemeData(
            color: Colors.white, // لون زر القائمة
            size: 24,            // حجم الأيقونة إن رغبت
          ),
        ),
        drawer: Mydraower(),
        body: Container(),

        bottomNavigationBar: MyBottom(),
        

    );
  }
  
}