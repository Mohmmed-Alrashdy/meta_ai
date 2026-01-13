import 'package:flutter/material.dart';
import 'package:meta_ai/home.dart';
import 'package:meta_ai/Chat.dart';
import 'package:meta_ai/Devices.dart';


class MyBottom extends StatelessWidget {
  const MyBottom({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
            backgroundColor: Colors.black,
            items:[
                BottomNavigationBarItem(icon: IconButton(onPressed: ()
               {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Home()));
                    //ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("مرحبا في Meta AI"))); 
                } ,icon: Icon(Icons.smart_display,color: Colors.white,size: 30)),label: ""),
              BottomNavigationBarItem(icon: IconButton(onPressed: ()
               {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Chat()));
                    //ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("مرحبا في Meta AI"))); 
                } ,icon: Icon(Icons.circle_outlined,color: const Color.fromARGB(255, 85, 74, 198),size: 30)),label: ""),
                BottomNavigationBarItem(icon: IconButton(onPressed: ()
               {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Devices()));
                    //ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("مرحبا في Meta AI"))); 
                } ,icon: Icon(Icons.auto_awesome,color: Colors.white,size: 30)),label: ""),


              // BottomNavigationBarItem(icon: Icon(Icons.circle_outlined,color: const Color.fromARGB(255, 85, 74, 198),size: 30,),label: ""),
              // BottomNavigationBarItem(icon: Icon(Icons.auto_awesome,color: Colors.white,size: 30,),label: ""),
                      
            ],
        );
  }
}