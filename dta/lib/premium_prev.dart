import 'package:flutter/material.dart';

class PremiumPreviewPage extends StatefulWidget {
  @override
  _PremiumPreviewPageState createState() => _PremiumPreviewPageState();
}

class TierData {
  final String name;
  final String points;
  final String price;
  final String imagePath;
  final Color tierColor;

  TierData({
    required this.name,
    required this.points,
    required this.price,
    required this.imagePath,
    required this.tierColor,
  });
}

class _PremiumPreviewPageState extends State<PremiumPreviewPage> {
  int selectedTier = 2; // Initially set to the second tier
  PageController _pageController = PageController(
    viewportFraction: 0.8,
    initialPage: 1, // Initially set to the second page (zero-based index)
  );

  List<TierData> tierDataList = [
    TierData(
      name: 'Access plus',
      points: 'Points:\n- Feature 1\n- Feature 2\n- Feature 3',
      price: '\$4.99/month',
      imagePath: 'lib/assets/shellfish.jpg',
      tierColor: Color.fromARGB(255, 161, 131, 95),
    ),
    TierData(
      name: 'Power Pro',
      points: 'Points:\n- Feature A\n- Feature B\n- Feature C',
      price: '\$6.99/month',
      imagePath: 'lib/assets/Peanuts.jpg',
      tierColor: Color.fromARGB(192, 192, 192, 192),
    ),
    TierData(
      name: 'Unlimited Master',
      points: 'Points:\n- Feature X\n- Feature Y\n- Feature Z',
      price: '\$9.99/month',
      imagePath: 'lib/assets/Gluten.jpg',
      tierColor: Color.fromARGB(250, 212, 175, 55),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Premium Preview'),
        backgroundColor: const Color.fromARGB(255, 114, 179, 211),
      ),
      body: Container(
        color: const Color.fromARGB(255, 114, 179, 211),
        child: Stack(
          children: [
            PageView.builder(
              itemCount: tierDataList.length,
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  selectedTier = index + 1;
                });
              },
              itemBuilder: (context, index) {
                TierData tierData = tierDataList[index];
                return _buildPremiumContainer(
                  context,
                  index + 1,
                  tierData.name,
                  tierData.points,
                  tierData.price,
                  tierData.imagePath,
                  tierData.tierColor,
                );
              },
            ),
            Positioned(
              right: 250.0,
              top: 300,
              child: IconButton(
                icon: Icon(Icons.keyboard_arrow_left_outlined),
                onPressed: () {
                  _pageController.previousPage(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                },
                iconSize: 180.0, // Adjustable size
              ),
            ),
            Positioned(
              left: 250.0,
              top: 300,
              child: IconButton(
                icon: Icon(Icons.keyboard_arrow_right_outlined),
                onPressed: () {
                  _pageController.nextPage(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                },
                iconSize: 180.0, // Adjustable size
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPremiumContainer(
    BuildContext context,
    int tier,
    String name,
    String points,
    String price,
    String imagePath,
    Color tierColor,
  ) {
    final isSelected = tier == selectedTier;

    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      decoration: BoxDecoration(
        color: tierColor,
        boxShadow: [
          BoxShadow(
            color: Color.fromARGB(255, 36, 36, 36).withOpacity(0.5),
            spreadRadius: 7,
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
        border: Border.all(
          color: tierColor, // Border color matches the tier color
          width: 3.0,
        ),
        borderRadius: BorderRadius.vertical(
          top: isSelected ? Radius.circular(10.0) : Radius.circular(20.0),
          bottom: isSelected ? Radius.circular(10.0) : Radius.circular(20.0),
        ),
      ),
      margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start, // Align content at the top
        children: [
          Container(
            width: double.infinity,
            height: 300,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(
                top: isSelected ? Radius.circular(10.0) : Radius.circular(20),
                bottom: isSelected ? Radius.circular(10.0) : Radius.circular(20.0),
              ),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 50),
          Text(
            name,
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              points,
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 10),
          Text(
            price,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
        ],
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
      title: 'DTA',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: PremiumPreviewPage(),
    );
  }
}
