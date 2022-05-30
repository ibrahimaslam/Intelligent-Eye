// ignore_for_file: deprecated_member_use, use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:intelligent_eye/pages/admin/login.dart';
import 'package:intelligent_eye/pages/user/login.dart';
import 'package:url_launcher/url_launcher.dart';

class RolePage extends StatefulWidget {
  @override
  State<RolePage> createState() => _RolePageState();
}

class _RolePageState extends State<RolePage> {
  bool changeButton = false;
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
        child: ListView(
          children: [
            Column(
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
                    "Select Your Role",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 16.0, horizontal: 32.0),
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 60.0,
                        ),
                        SizedBox(
                          height: 50.0,
                          child: RaisedButton(
                            onPressed: () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) => userLogin()));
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
                                constraints:
                                    const BoxConstraints(maxWidth: 200.0, minHeight: 50.0),
                                alignment: Alignment.center,
                                child: const Text(
                                  "User",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: Colors.white,fontSize: 18),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 40.0,
                        ),
                        SizedBox(
                          height: 50.0,
                          child: RaisedButton(
                            onPressed: () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) => adminLogin()));
                            },
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(80.0)),
                            // color: Colors.green,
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
                                constraints:
                                    const BoxConstraints(maxWidth: 200.0),
                                alignment: Alignment.center,
                                child: const Text(
                                  "Admin",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: Colors.white,fontSize: 18),
                                ),
                              ),
                            ),
                          ),
                        ),
                      SizedBox(height: 20,),

                        TextButton(
                            child: const Text("Privacy Policy"),
                            onPressed: () async {
                              final url ='https://pages.flycricket.io/intelligent-eye/privacy.html';
                              if (await canLaunch(url)){
                                await launch(url);
                              }
                            }),
                      ],
                    ),
                  )
                ],
              ),
          ],
        ),
      ),
    );
  }
}
