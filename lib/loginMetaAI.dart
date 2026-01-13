import 'package:flutter/material.dart';
import 'package:meta_ai/home.dart';
import 'package:meta_ai/recordUser.dart';




class Loginmetaai extends StatefulWidget {
  final List<User> users;
   Loginmetaai({required this.users});
   
  @override
  State<Loginmetaai> createState() => _LoginmetaaiState();
}

class _LoginmetaaiState extends State<Loginmetaai> {
  var namecontroller = TextEditingController();
  var passcontroller = TextEditingController();
  String message="";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("تسجيل الدخول"),),
      body: Padding(padding: EdgeInsets.all(16.0),
      child: ListView(
        children: [
          Icon(Icons.person,size: 100,color: Colors.blue,)
,          TextField(
            controller: namecontroller,
            decoration: InputDecoration(
              labelText: "Name",
              prefixIcon: Icon(Icons.person),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30)
              )
            ),
          ),
          SizedBox(height: 10,),
          TextField(
            controller: passcontroller,
            obscureText: true,
            decoration: InputDecoration(
              labelText:"Password", 
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30)
              )
            ),
          ),

          SizedBox(height: 20,),
          ElevatedButton(onPressed: (){
            
            for(var user in widget.users){
              if(user.name == namecontroller.text  && user.password ==passcontroller.text)
              {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Home()));
              }else{
                setState(() {
                  message="تحقق من كلمة المرور او اسم المستخدم";
                });
              }
            }
            namecontroller.text=passcontroller.text='';

          }, child: Text("تسجيل الدخول")),
          SizedBox(height: 20,),
          Text(message,style: TextStyle(color: Colors.red),)
        ],
      ),
      ),

    );
  }
}