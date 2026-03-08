import 'package:flutter/material.dart';
import 'package:task6/welcomeScreen.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple.shade600,
        title: Center(
          child: Text(
            "Home",
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: .bold,
            ),
          ),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 280.0, bottom: 20.0),
              child: Icon(Icons.waving_hand, color: Colors.orange, size: 80),
            ),
            Text(
              "You are in!",
              style: TextStyle(
                fontWeight: .bold,
                fontSize: 25,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 25),
            MaterialButton(
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => welcomeScreen()),
                  (route) => false,
                );
              },
              child: Container(
                height: 50,
                width: 130,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: .center,
                  children: [
                    Icon(Icons.logout, size: 25, color: Colors.deepPurple),
                    Text(
                      "Logout",
                      style: TextStyle(
                        fontWeight: .bold,
                        fontSize: 20,
                        color: Colors.deepPurple,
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
