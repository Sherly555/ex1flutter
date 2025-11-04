import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exercise 1: Widgets and Layouts',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: Scaffold(
        appBar: AppBar(
          title: Text('Cultural Club'),
          centerTitle: true,
        ),
        body: ClubLayout(),
      ),
    ); 
  }
}

class ClubLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Club Logo
            Image.network(
              'https://upload.wikimedia.org/wikipedia/commons/9/99/Sample_User_Icon.png',
              height: 100,
            ),

            SizedBox(height: 20),

            // Club Name
            Text(
              'Cultural Club',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            // Description
            Text(
              'Welcome to the Cultural Club! We celebrate art, music, and tradition.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),

            SizedBox(height: 20),

            // Icons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.music_note, color: Colors.purple),
                SizedBox(width: 10),
                Icon(Icons.color_lens, color: Colors.orange),
                SizedBox(width: 10),
                Icon(Icons.theater_comedy, color: Colors.green),
              ],
            ),

            SizedBox(height: 30),

            // Button
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Welcome to the Club!")),
                );
              },
              child: Text('Join Now'),
            ),
          ],
        ),
      ),
    );
  }
}

