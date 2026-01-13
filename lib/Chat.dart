import 'package:flutter/material.dart';
import 'package:meta_ai/draower.dart';
import 'package:meta_ai/fouttur.dart';
import 'package:meta_ai/ChatMessage.dart';


class Chat extends StatelessWidget {
  const Chat({super.key});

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
        
        body: Container(
          color: Colors.white,
          child: ChatMessage1()),



      bottomNavigationBar:MyBottom(),


      
        

    );
  }

  
}