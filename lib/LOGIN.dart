import 'package:flutter/material.dart';
import 'package:task6/Home.dart';
import 'package:task6/SignUp.dart';

class Login extends StatefulWidget {
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController controller = TextEditingController();

  TextEditingController controller1 = TextEditingController();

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
              padding: const EdgeInsets.only(right: 220.0, bottom: 9.0),
              child: Text(
                "Welcome!",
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
                "Sign in to continue",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: .bold,
                  fontSize: 17,
                ),
              ),
            ),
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
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 250.0, bottom: 20.0),
              child: TextButton(
                onPressed: () {},
                child: Text(
                  "Forgot Password?",
                  style: TextStyle(fontSize: 15, fontWeight: .bold),
                ),
              ),
            ),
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
            SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: Divider(
                    thickness: 2,
                    color: Colors.grey,
                    endIndent: 10,
                    indent: 15,
                  ),
                ),
                Text(
                  "or Social Media Login",
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 15,
                    color: Colors.grey,
                  ),
                ),
                Expanded(
                  child: Divider(
                    thickness: 2,
                    color: Colors.grey,
                    indent: 10,
                    endIndent: 15,
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: .center,
              spacing: 20,
              children: [
                Icon(Icons.g_mobiledata, color: Colors.red, size: 50),
                Icon(Icons.facebook, color: Colors.blue, size: 40),
                Icon(Icons.apple, size: 40),
              ],
            ),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: .center,
              children: [
                Text(
                  "Don’t have an account?",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: .bold,
                    color: Colors.grey,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => Signup()),
                    );
                  },
                  child: Text(
                    "Sign up",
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
