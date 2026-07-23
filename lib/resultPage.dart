import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final String name;
  final String surname;
  final String phone;
  final String email;
  final String login;
  final telegramBlue = Color(0xFF2AABEE);

  ResultPage({
    super.key,
    required this.name,
    required this.surname,
    required this.phone,
    required this.email,
    required this.login,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 210, 248, 248),
      
      appBar: AppBar(
        
        backgroundColor: const Color.fromARGB(255, 210, 248, 248),
        title: Text('Данные пользователя'),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            SizedBox(height: 18,),
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.blue,
              child: Text(
                '${name[0]}',
                style: TextStyle(
                  fontSize: 46,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 16),

            Padding(
              padding: EdgeInsets.only(left: 20),
              child: Row(
                children: [
                  Icon(Icons.person, color: Colors.blueAccent,),
                  SizedBox(width: 8),
                  Text('Имя: $name', style: TextStyle(fontWeight: FontWeight.w500),),
                ],
              ),
            ),

            SizedBox(height: 12),
            Padding(
              padding: EdgeInsets.only(left: 20),
              child: Row(
                children: [
                  Icon(Icons.badge, color: Colors.blueAccent,),
                  SizedBox(width: 8),
                  Text('Фамилия: $surname', style: TextStyle(fontWeight: FontWeight.w500),),
                ],
              ),
            ),

            SizedBox(height: 12),
            Padding(
              padding: EdgeInsets.only(left: 20),
              child: Row(
                children: [
                  Icon(Icons.phone, color: Colors.blueAccent,),
                  SizedBox(width: 8),
                  Text('Телефон: $phone'),
                ],
              ),
            ),

            SizedBox(height: 12),

            Padding(
              padding: EdgeInsets.only(left: 20),
              child: Row(
                children: [
                  Icon(Icons.email, color: Colors.blueAccent,),
                  SizedBox(width: 8),
                  Text('Email: $email'),
                ],
              ),
            ),

            SizedBox(height: 12),

            Padding(
              padding: EdgeInsets.only(left: 20),
              child: Row(
                children: [
                  Icon(Icons.account_circle, color: Colors.blueAccent,),
                  SizedBox(width: 8),
                  Text('Логин: $login'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
