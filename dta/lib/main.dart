import 'package:flutter/material.dart';
import 'Login.dart';
import 'RegisterPage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DTA App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MainPage(),
    );
  }
}

class MainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('lib/assets/Untitled Project .jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'DTA',
                    style: TextStyle(
                      fontSize: 120, // Big font size
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const Text(
                    'The Future Of Nutrition',
                    style: TextStyle(
                      fontSize: 35, // Smaller font size
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20), // Space between text and buttons
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 5),
                    child: SizedBox(
                      width: 300, // Fixed width for the buttons
                      child: LoginOptionButton(label: 'Login'),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 5),
                    child: SizedBox(
                      width: 300, // Fixed width for the buttons
                      child: LoginOptionButton(label: 'Register'),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 5),
                    child: SizedBox(
                      width: 300, // Fixed width for the buttons
                      child: LoginOptionButton(label: 'Login as nutritionist'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LoginOptionButton extends StatelessWidget {
  final String label;

  LoginOptionButton({required this.label});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        if (label == 'Login') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => LoginPage()),
          );
        } else if (label == 'Register') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => RegisterPage()),
          );
        } else {
          print('Pressed: $label');
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Color.fromRGBO(100, 248, 253, 0.404),
        elevation: 5,
        side: BorderSide(color: Colors.black),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          label,
          style: TextStyle(
            color: const Color.fromARGB(255, 0, 0, 0),
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
