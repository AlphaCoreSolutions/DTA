import 'package:flutter/material.dart';

class DTA_Info extends StatelessWidget {
  final String allergyImage;
  final String allergyInformation;
  final String allergyDescription;

  DTA_Info({
    required this.allergyImage,
    required this.allergyInformation,
    required this.allergyDescription,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('Detailed Information'),
        backgroundColor: Colors.grey.withOpacity(0.6),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height / 3,
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(allergyImage),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: Container(
                constraints: BoxConstraints(
                  maxWidth: 357, // Adjust the max width as needed
                ),
                child: Text(
                  'عربي',                
                      style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                    color: Color(0xff0e0e0e),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
