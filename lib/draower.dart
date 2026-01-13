import 'package:flutter/material.dart';
import 'package:meta_ai/Chat.dart';
import 'package:meta_ai/Devices.dart';
import 'package:meta_ai/home.dart';
import 'package:meta_ai/loginMetaAI.dart';
// import 'package:meta_ai/home.dart';
// import 'package:meta_ai/Chat.dart';
// import 'package:meta_ai/Devices.dart';

class Mydraower extends StatelessWidget {
  const Mydraower({super.key});

  ListTile menu(BuildContext context,text,icon,page){
    return ListTile(title:  Text(text,style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                ),),leading: Icon(icon,color: Colors.white,),onTap: (){
                                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>page,));
                                },
                                );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
          margin: EdgeInsets.only(top: 70),
          child: Drawer(
             width: MediaQuery.of(context).size.width/1.5,
            backgroundColor: Colors.black,
            child: ListView(
              children: [
                

                   menu(context,"Vibes", Icons.smart_display, Home()),             
                   menu(context,"Chat", Icons.circle_outlined, Chat()),
                   menu(context,"Devices", Icons.auto_awesome, Devices()),
                   menu(context,"main Page", Icons.exit_to_app, Loginmetaai(users: [],)),

                   


              ],
            ),
            
          ),
        );
  }
}