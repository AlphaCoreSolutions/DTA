import 'package:flutter/material.dart';

class UserInformationPage extends StatelessWidget {
  final String userName;
  final String userEmail;
  final String userImage;
  final String userTier;

  UserInformationPage({
    required this.userName,
    required this.userEmail,
    required this.userImage,
    required this.userTier,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User Information'),
        backgroundColor: Color(0xffd7e5ff),
      ),
      body: Center(child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            CircleAvatar(
              radius: 52,
              backgroundImage: AssetImage(userImage),
            ),
            SizedBox(height: 20),
            Text(
              userName,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            Text(
              userEmail,
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            _buildTierContainer(userTier),
            // Add other user information here as needed
          ],
        ),
      ),)
    );
  }

  Widget _buildTierContainer(String tier) {
    return Container(
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xffd7e5ff),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            spreadRadius: 3,
            blurRadius: 7,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Unlimited Master',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            'the best tier',
            style: TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}
