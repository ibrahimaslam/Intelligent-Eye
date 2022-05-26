// ignore_for_file: non_constant_identifier_names, camel_case_types, use_key_in_widget_constructors

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intelligent_eye/pages/admin/giveLiveAccess.dart';
import 'package:intelligent_eye/pages/admin/registerNewAdmin.dart';
import 'package:intelligent_eye/pages/admin/regusers.dart';
import 'package:intelligent_eye/pages/admin/usermessages.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intelligent_eye/utils/const.dart';
import 'login.dart';

class STATIC
{
  static String Name="";
  static String email="";
}


class adminHome extends StatefulWidget {

  @override
  State<adminHome> createState() => _adminHomeState();
}

class _adminHomeState extends State<adminHome> {
  String url='https://youtu.be/rnEIbbUaTh0';



  // final String name = 'Mohasin';
  Logout(BuildContext context) {
    FirebaseAuth.instance.signOut();
    Constants.prefs!.setString("UserType", "");
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => adminLogin()));
  }

  Widget _createHeader() {
    return DrawerHeader(
        margin: EdgeInsets.zero,
        padding: EdgeInsets.zero,
        decoration: const BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.fill,
                image:  AssetImage('assets/img/drawer_header_background.png'))),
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
                        const SizedBox(height: 25,),

                        Text('\u{1F464} ${STATIC.Name}', style: const TextStyle(fontSize: 20),textAlign: TextAlign.center,),
                        Text(STATIC.email, style: const TextStyle(fontSize: 13),textAlign: TextAlign.center,),
                      ],
                    ),

                  ),

                ],
              )),
        ]));
  }

  Widget _createDrawerItem(
      {required IconData icon, required String text, required GestureTapCallback onTap}) {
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
    var var1=await FirebaseFirestore.instance.collection("admin").doc(user?.uid).get();

    setState(() {
      STATIC.Name=var1.data()!['fullname'];
      STATIC.email=var1.data()!['userLogin'];

    });
  }

  @override
  Widget build(BuildContext context) {
    getuserinfo();
    return Scaffold(
        //backgroundColor: Colors.limeAccent[100],
        appBar: AppBar(
          title: const Text('Intelligent Eye'),
          // backgroundColor: Colors.amberAccent,
        ),

        drawer: Drawer(
          // Add a ListView to the drawer. This ensures the user can scroll
          // through the options in the drawer if there isn't enough vertical
          // space to fit everything.
          child: ListView(
            // Important: Remove any padding from the ListView.
            padding: EdgeInsets.zero,
            children: [

              _createHeader(),
          _createDrawerItem(icon: Icons.contacts,text: 'Registered Users', onTap: () {
            Navigator.push(context,
              MaterialPageRoute(builder: (context) => GetUserName()),
            ); },),
          _createDrawerItem(icon: Icons.live_tv, text: 'Give Access', onTap: () {
            Navigator.push(context,
              MaterialPageRoute(builder: (context) => giveLiveAccess()),
            );
          },),
          _createDrawerItem(icon: Icons.message_sharp, text: 'Messages', onTap: () {
            Navigator.push(context,
              MaterialPageRoute(builder: (context) => usermessages()),
            );
          },),
          _createDrawerItem(icon: Icons.person_add_alt, text: 'Add Admin', onTap: () {
            Navigator.push(context,
              MaterialPageRoute(builder: (context) => RegisterNewAdmin()),
            );
          },),
          _createDrawerItem(icon: Icons.logout, text: 'Sign Out', onTap: () {
            Logout(context);
          },),


            ],
          ),
        ),

        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: const AssetImage('assets/img/bckgrnd.png'),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.2), BlendMode.darken),
            ),
          ),
          child: Center(
            child: ListView(
              children: [
               Column(
                children: [
                  const SizedBox(
                    height: 35.0,
                  ),
                  SizedBox(
                    height: 30,
                    child: Text('Welcome ${STATIC.Name}', style: const TextStyle(fontSize: 25,fontWeight: FontWeight.w700),textAlign: TextAlign.center,),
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
                              colors: [Color(0xff374ABE),  Color(0xff64B6FF)],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'images/Icons/user.png',
                                width: 60,
                                height: 60,
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              const Text(
                                'Users',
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
                            MaterialPageRoute(builder: (context) => GetUserName()),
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
                              colors: [Color(0xff374ABE),  Color(0xff64B6FF)],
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
                                'Give Access',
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
                            MaterialPageRoute(builder: (context) => giveLiveAccess()),
                          );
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
                              colors: [ Color(0xff374ABE),  Color(0xff64B6FF)],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'images/Icons/umsg.png',
                                width: 60,
                                height: 60,
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              const Text(
                                'Messages',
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
                                  builder: (context) => usermessages()));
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
                                'images/Icons/addAdmin.png',
                                width: 60,
                                height: 60,
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              const Text(
                                'Add Admin',
                                textAlign: TextAlign.center,
                                style:  TextStyle(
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
                                builder: (context) => RegisterNewAdmin()),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
          ],
            ),
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.blue[800],
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white.withOpacity(.60),
          selectedFontSize: 14,
          unselectedFontSize: 14,
          onTap: (value) async {
            // Respond to item press.

            if (value == 0) {
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => GetUserName()));
            } else if (value == 1) {
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => giveLiveAccess()));
            } else if (value == 2) {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => usermessages()));
            } else if (value == 3) {
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => RegisterNewAdmin()));
            }
          },
          items: const [
            BottomNavigationBarItem(
              label: 'Users',
              icon: Icon(Icons.people),
            ),
            BottomNavigationBarItem(
              label: 'Access',
              icon: Icon(Icons.live_tv),
            ),
            BottomNavigationBarItem(
              label: 'Messages',
              icon: Icon(Icons.message),
            ),
            BottomNavigationBarItem(
              label: 'Add Admin',
              icon: Icon(Icons.person_add_alt),
            ),
          ],
        )
    );
  }
}
