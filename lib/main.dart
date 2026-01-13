import 'package:flutter/material.dart';
import 'package:meta_ai/recordUser.dart';



void main() {
  User newUser=User(name: 'mohamme',email: 'mohammed@gmail.com',password: '12345');
  runApp(MetaAI(users: [newUser],));
}

class MetaAI extends StatelessWidget {
  final List<User> users;
  MetaAI({required this.users});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Recorduser(users: users),
    );
  }
}