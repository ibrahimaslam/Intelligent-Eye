// ignore_for_file: deprecated_member_use, use_key_in_widget_constructors

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intelligent_eye/pages/user/profileUpdate.dart';


class GetUserName extends StatelessWidget {
  final String documentId;
  const GetUserName(this.documentId);
  ListTile _tile(String title, String subtitle) {
    return ListTile(
      title: Text(title,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 20,
          )),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          fontSize: 18,
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    CollectionReference users = FirebaseFirestore.instance.collection('users');

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Profile"),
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
            child: Column(
          children: [
            const SizedBox(
              height: 20,
            ),
            SizedBox(
              height: 460,
              child: FutureBuilder<DocumentSnapshot>(
                future: users.doc(documentId).get(),
                builder: (BuildContext context,
                    AsyncSnapshot<DocumentSnapshot> snapshot) {
                  if (snapshot.hasError) {
                    return const Center(child: Text("Something went wrong", style: TextStyle(fontSize: 13),textAlign: TextAlign.center,));
                  }

                  if (snapshot.hasData && !snapshot.data!.exists) {
                    return const Center(child: Text("Document does not exist", style: TextStyle(fontSize: 13),textAlign: TextAlign.center,));
                  }

                  if (snapshot.connectionState == ConnectionState.done) {
                    Map<String, dynamic> data =
                        snapshot.data!.data() as Map<String, dynamic>;

                    DateTime dateTime = DateTime.parse(data["dob"].toDate().toString());
                    String formattedDateTime = DateFormat('dd-MMM-yyyy').format(dateTime);
                    return ListView(
                      children: [
                        const Divider(),
                        _tile('Name:', '${data['fullname']}'),
                        const Divider(),
                        _tile('Home Address:', '${data['address']}'),
                        const Divider(),
                        _tile('Phone Number:', '${data['phone']}'),
                        const Divider(),
                        _tile('Gender:', '${data['gender']}'),
                        const Divider(),

                        _tile('Date of Birth Number:' , formattedDateTime),
                      ],
                    );

                  }

                  return const Center(child: Text("loading...", style: TextStyle(fontSize: 13),textAlign: TextAlign.center,));
                },
              ),
            ),
            SizedBox(
              height: 50.0,
              child: RaisedButton(
                onPressed: () async {
                  var firebaseUser = FirebaseAuth.instance.currentUser;
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProfileUpdate(firebaseUser!.uid)),
                  );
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
                    constraints: const BoxConstraints(maxWidth: 150.0, minHeight: 20.0),
                    alignment: Alignment.center,
                    child: const Text(
                      "Edit",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white,fontSize: 18),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 20.0,
            ),

          ],
        )),
      ),
    );
  }
}

//
// class Profile extends StatefulWidget {
//   const Profile({Key? key}) : super(key: key);
//
//   @override
//   _ProfileState createState() => _ProfileState();
// }
//
// class _ProfileState extends State<Profile> {
//   final firestoreInstance = FirebaseFirestore.instance;
//   final _formKey = GlobalKey<FormState>();
//   final String documentId;
//   Profile(this.documentId);
//   String email = '';
//   String password = '';
//   String phone = '';
//   String address = '';
//   String gender = '';
//   String dob = '';
//   @override
//   Widget build(BuildContext context) {
//     CollectionReference users = FirebaseFirestore.instance.collection('users');
//     void _onPressed() {
//       final firebaseUser = FirebaseAuth.instance.currentUser;
//       firestoreInstance
//           .collection("users")
//           .doc(firebaseUser!.uid)
//           .get()
//           .then((value) {
//         print(value.data()!['email']);
//       });
//     }
//
//     return Scaffold(
//       //color: Colors.amber,
//       appBar: AppBar(
//         title: Text("User Profile"),
//       ),
//       body: Center(
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               SizedBox(
//                 height: 100.0,
//               ),
//               SizedBox(
//                 height: 20.0,
//               ),
//               Text(
//                 "Profile",
//                 style: TextStyle(
//                   fontSize: 28,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(
//                 height: 20.0,
//               ),
//               build(context)
//               Padding(
//                 padding: const EdgeInsets.symmetric(
//                     vertical: 16.0, horizontal: 32.0),
//                 child: Column(
//
//                   children: [
//
//                     TextFormField(
//
//                       initialValue: _onPressed,
//                       onChanged: (val) {
//                         setState(() => email = val);
//                       },
//                       validator: (val) {
//                         String p =
//                             r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
//                         RegExp regExp = new RegExp(p);
//                         if (val == null || val.isEmpty) {
//                           return "Please Enter Email";
//                         } else if (!regExp.hasMatch(val)) {
//                           return "Please Enter Valid Email";
//                         } else {
//                           return null;
//                         }
//                       },
//                       decoration: InputDecoration(
//                           hintText: "Enter Email", labelText: "Email"),
//                     ),
//
//                     TextFormField(
//                       onChanged: (val) {
//                         setState(() => password = val);
//                       },
//                       validator: (val) {
//                         if (val!.isEmpty || val == null) {
//                           return "Please Enter Your Password";
//                         } else if (val.length < 7) {
//                           return "Password should be of atleast Length 8";
//                         }
//                       },
//                       obscureText: true,
//                       decoration: InputDecoration(
//                           hintText: "Enter Password", labelText: "Password"),
//                     ),
//                     TextFormField(
//                       onChanged: (val) {
//                         setState(() => phone = val);
//                       },
//                       decoration: InputDecoration(
//                           hintText: "Enter Phone", labelText: "Phone"),
//                     ),
//                     TextFormField(
//                       onChanged: (val) {
//                         setState(() => address = val);
//                       },
//                       decoration: InputDecoration(
//                           hintText: "Enter Address", labelText: "Address"),
//                     ),
//                     TextFormField(
//                       onChanged: (val) {
//                         setState(() => gender = val);
//                       },
//                       decoration: InputDecoration(
//                           hintText: "Select Your Gender", labelText: "Gender"),
//                     ),
//                     TextFormField(
//                       onChanged: (val) {
//                         setState(() => dob = val);
//                       },
//                       decoration: InputDecoration(
//                           hintText: "Enter Your Date of Birth",
//                           labelText: "DOB"),
//                     ),
//                     SizedBox(
//                       height: 50.0,
//                     ),
//                     Container(
//                       height: 50.0,
//                       child: RaisedButton(
//                         onPressed: () async {
//                           Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                   builder: (context) => ProfileUpdate()));
//                         },
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(80.0)),
//                         padding: EdgeInsets.all(0.0),
//                         child: Ink(
//                           decoration: BoxDecoration(
//                               gradient: LinearGradient(
//                                 colors: [Color(0xff374ABE), Color(0xff64B6FF)],
//                                 begin: Alignment.centerLeft,
//                                 end: Alignment.centerRight,
//                               ),
//                               borderRadius: BorderRadius.circular(30.0)),
//                           child: Container(
//                             constraints: BoxConstraints(
//                                 maxWidth: 200.0, minHeight: 50.0),
//                             alignment: Alignment.center,
//                             child: Text(
//                               "Update Profile",
//                               textAlign: TextAlign.center,
//                               style: TextStyle(color: Colors.white),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
