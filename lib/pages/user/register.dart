// ignore_for_file: deprecated_member_use, unnecessary_null_comparison, unused_local_variable, use_key_in_widget_constructors

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intelligent_eye/pages/role.dart';
import 'package:intelligent_eye/pages/user/login.dart';
import 'package:intelligent_eye/pages/user/profileUpdateAdd.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Register extends StatefulWidget {
  @override
  _RegisterState createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _formKey = GlobalKey<FormState>();
  final firestoreInstance = FirebaseFirestore.instance;
  static String email = '';
  String password = '';
  bool _obscureText = true;

  bool chk = false;

  void showInSnackBar(String value) {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //color: Colors.amber,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/img/bckgrnd.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken),
          ),
        ),
        child: ListView(
          children: [
            Column(
              children: [
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 50.0,
                      ),
                      Image.asset(
                        "images/Icons/main.png",
                        fit: BoxFit.cover,
                        height: 200,
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),
                      const Text(
                        "User Sign Up",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16.0, horizontal: 32.0),
                        child: Column(
                          children: [
                            TextFormField(
                              onChanged: (val) {
                                setState(() => email = val);
                              },
                              validator: (val) {
                                String p =
                                    r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
                                RegExp regExp = RegExp(p);
                                if (val == null || val.isEmpty) {
                                  return "Please Enter Email";
                                } else if (!regExp.hasMatch(val)) {
                                  return "Please Enter Valid Email";
                                } else {
                                  return null;
                                }
                              },
                              decoration: const InputDecoration(
                                  hintText: "Enter Email", labelText: "Email"),
                            ),
                            TextFormField(
                              onChanged: (val) {
                                setState(() => password = val);
                              },
                              validator: (val) {
                                if (val!.isEmpty || val == null) {
                                  return "Please Enter Your Password";
                                } else if (val.length < 7) {
                                  return "Password should be of atleast Length 8";
                                }
                                return null;
                              },
                              obscureText: _obscureText,
                              decoration: InputDecoration(
                                  hintText: "Enter Password", labelText: "Password",
                                suffixIcon: IconButton(
                                    icon: Icon(
                                        _obscureText ? Icons.visibility_off : Icons.visibility),
                                    onPressed: () {
                                      setState(() {
                                        _obscureText = !_obscureText;
                                      });
                                    }
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 20.0,
                            ),
                            SizedBox(
                              height: 50.0,
                              child: RaisedButton(
                                onPressed: () async {
                                  if (_formKey.currentState!.validate()) {
                                    chk = true;
                                    try {
                                      UserCredential userCredential = await FirebaseAuth
                                          .instance
                                          .createUserWithEmailAndPassword(
                                              email: email, password: password);
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  ProfileUpdateAdd(email)));
                                      chk = false;
                                      Fluttertoast.showToast(
                                          msg: "Account has been created Successfully!",
                                          toastLength: Toast.LENGTH_SHORT,
                                          gravity: ToastGravity.BOTTOM,
                                          backgroundColor: Colors.black45,
                                          textColor: Colors.white);
                                    } on FirebaseAuthException catch (e) {
                                      chk = false;
                                      if (e.code == "weak-password") {
                                        Fluttertoast.showToast(
                                            msg: "Please Enter a Strong Password.",
                                            toastLength: Toast.LENGTH_SHORT,
                                            gravity: ToastGravity.BOTTOM,
                                            backgroundColor: Colors.black45,
                                            textColor: Colors.white);
                                      } else if (e.code == "email-already-in-use") {
                                        Fluttertoast.showToast(
                                            msg: "Account Already Exists.",
                                            toastLength: Toast.LENGTH_SHORT,
                                            gravity: ToastGravity.BOTTOM,
                                            backgroundColor: Colors.black45,
                                            textColor: Colors.white);
                                      }
                                    }
                                  }
                                },
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(80.0)),
                                padding: const EdgeInsets.all(0.0),
                                child: Ink(
                                  decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [Color(0xff374ABE), Color(0xff64B6FF)],
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                      ),
                                      borderRadius: BorderRadius.circular(30.0)),
                                  child: Container(
                                    constraints: const BoxConstraints(
                                        maxWidth: 200.0, minHeight: 50.0),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      "Register",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 30.0,
                            ),
                            TextButton(
                                child: const Text('Select Role'),
                                onPressed: () async {
                                  Navigator.push(context,
                                      MaterialPageRoute(builder: (context) => RolePage()));
                                }),
                            TextButton(
                                child: const Text('Already a User! Sign In'),
                                onPressed: () async {
                                  Navigator.push(context,
                                      MaterialPageRoute(builder: (context) => userLogin()));
                                })
                          ],
                        ),
                      )
                    ],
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
