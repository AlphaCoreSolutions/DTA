import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Login.dart'; // Import the LoginPage

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Register',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      debugShowCheckedModeBanner: false,
      home: RegisterPage(),
    );
  }
}

class RegisterPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(
                  'lib/assets/dairy.jpg', // Replace with the correct path to your image
                  width: MediaQuery.of(context).size.width,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 20,
                  left: 10,
                  child: IconButton(
                    icon: Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Text(
                    'We are happy you\'re joining us!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 5,
                          blurRadius: 7,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        TextFormField(
                          decoration: InputDecoration(
                            labelText: 'Username',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        TextFormField(
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        RegisterForm(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RegisterForm extends StatefulWidget {
  @override
  _RegisterFormState createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  List<String> _commonAllergies = [];
  List<String> _selectedDiseases = [];
  List<String> _selectedIntolerances = [];
  List<String> _selectedAllergies = [];
  List<String> _diseasesList = [
    'GOUT',
    'Peptic Ulcer (PUD)',
    'Hypothyroidism',
    'Hyperthyroidism',
    'Epilepsy',
    'Multiple Sclerosis (MS)'
  ];
  List<String> _intolerancesList = [
    'Lactose Intolerance',
    'Irritable Bowel Syndrome (IBS)',
    'Irritable Bowel Disease (IBD)'
  ];
  List<String> _allergiesList = [
    'Peanuts',
    'Gluten',
    'Shellfish',
    'Soy',
    'Eggs',
    'Fish'
  ];
  List<String> _selectedList = [];

  String _currentSelection = 'Diseases';

  @override
  Widget build(BuildContext context) {
    _selectedList = _getListBySelection();

    return Column(
      children: [
        SizedBox(height: 10),
        Text(
          'Select Type:',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            TransparentButton(
              label: 'Disease',
              onPressed: () {
                setState(() {
                  _currentSelection = 'Diseases';
                });
              },
            ),
            TransparentButton(
              label: 'Intolerance',
              onPressed: () {
                setState(() {
                  _currentSelection = 'Intolerances';
                });
              },
            ),
            TransparentButton(
              label: 'Allergy',
              onPressed: () {
                setState(() {
                  _currentSelection = 'Allergies';
                });
              },
            ),
          ],
        ),
        SizedBox(height: 20),
        Text(
          'Select Common $_currentSelection:',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Container(
          height: 200,
          child: ListView(
            children: _selectedList
                .map(
                  (item) => CheckboxListTile(
                    title: Text(item),
                    value: _getListBySelectionForSaving().contains(item),
                    onChanged: (value) {
                      setState(() {
                        if (value!) {
                          _addSelectedItem(item);
                        } else {
                          _removeSelectedItem(item);
                        }
                      });
                    },
                  ),
                )
                .toList(),
          ),
        ),
        SizedBox(height: 30),
        ElevatedButton(
          onPressed: () async {
            String name = _nameController.text;
            String password = _passwordController.text;

            // Save registration information to shared preferences
            await saveRegistrationInfo(
              name,
              password,
              _commonAllergies,
              _selectedDiseases,
              _selectedIntolerances,
              _selectedAllergies,
              _currentSelection,
            );

            // Navigate to the login page
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => LoginPage()),
            );
          },
          child: Text('Register'),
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

  List<String> _getListBySelection() {
    switch (_currentSelection) {
      case 'Diseases':
        return _diseasesList;
      case 'Intolerances':
        return _intolerancesList;
      case 'Allergies':
        return _allergiesList;
      default:
        return [];
    }
  }

  List<String> _getListBySelectionForSaving() {
    switch (_currentSelection) {
      case 'Diseases':
        return _selectedDiseases;
      case 'Intolerances':
        return _selectedIntolerances;
      case 'Allergies':
        return _selectedAllergies;
      default:
        return [];
    }
  }

  void _addSelectedItem(String item) {
    switch (_currentSelection) {
      case 'Diseases':
        _selectedDiseases.add(item);
        break;
      case 'Intolerances':
        _selectedIntolerances.add(item);
        break;
      case 'Allergies':
        _selectedAllergies.add(item);
        break;
    }
  }

  void _removeSelectedItem(String item) {
    switch (_currentSelection) {
      case 'Diseases':
        _selectedDiseases.remove(item);
        break;
      case 'Intolerances':
        _selectedIntolerances.remove(item);
        break;
      case 'Allergies':
        _selectedAllergies.remove(item);
        break;
    }
  }
}

class TransparentButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  TransparentButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        elevation: 0,
        side: BorderSide(color: Colors.black),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.black,
        ),
      ),
    );
  }
}

Future<void> saveRegistrationInfo(
  String name,
  String password,
  List<String> commonAllergies,
  List<String> selectedDiseases,
  List<String> selectedIntolerances,
  List<String> selectedAllergies,
  String selectedType,
) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setString('username', name);
  await prefs.setString('password', password);
  await prefs.setStringList('commonAllergies', commonAllergies);
  await prefs.setStringList('selectedDiseases', selectedDiseases);
  await prefs.setStringList('selectedIntolerances', selectedIntolerances);
  await prefs.setStringList('selectedAllergies', selectedAllergies);
  await prefs.setString('selectedType', selectedType);
}

Future<Map<String, dynamic>> getRegistrationInfo() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return {
    'username': prefs.getString('username') ?? '',
    'password': prefs.getString('password') ?? '',
    'commonAllergies': prefs.getStringList('commonAllergies') ?? [],
    'selectedDiseases': prefs.getStringList('selectedDiseases') ?? [],
    'selectedIntolerances': prefs.getStringList('selectedIntolerances') ?? [],
    'selectedAllergies': prefs.getStringList('selectedAllergies') ?? [],
    'selectedType': prefs.getString('selectedType') ?? '',
  };
}
