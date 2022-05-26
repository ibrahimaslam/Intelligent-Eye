// ignore_for_file: non_constant_identifier_names, camel_case_types, use_key_in_widget_constructors

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intelligent_eye/pages/user/about.dart';
import 'package:intelligent_eye/pages/user/live.dart';
import 'package:intelligent_eye/pages/user/profile.dart';
import 'package:intelligent_eye/pages/user/sendMessage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intelligent_eye/utils/const.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'login.dart';

class STATIC {
  static String Name = "";
  static String email = "";
  static String VideoURL = "";
}

class userHome extends StatefulWidget {
  // final String documentId;
  // const userHome(this.documentId);

  @override
  State<userHome> createState() => _userHomeState();
}

class _userHomeState extends State<userHome> {
  // String url='https://youtu.be/rnEIbbUaTh0';

  Logout(BuildContext context) {
    FirebaseAuth.instance.signOut();
    Constants.prefs!.setString("UserType", "");
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => userLogin()));
  }

  _createHeader() {
    return DrawerHeader(
        margin: EdgeInsets.zero,
        padding: EdgeInsets.zero,
        decoration: const BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage('assets/img/drawer_header_background.png'))),
        child: Stack(children: <Widget>[
          const Positioned(
            top: 8.0,
            left: 105.0,
            child: CircleAvatar(
              backgroundColor: Colors.white70,
              radius: 40,
              child: CircleAvatar(
                radius: 35,
                backgroundImage: AssetImage('assets/img/user.png'),
              ),
            ),
          ),
          Positioned(
              top: 70.0,
              right: 8.0,
              child: Column(
                children: [
                  SizedBox(
                    height: 100,
                    width: 300,
                    child: ListView(
                      children: [
                        const SizedBox(
                          height: 25,
                        ),
                        Text(
                          STATIC.Name,
                          style: const TextStyle(fontSize: 20),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          STATIC.email,
                          style: const TextStyle(fontSize: 13),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
              )),
        ]));
  }

  Widget _createDrawerItem(
      {required IconData icon,
      required String text,
      required GestureTapCallback onTap}) {
    return ListTile(
      title: Row(
        children: <Widget>[
          Icon(icon),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text(text),
          )
        ],
      ),
      onTap: onTap,
    );
  }

  getuserinfo() async {
    User? user = FirebaseAuth.instance.currentUser;
    var var1 = await FirebaseFirestore.instance
        .collection("users")
        .doc(user?.uid)
        .get();

    setState(() {
      STATIC.Name = var1.data()!['fullname'];
      STATIC.email = var1.data()!['userLogin'];
      STATIC.VideoURL = var1.data()!['VideoURL'];
    });
  }

  @override
  Widget build(BuildContext context) {
    getuserinfo();
    return Scaffold(
        //backgroundColor: Colors.limeAccent[100],
        appBar: AppBar(
          title: const Text('Intelligent Eye'),
          //backgroundColor: Colors.amberAccent,
        ),
        drawer: Drawer(
          // Add a ListView to the drawer. This ensures the user can scroll

          child: ListView(
            // Important: Remove any padding from the ListView.
            padding: EdgeInsets.zero,
            children: [
              // const Divider(),
              // _tile('${data['fullname']}', '${data['userLogin']}'),
              _createHeader(),

              _createDrawerItem(
                icon: Icons.contacts,
                text: 'Profile',
                onTap: () {
                  var firebaseUser = FirebaseAuth.instance.currentUser;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => GetUserName(firebaseUser!.uid)),
                  );
                },
              ),

              _createDrawerItem(
                icon: Icons.live_tv,
                text: 'Live Stream',
                onTap: () {
                  if (STATIC.VideoURL.isEmpty) {
                    var alertStyle = const AlertStyle(
                      animationType: AnimationType.grow,
                      overlayColor: Colors.black87,
                      isCloseButton: true,
                      isOverlayTapDismiss: true,
                      titleStyle:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      descStyle:
                          TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                      animationDuration: Duration(milliseconds: 400),
                    );

                    Alert(
                        context: context,
                        style: alertStyle,
                        title: "Alert!",
                        desc:
                            "Admin has not authorized you for a Live Stream yet.",
                        buttons: [
                          DialogButton(
                            child: const Text(
                              "OK",
                              style:
                                  TextStyle(color: Colors.white, fontSize: 18),
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            color: Colors.blue,
                          ),
                        ]).show();
                  } else {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => Live(STATIC.VideoURL)));
                  }
                },
              ),

              _createDrawerItem(
                icon: Icons.message,
                text: 'Contact Us',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const sendMessage()),
                  );
                },
              ),
              _createDrawerItem(
                icon: Icons.info,
                text: 'About Us',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const About()),
                  );
                },
              ),
              _createDrawerItem(
                icon: Icons.logout,
                text: 'Sign Out',
                onTap: () {
                  Logout(context);
                },
              ),
            ],
          ),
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
              Center(
                child: Column(
                  children: [
                    const SizedBox(
                      height: 35.0,
                    ),
                    SizedBox(
                      height: 30,
                      child: Text(
                        "Welcome ${STATIC.Name}",
                        style: const TextStyle(
                            fontSize: 25, fontWeight: FontWeight.w700),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          child: Container(
                            height: 167,
                            width: 150,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xff374ABE), Color(0xff64B6FF)],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'images/Icons/profile.png',
                                  width: 60,
                                  height: 50,
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                const Text(
                                  'Profile',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                          onTap: () {
                            var firebaseUser =
                                FirebaseAuth.instance.currentUser;
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      GetUserName(firebaseUser!.uid)),
                            );
                          },
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        GestureDetector(
                          child: Container(
                            height: 177,
                            width: 150,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xff374ABE), Color(0xff64B6FF)],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'images/Icons/cam.png',
                                  width: 60,
                                  height: 60,
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                const Text(
                                  'Live',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                          onTap: () {
                            if (STATIC.VideoURL.isEmpty) {
                              var alertStyle = const AlertStyle(
                                animationType: AnimationType.grow,
                                overlayColor: Colors.black87,
                                isCloseButton: true,
                                isOverlayTapDismiss: true,
                                titleStyle: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 18),
                                descStyle: TextStyle(
                                    fontWeight: FontWeight.w500, fontSize: 16),
                                animationDuration: Duration(milliseconds: 400),
                              );

                              Alert(
                                  context: context,
                                  style: alertStyle,
                                  title: "Alert!",
                                  desc:
                                      "Admin has not authorized you for a Live Stream yet.",
                                  buttons: [
                                    DialogButton(
                                      child: const Text(
                                        "OK",
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 18),
                                      ),
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      color: Colors.blue,
                                    ),
                                  ]).show();
                            } else {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          Live(STATIC.VideoURL)));
                            }
                          },
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          child: Container(
                            height: 177,
                            width: 150,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xff374ABE), Color(0xff64B6FF)],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'images/Icons/msg.png',
                                  width: 60,
                                  height: 60,
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                const Text(
                                  'Contact Us',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const sendMessage()));
                          },
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        GestureDetector(
                          child: Container(
                            height: 177,
                            width: 150,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xff374ABE), Color(0xff64B6FF)],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'images/Icons/about.png',
                                  width: 60,
                                  height: 50,
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                const Text(
                                  'About Us',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const About()));
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.blue[800],
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white.withOpacity(.60),
          selectedFontSize: 14,
          unselectedFontSize: 14,
          onTap: (value) {
            // Respond to item press.
            // print(value);
            if (value == 0) {
              var firebaseUser = FirebaseAuth.instance.currentUser;
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => GetUserName(firebaseUser!.uid)),
              );
            } else if (value == 1) {
              if (STATIC.VideoURL.isEmpty) {
                var alertStyle = const AlertStyle(
                  animationType: AnimationType.grow,
                  overlayColor: Colors.black87,
                  isCloseButton: true,
                  isOverlayTapDismiss: true,
                  titleStyle:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  descStyle:
                      TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                  animationDuration: Duration(milliseconds: 400),
                );

                Alert(
                    context: context,
                    style: alertStyle,
                    title: "Alert!",
                    desc: "Admin has not authorized you for a Live Stream yet.",
                    buttons: [
                      DialogButton(
                        child: const Text(
                          "OK",
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        color: Colors.blue,
                      ),
                    ]).show();
              } else {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => Live(STATIC.VideoURL)));
              }
            } else if (value == 2) {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const sendMessage()));
            } else if (value == 3) {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const About()));
            }
          },
          items: const [
            BottomNavigationBarItem(
              label: 'Profile',
              icon: Icon(Icons.person),
            ),
            BottomNavigationBarItem(
              label: 'Live',
              icon: Icon(Icons.live_tv),
            ),
            BottomNavigationBarItem(
              label: 'Contact',
              icon: Icon(Icons.message_outlined),
            ),
            BottomNavigationBarItem(
              label: 'About',
              icon: Icon(Icons.info),
            ),
          ],
        ));
  }
}
