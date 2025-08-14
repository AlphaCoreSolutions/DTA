import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AIPage extends StatefulWidget {
  @override
  _AIPageState createState() => _AIPageState();
}

class _AIPageState extends State<AIPage> {
  TextEditingController userInputController = TextEditingController();
  List<Map<String, dynamic>> chatMessages = [];
  bool isLoading = false;

  Future<void> sendMessage(String message) async {
    setState(() {
      chatMessages.add({'sendBy': 'user', 'message': message});
      isLoading = true;
    });

    try {
      final response = await http.get(
        Uri.parse('https://api.wit.ai/message?v=20240124&q=$message'),
        headers: {
          'Authorization': 'Bearer R7AXXYTEA26N247GKVCYFPR54MNOE2EM',
        },
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse.containsKey('intents')) {
          List<dynamic> intents = jsonResponse['intents'];

          if (intents.isNotEmpty && intents[0].containsKey('name')) {
            String witResponse = intents[0]['name'];
            String responseMessage = '';

            if (witResponse == 'greetings') {
              // Handle greetings intent
              responseMessage = 'Hello! How can I assist you today?';
            } else if (witResponse == 'weather questions') {
              // Handle weather questions intent
              responseMessage = await fetchWeatherInfo();
            } else {
              print('Unhandled Wit.ai intent: $witResponse');
            }

            setState(() {
              chatMessages.add({'sendBy': 'wit.ai', 'message': responseMessage});
            });
          } else {
            print('Wit.ai Error: Response does not contain "name" field in intents');
            throw Exception('Failed to load messages. Unexpected Wit.ai response');
          }
        } else {
          print('Wit.ai Error: Response does not contain "intents" field');
          throw Exception('Failed to load messages. Unexpected Wit.ai response');
        }
      } else {
        print('Wit.ai Error: ${response.statusCode}');
        throw Exception('Failed to load messages. Status code: ${response.statusCode}');
      }
    } catch (error) {
      print('Error: $error');
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<String> fetchWeatherInfo() async {
    // Placeholder function to fetch weather information based on location
    // Replace this with your actual logic to fetch weather data from an API
    // For simplicity, let's assume the location is hardcoded to 'City'
    // Update the API endpoint and parameters based on your weather API
    try {
      final response = await http.get(
        Uri.parse('1094145478378129?location=amman'),
        // Add additional headers or query parameters as needed
      );

      if (response.statusCode == 200) {
        // Parse the response and extract relevant weather information
        // Replace this with your actual logic to parse the weather response
        Map<String, dynamic> weatherData = json.decode(response.body);
        String temperature = weatherData['temperature'].toString();
        String condition = weatherData['condition'];

        return 'The weather in City is currently $temperature°C and $condition.';
      } else {
        print('Weather API Error: ${response.statusCode}');
        throw Exception('Failed to fetch weather information. Status code: ${response.statusCode}');
      }
    } catch (error) {
      print('Error fetching weather information: $error');
      return 'Failed to fetch weather information. Please try again later.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AI Page'),
        backgroundColor: Color.fromARGB(255, 90, 160, 218),
      ),
      body: Container(
        color: Color.fromARGB(255, 90, 160, 218),
        child: Column(
          children: [
            SizedBox(height: 5),
            Image.asset('lib/assets/DTA.png', width: 170, height: 170),
            SizedBox(height: 20),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 189, 189, 189),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 40),
                    Expanded(
                      child: ListView.builder(
                        itemCount: chatMessages.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            title: Align(
                              alignment: chatMessages[index]['sendBy'] == 'user'
                                  ? Alignment.centerLeft
                                  : Alignment.centerRight,
                              child: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: chatMessages[index]['sendBy'] == 'user'
                                      ? Colors.blue
                                      : Colors.green,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  chatMessages[index]['message'],
                                  style: TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: userInputController,
                              decoration: InputDecoration(
                                hintText: 'Type a message...',
                              ),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              sendMessage(userInputController.text);
                              userInputController.clear();
                            },
                            child: Text('Send'),
                          ),
                        ],
                      ),
                    ),
                    if (isLoading)
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CircularProgressIndicator(),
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
  runApp(MaterialApp(
    home: AIPage(),
  ));
}
