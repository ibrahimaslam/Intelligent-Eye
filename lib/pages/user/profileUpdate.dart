// ignore_for_file: deprecated_member_use, must_be_immutable, file_names, non_constant_identifier_names, use_key_in_widget_constructors

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intelligent_eye/pages/user/profile.dart';
import 'package:intelligent_eye/pages/user/register.dart';

class ProfileUpdate extends StatefulWidget {
  String uid = "";
  ProfileUpdate(String uid) {
    uid = uid;
  }

  @override
  _ProfileUpdateState createState() => _ProfileUpdateState();
}

class _ProfileUpdateState extends State<ProfileUpdate> {
  Register register = Register();

  late DateTime date = DateTime.now();

  final firestoreInstance = FirebaseFirestore.instance;
  final _formKey = GlobalKey<FormState>();

  String phone = '';
  String address = '';
  String gender = '';
  String Role = "user";
  @override
  Widget build(BuildContext context) {
    void _onPressed() {
      var firebaseUser = FirebaseAuth.instance.currentUser;
      firestoreInstance.collection("users").doc(firebaseUser!.uid).update({
        "phone": phone,
        "address": address,
        "dob": date,
      }).then((_) {

        var firebaseUser = FirebaseAuth.instance.currentUser;
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => GetUserName(firebaseUser!.uid)));
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
      ),
      //color: Colors.amber,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/img/bckgrnd.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.2), BlendMode.darken),
          ),
        ),
        child: ListView(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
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
                            setState(() => phone = val);
                          },
                          validator: (val) {
                            if (val!.isEmpty) {
                              return 'Mobile can\'t be empty';
                            } else if (val.isNotEmpty) {
                              bool mobileValid =
                              RegExp(r'(^(?:[+0]9)?[0-9]{10,12}$)')
                                  .hasMatch(val);
                              return mobileValid ? null : "Invalid mobile";
                            }
                            return null;
                          },
                          decoration: const InputDecoration(
                              hintText: "Enter Phone", labelText: "Phone"),
                        ),
                        TextFormField(
                          onChanged: (val) {
                            setState(() => address = val);
                          },
                          validator: (val) {
                            if (val!.isEmpty) {
                              return 'Address can\'t be empty';
                            }
                            return null;
                          },
                          decoration: const InputDecoration(
                              hintText: "Enter Address", labelText: "Address"),
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        const Text("Select Your Date-of-Birth"),
                        InkWell(
                          child: TextFormField(
                            decoration: InputDecoration(
                                icon: const Icon(
                                  Icons.date_range_rounded,
                                  color: Color(0xff64B6FF),
                                ),
                                border: const OutlineInputBorder(
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(15.0)),
                                ),
                                enabled: false,
                                hintText: "${date.day}/${date.month}/${date.year}"),
                          ),
                          onTap: () async {
                            DateTime? dateNow = await showDatePicker(
                              context: context,
                              initialDate: date,
                              firstDate: DateTime(1940),
                              lastDate: DateTime(2050),
                            );

                            if (dateNow == null) {
                              return;
                            }

                            setState(() {
                              date = dateNow;
                            });
                          },
                        ),
                        // TextFormField(
                        //   //initialValue: ,
                        //   onChanged: (val) {
                        //     setState(() => dob = val);
                        //   },
                        //   validator: (val) {
                        //     if (val!.isEmpty) {
                        //       return 'Address can\'t be empty';
                        //     }
                        //   },
                        //   decoration: InputDecoration(
                        //       hintText: "Enter Your Date of Birth",
                        //       labelText: "DOB"),
                        // ),
                        const SizedBox(
                          height: 50.0,
                        ),
                        SizedBox(
                          height: 50.0,
                          child: RaisedButton(
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                _onPressed();

                                Fluttertoast.showToast(
                                    msg: "Account Information Added Succesfully!",
                                    toastLength: Toast.LENGTH_SHORT,
                                    gravity: ToastGravity.BOTTOM,
                                    backgroundColor: Colors.black45,
                                    textColor: Colors.white);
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
                                  "Submit",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: Colors.white,fontSize: 18),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
