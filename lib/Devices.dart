import 'package:flutter/material.dart';
import 'package:meta_ai/draower.dart';
import 'package:meta_ai/fouttur.dart';



class Devices extends StatelessWidget {
  const Devices({super.key});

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
          child: Text("مرحبا محمد الراشدي ",style: TextStyle(color: const Color.fromARGB(255, 6, 6, 6),
          fontWeight: FontWeight.bold),),
        ),





        bottomNavigationBar: MyBottom(),
        

    );
  }
  
 
}