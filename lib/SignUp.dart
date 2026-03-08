import 'package:flutter/material.dart';
import 'package:task6/Home.dart';
import 'package:task6/LOGIN.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  TextEditingController controller = TextEditingController();

  TextEditingController controller1 = TextEditingController();
  TextEditingController controller2 = TextEditingController();

  bool m = true;
  GlobalKey<FormState> key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: key,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 330.0, bottom: 9.0),
              child: Text(
                "Hi!",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: .bold,
                  fontSize: 35,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 220.0, bottom: 40),
              child: Text(
                "Create a new account",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: .bold,
                  fontSize: 17,
                ),
              ),
            ),TextFormField(
              validator: (val) => val!.length <8? "invalid": null,
              controller: controller2,
              decoration: InputDecoration(
                fillColor: Colors.grey,
                prefixIcon: Icon(Icons.person_3_outlined),
                hintText: "Username",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.black),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.red),
                ),
                enabled: true,
              ),
            ),SizedBox(height: 25),
            TextFormField(
              validator: (value) => EmailValidator(value!).isValidEmail() ? null : "Invalid",
              controller: controller,
              decoration: InputDecoration(
                fillColor: Colors.grey,
                prefixIcon: Icon(Icons.mail_outline_outlined),
                hintText: "Email",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.black),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.red),
                ),
                enabled: true,
              ),
            ),
            SizedBox(height: 25),
            TextFormField(
              validator: (value) => value!.length < 8 ? "Invalid" : null,

              controller: controller1,
              decoration: InputDecoration(
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      m = !m;
                    });
                  },
                  icon: m
                      ? Icon(Icons.visibility)
                      : Icon(Icons.visibility_off_outlined),
                ),
                fillColor: Colors.grey,
                prefixIcon: Icon(Icons.lock_outline),
                hintText: "Password",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.black),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.red),
                ),
                enabled: true,
              ),
              obscureText: m ? false : true,
            ),
            SizedBox(height: 50),

            MaterialButton(
              onPressed: () {
                if (key.currentState!.validate()) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => Home()),
                  );
                }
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
                    "SIGN UP",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: .bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),



            SizedBox(height: 40),
            Row(
              mainAxisAlignment: .center,
              children: [
                Text(
                  "Already have an account?",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: .bold,
                    color: Colors.grey,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                  },
                  child: Text(
                    "Sign in",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: .bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp(
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    ).hasMatch(this);
  }
}
