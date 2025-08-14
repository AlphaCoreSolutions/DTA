import 'package:dta/main.dart';
import 'package:flutter/material.dart';
import 'DTA_Info.dart';
import 'Scan.dart';
import 'AIPage.dart';
import 'premium_prev.dart';
import 'UserInformation.dart'; // Import the PremiumPreviewPage

class InfoPage extends StatefulWidget {
  final String selectedUserName;
  final List<String> selectedAllergies;
  final List<String> selectedTolerances;
  final List<String> selectedDiseases;

  InfoPage({
    required this.selectedUserName,
    required this.selectedAllergies,
    required this.selectedTolerances,
    required this.selectedDiseases,
  });

  @override
  _InfoPageState createState() => _InfoPageState();
}

class NavigationDrawer extends StatelessWidget {
  const NavigationDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) => Drawer(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              buildHeader(context),
              buildMenuItems(context),
            ],
          ),
        ),
      );

  Widget buildHeader(BuildContext context) => Material(
        color: Color(0xffd7e5ff),
        child: InkWell(
          onTap: () {},
          child: Container(
            padding: EdgeInsets.only(
              top: 24 + MediaQuery.of(context).padding.top,
              bottom: 24,
            ),
            child: Column(children: const [
              CircleAvatar(
                radius: 52,
                backgroundImage: AssetImage('lib/assets/DTA.png'),
              ),
              Text(
                'DTA_UserName',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              Text(
                'DTA_User@Email.com',
                style: TextStyle(fontSize: 16),
              )
            ]),
          ),
        ),
      );

  Widget buildMenuItems(BuildContext context) => Container(
        padding: const EdgeInsets.all(24),
        color: const Color.fromARGB(255, 114, 179, 211),
        child: Wrap(
          runSpacing: 16,
          children: [
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('User Information'),
              onTap: () {
                // Navigate to the UserInformationPage
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => UserInformationPage(
                      userName: 'DTA_UserName', // Replace with actual user name
                      userEmail:
                          'DTA_User@Email.com', // Replace with actual user email
                      userImage:
                          'lib/assets/DTA.png', // Replace with actual user image path
                      userTier: 'Your Tier', // Replace with actual user tier
                    ),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.auto_awesome),
              title: const Text('AI'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AIPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera),
              title: const Text('Scan'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Scan()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('LogOut'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MainPage()),
                );
              },
            ),
            Text(
              '            Premium only',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color.fromRGBO(255, 215, 120, 1)),
            ),
            const Divider(
              color: Colors.black54,
            ),
            ListTile(
              leading: const Icon(Icons.auto_awesome),
              title: const Text('Premium Preview'),
              onTap: () {
                // Navigate to the PremiumPreviewPage
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PremiumPreviewPage(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.person_pin),
              title: const Text('Nutritionists'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.location_on),
              title: const Text('Store Locations'),
              onTap: () {},
            ),
          ],
        ),
      );
}

class _InfoPageState extends State<InfoPage> {
  String _currentCategory = 'Diseases';

  @override
  Widget build(BuildContext context) {
    List<String> selectedList = [];

    if (_currentCategory == 'Diseases') {
      selectedList = widget.selectedDiseases;
    } else if (_currentCategory == 'Tolerances') {
      selectedList = widget.selectedTolerances;
    } else if (_currentCategory == 'Allergies') {
      selectedList = widget.selectedAllergies;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Info'),
        backgroundColor: Color(0xffd7e5ff),
      ),
      drawer: const NavigationDrawer(),
      body: Container(
        color: Color(0xffd7e5ff),
        child: Column(
          children: [
            SizedBox(height: 5),
            Image.asset('lib/assets/DTA.png', width: 170, height: 170),
            SizedBox(height: 20),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 114, 179, 211),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: ElevatedButton.icon(
                              onPressed: () {
                                // Navigate to the Scan page
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Scan(),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                elevation: 1,
                                side: BorderSide(color: Colors.black),
                              ),
                              icon: Icon(Icons.camera),
                              label: Text(
                                'Scan (Premium)',
                                style: TextStyle(
                                    color: Color.fromRGBO(255, 215, 120, 1),
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            child: ElevatedButton.icon(
                              onPressed: () {
                                // Navigate to the AIPage
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AIPage(),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                elevation: 1,
                                side: BorderSide(color: Colors.black),
                              ),
                              icon: Icon(Icons.auto_awesome),
                              label: Text(
                                'Use AI',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildListButton(context, 'Diseases'),
                        _buildListButton(context, 'Tolerances'),
                        _buildListButton(context, 'Allergies'),
                      ],
                    ),
                    SizedBox(height: 10),
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: _buildList(context, selectedList),
                      ),
                    ),
                    SizedBox(height: 10),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: ElevatedButton(
                        onPressed: () {
                          // Add your functionality for the "Talk to a Nutritionist (Premium)" button here
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          elevation: 1,
                          side: BorderSide(color: Colors.black),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.lock,
                                color: Color.fromRGBO(255, 215, 120, 1)),
                            SizedBox(width: 5),
                            Text(
                              'Talk to a Nutritionist (Premium)',
                              style: TextStyle(
                                  color: Color.fromRGBO(255, 215, 120, 1)),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListButton(BuildContext context, String label) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _currentCategory = label;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        elevation: 1,
        side: BorderSide(color: Colors.black),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildList(BuildContext context, List<String> selectedList) {
    return Container(
      margin: EdgeInsets.all(10),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (String item in selectedList)
              GestureDetector(
                onTap: () {
                  // Navigate to DTA_Info page with detailed information
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DTA_Info(
                        allergyImage:
                            'lib/assets/camera.jpg', // Replace with the actual path
                        allergyInformation:
                            item, // Assuming item is the information
                        allergyDescription:
                            'Description for $item', // Replace with actual description
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: EdgeInsets.symmetric(vertical: 5, horizontal: 7),
                  width: 250,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          'lib/assets/camera.jpg', // Replace with the actual path
                          width: 400,
                          height: 400,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.5),
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(10),
                              bottomRight: Radius.circular(10),
                            ),
                          ),
                          child: Text(
                            item,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Your App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: InfoPage(
        selectedUserName: 'YourUserName',
        selectedAllergies: ['Allergy1', 'Allergy2'],
        selectedTolerances: ['Tolerance1', 'Tolerance2'],
        selectedDiseases: ['Disease1', 'Disease2'],
      ),
    );
  }
}
