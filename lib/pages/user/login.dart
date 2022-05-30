// ignore_for_file: deprecated_member_use, camel_case_types, unnecessary_null_comparison, use_key_in_widget_constructors

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intelligent_eye/pages/role.dart';
import 'package:intelligent_eye/pages/user/register.dart';
import 'package:intelligent_eye/pages/user/reset.dart';
import 'package:intelligent_eye/pages/user/verifyEmailPageUser.dart';
import 'package:intelligent_eye/utils/const.dart';


class userLogin extends StatefulWidget {
  @override
  State<userLogin> createState() => _userLoginPageState();
}

class _userLoginPageState extends State<userLogin> {
  bool changeButton = false;
  final _formKey = GlobalKey<FormState>();
  final firestoreInstance = FirebaseFirestore.instance;
  String email = '';
  String password = '';
  bool _obscureText = true;
  String role = "";


  @override
  Widget build(BuildContext context) {
    return Material(
      //color: Colors.amber,
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/img/bckgrnd.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken),
          ),
        ),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(
                  height: 100.0,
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
                  "User Login",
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
                            return "Length Must be greater than 7";
                          }
                          // else if(val.contains(RegExp(r'[A-Z]'), 1)){
                          //   return "Invalid Password";
                          // }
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
                              try {
                                try {
                                  await FirebaseAuth.instance
                                      .signInWithEmailAndPassword(email: email, password: password);
                                  User? user = FirebaseAuth.instance.currentUser;
                                  var var1 = await FirebaseFirestore.instance
                                      .collection("users")
                                      .doc(user?.uid)
                                      .get();
                                  role = var1.data()!['role'];

                                  if (role == "user") {
                                    Constants.prefs!.setString("UserType", "User");
                                    Navigator.push(
                                        context, MaterialPageRoute(
                                        builder: (context) =>
                                            const verifyEmailPageUser()));
                                  }
                                } catch (e) {
                                  Fluttertoast.showToast(
                                      msg: "Invalid Email or Password",
                                      toastLength: Toast.LENGTH_SHORT,
                                      gravity: ToastGravity.BOTTOM,
                                      backgroundColor: Colors.black45,
                                      textColor: Colors.white);
                                }

                              } catch (e) {
                                Fluttertoast.showToast(
                                    msg: "Invalid User",
                                    toastLength: Toast.LENGTH_SHORT,
                                    gravity: ToastGravity.BOTTOM,
                                    backgroundColor: Colors.black45,
                                    textColor: Colors.white);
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
                                "Login",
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
                          child: const Text('Forgot Password?'),
                          onPressed: () async {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) => reset()));
                          }),
                      TextButton(
                          child: const Text('Not a User! Sign Up'),
                          onPressed: () async {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) => Register()));
                          }),
                      TextButton(
                          child: const Text('Select Role'),
                          onPressed: () async {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) => RolePage()));
                          }),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
