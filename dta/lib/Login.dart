import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'Info.dart'; // Import the InfoPage

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      debugShowCheckedModeBanner: false, // Disable the debug banner
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(
                  'lib/assets/dairy.jpg', // Add the correct path to your image here
                  width: MediaQuery.of(context).size.width,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 20,
                  left: 10,
                  child: IconButton(
                    icon: Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      // Navigate back to the main page
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              'Welcome Back',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: LoginForm(),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FaIcon(FontAwesomeIcons.facebook, color: Colors.grey),
                SizedBox(width: 10),
                FaIcon(FontAwesomeIcons.twitter, color: Colors.grey),
                SizedBox(width: 10),
                FaIcon(FontAwesomeIcons.instagram, color: Colors.grey),
              ],
            ),
            SizedBox(height: 20),
            Text(
              '© 2023 DTA Medical App. All rights reserved.',
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class LoginForm extends StatefulWidget {
  @override
  _LoginFormState createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: _nameController,
          decoration: InputDecoration(
            labelText: 'Enter your username',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        SizedBox(height: 10),
        TextFormField(
          controller: _passwordController,
          obscureText: true,
          decoration: InputDecoration(
            labelText: 'Enter your password',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: () async {
            String name = _nameController.text;
            String password = _passwordController.text;

            // Retrieve registration information from shared preferences
            String? storedName = await getStoredUsername();
            String? storedPassword = await getStoredPassword();
            List<String>? storedDiseases =
                await getStoredList('selectedDiseases');
            List<String>? storedIntolerances =
                await getStoredList('selectedIntolerances');
            List<String>? storedAllergies =
                await getStoredList('selectedAllergies');

            // Check if entered credentials match stored registration information
            if (name == storedName && password == storedPassword) {
              // Login successful
              print('Login successful: $name');

              // Navigate to the 'Info' page and pass user information
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => InfoPage(
                    selectedUserName: name,
                    selectedDiseases: storedDiseases ?? [],
                    selectedTolerances: storedIntolerances ?? [],
                    selectedAllergies: storedAllergies ?? [],
                  ),
                ),
              );

              // Clear the text fields after a successful login
              _nameController.clear();
              _passwordController.clear();
            } else {
              // Login failed
              print('Login failed: Invalid credentials');
            }
          },
          child: Text('Sign in'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
          ),
        ),
      ],
    );
  }

  Future<String?> getStoredUsername() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('username');
  }

  Future<String?> getStoredPassword() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('password');
  }

  Future<List<String>?> getStoredList(String key) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(key);
  }
}
