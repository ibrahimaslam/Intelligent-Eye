// ignore_for_file: deprecated_member_use, camel_case_types, use_key_in_widget_constructors, must_be_immutable

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intelligent_eye/pages/admin/home.dart';
import 'package:intl/intl.dart';

class reply extends StatefulWidget {
  String documentID = "";
  reply(String documentid) {
    documentID = documentid;
  }

  final firestoreInstance = FirebaseFirestore.instance;
  User? user = FirebaseAuth.instance.currentUser;

  @override
  _replyState createState() => _replyState();
}

class _replyState extends State<reply> {
  var firebaseUser = FirebaseAuth.instance.currentUser;
  String name = '';
  String message = '';
  User? user = FirebaseAuth.instance.currentUser;
  final _formKey = GlobalKey<FormState>();
  final firestoreInstance = FirebaseFirestore.instance;

  Future<void> uploadingData(String name, String message) async {
    DateTime now = DateTime.now();
    String formattedDate = DateFormat.yMMMd().add_jm().format(now);
    var db=firestoreInstance.collection("replies");
    db.doc(widget.documentID).collection('message_history').add({
        'Name': name,
        'Message': message,
        "uid": user!.uid,
        'createdAt': formattedDate,
    });



    Fluttertoast.showToast(
        msg: "Message Sent",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.black45,
        textColor: Colors.white);
    Navigator.push(
        context, MaterialPageRoute(builder: (context) => adminHome()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Send Reply"),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/img/bckgrnd.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.2), BlendMode.darken),
          ),
        ),
        child: ListView(
          children: [
            Column(
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16.0, horizontal: 32.0),
                        child: Column(
                          children: [
                            TextFormField(
                              onChanged: (val) {
                                setState(() => name = val);
                              },
                              validator: (val) {
                                if (val == null || val.isEmpty) {
                                  return "Please Enter Name";
                                } else {
                                  return null;
                                }
                              },
                              decoration: const InputDecoration(
                                  hintText: "Enter your Name",
                                  labelText: "Name"),
                            ),
                            const SizedBox(
                              height: 25,
                            ),
                            TextFormField(
                              onChanged: (val) {
                                setState(() => message = val);
                              },
                              validator: (val) {
                                if (val == null || val.isEmpty) {
                                  return "Please Enter Message";
                                } else {
                                  return null;
                                }
                              },
                              decoration: const InputDecoration(
                                  isCollapsed: true,
                                  contentPadding: EdgeInsets.all(30),
                                  fillColor: Colors.black54,
                                  filled: true,
                                  hintText: "Enter your Message"),
                            ),
                            const SizedBox(height: 25),
                            SizedBox(
                              height: 50.0,
                              child: RaisedButton(
                                onPressed: () async {
                                  if (_formKey.currentState!.validate()) {
                                    uploadingData(name, message);
                                  }
                                },
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(80.0)),
                                padding: const EdgeInsets.all(0.0),
                                child: Ink(
                                  decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xff374ABE),
                                          Color(0xff64B6FF)
                                        ],
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                      ),
                                      borderRadius:
                                          BorderRadius.circular(30.0)),
                                  child: Container(
                                    constraints: const BoxConstraints(
                                        maxWidth: 200.0, minHeight: 50.0),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      "Send Reply",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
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
