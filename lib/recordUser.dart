import 'package:flutter/material.dart';
import 'package:meta_ai/home.dart';
import 'package:meta_ai/loginMetaAI.dart';


class User{
  String name='';
  String email='';
  String password='';

  User({required this.name,required this.email,required this.password});


}

class Recorduser extends StatefulWidget {
    final List<User> users;
      Recorduser({required this.users});

  @override
  State<Recorduser> createState() => _RecorduserState();
}

class _RecorduserState extends State<Recorduser> {
  var namecontroller = TextEditingController();
  var emailcontroller = TextEditingController();
  var passcontroller = TextEditingController();
  String message='';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("تسجيل مستخدم جديد"),),
      body:  Container(
        
        child: Padding(padding: EdgeInsets.all(16.0),
            child: ListView(
              children: [
                Icon(Icons.person,size: 100,),
                TextField(controller: namecontroller, decoration: InputDecoration(labelText: "Name", prefixIcon: Icon(Icons.person),border: OutlineInputBorder(borderRadius: BorderRadius.circular(50))),),
                SizedBox(height: 10,),
                TextField(controller: emailcontroller, decoration: InputDecoration( labelText: "Email", prefixIcon: Icon(Icons.email),border: OutlineInputBorder(borderRadius: BorderRadius.circular(50))),),
                SizedBox(height: 10,),
                TextField(controller: passcontroller, obscureText: true, decoration: InputDecoration( labelText:"Password",border: OutlineInputBorder(borderRadius: BorderRadius.circular(50))
                ),),
        
                SizedBox(height: 20,),
                ElevatedButton(onPressed: (){                
                    if(namecontroller.text.isNotEmpty &&  emailcontroller.text.isNotEmpty &&  passcontroller.text.isNotEmpty)
                    {
                      User newUser =new User(name: namecontroller.text, email: emailcontroller.text, password: passcontroller.text);
                      widget.users.add(newUser);
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> Home()));
                      setState(() {
                        
                      });
                    }
                    namecontroller.text=emailcontroller.text=passcontroller.text='';
                  
        
                }, child: Text("تسجيل الدخول")),
                SizedBox(height: 20,),
                Text(message,style: TextStyle(color: Colors.red),)
              ],
            ),
            ),
      ),

    );
  }
}