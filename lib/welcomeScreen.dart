import 'package:flutter/material.dart';
import 'package:task6/LOGIN.dart';
import 'package:task6/SignUp.dart';

class welcomeScreen extends StatelessWidget {
  const welcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          padding: EdgeInsets.only(top: 300.0),
          child: Column(
            children: [
              Icon(Icons.map, size: 120, color: Colors.deepPurple),
              SizedBox(height: 25),
              Text(
                "Hello!",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: .bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.only(top: 4.0, left: 18.0),
                child: Text(
                  "Best place to write life stories and share your ",
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.grey,
                    fontWeight: .bold,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  top: 3.0,
                  right: 30.0,
                  bottom: 35.0,
                ),
                child: Text(
                  "journey experiences.",
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.grey,
                    fontWeight: .bold,
                  ),
                ),
              ),
              MaterialButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => Login(),));
                },
                child: Container(
                  width: 400,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.deepPurple,
                  ),
                  child: Center(
                    child: Text(
                      "LOGIN",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: .bold,
                        color: Colors.white,
                      ),
                    ),

                  ),
                ),
              ),


              SizedBox(height: 10),
              MaterialButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => Signup(),));
                },
                child: Container(
                  width: 400,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                    border: BoxBorder.all(color: Colors.deepPurple, width: 2.5),
                  ),
                  child: Center(
                    child: Text(
                      "SIGNUP",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: .bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
