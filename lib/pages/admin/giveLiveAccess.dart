// ignore_for_file: avoid_types_as_parameter_names, use_key_in_widget_constructors, file_names, must_be_immutable

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intelligent_eye/pages/admin/enterURL.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

// ignore: camel_case_types
class giveLiveAccess extends StatelessWidget {
  // ignore: non_constant_identifier_names
  List UserId = [];
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("All Registered Users"),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/img/bckgrnd.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.2), BlendMode.darken),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: StreamBuilder(
              stream: FirebaseFirestore.instance.collection("users").orderBy('VideoURL').snapshots(),
              builder: (context,
                  AsyncSnapshot<QuerySnapshot<Map<String, dynamic>>> snapshot) {
                if (snapshot.hasData && snapshot.data != null) {
                  if (snapshot.data!.docs.isNotEmpty) {
                    return ListView.separated(
                        // ignore: non_constant_identifier_names
                        itemBuilder: (BuildContext, int index) {

                          // ignore: non_constant_identifier_names
                          Map<String, dynamic> DocumentData =
                              snapshot.data!.docs[index].data();

                          if (DocumentData.isNotEmpty) {
                            if (!UserId.contains(DocumentData["uid"])) {
                              UserId.add(DocumentData["uid"]);
                            }
                            // print(DocumentData);
                            return Column(
                              children: [
                                ListTile(
                                  leading: const Icon(Icons.person),
                                  title: Text(
                                    DocumentData["fullname"],
                                    textScaleFactor: 1.5,
                                  ),
                                  trailing: const Icon(Icons.add_link),
                                  subtitle: Text(
                                    DocumentData["userLogin"],
                                  ),
                                  //selected: true,
                                  onTap: () async {


                                    var alertStyle = const AlertStyle(
                                      animationType: AnimationType.grow,
                                      overlayColor: Colors.black87,
                                      isCloseButton: true,
                                      isOverlayTapDismiss: true,
                                      titleStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                                      descStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                                      animationDuration:  Duration(milliseconds: 400),
                                    );

                                    Alert(
                                        context: context,
                                        style: alertStyle,
                                        title: "Stream Access?",
                                        desc: "Are you sure you want to provide Streaming access to this User?",
                                        buttons: [
                                          DialogButton(
                                            child: const Text(
                                              "Cancel",
                                              style: TextStyle(color: Colors.white, fontSize: 18),
                                            ),
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                             color: Colors.blue,
                                          ),
                                          DialogButton(
                                            child: const Text(
                                              "Yes",
                                              style:  TextStyle(color: Colors.white, fontSize: 18),
                                            ),
                                            onPressed: () {
                                              FirebaseFirestore.instance
                                                  .collection('users')
                                                  .doc(DocumentData["uid"])
                                                  .get()
                                                  .then(
                                                    (doc) {
                                                  if (doc.exists) {
                                                    // doc.reference.delete();
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (context) =>
                                                              enterURL(DocumentData["uid"])),
                                                    );
                                                  }
                                                },
                                              );
                                              Navigator.pop(context);
                                            },
                                             color: Colors.blue,
                                          )
                                        ]
                                    ).show();


                                  },
                                ),
                                DocumentData["VideoURL"]==""?const Center(child: Text("Link Not Assigned",style: TextStyle(color: Colors.red))):const Center(child: Text("Link Assigned",style: TextStyle(color: Colors.green),))
                              ],
                            );
                          } else {
                            return Container();
                          }
                        },
                        separatorBuilder: (context, int) {
                          return const Divider();
                        },
                        itemCount: snapshot.data!.docs.length);
                  } else {
                    return const Center(
                      child: Text(
                        "No User Is Registered Till Now ",
                        style: TextStyle(fontSize: 20),
                      ),
                    );
                  }
                } else {
                  return const Center(
                    child: CircularProgressIndicator(
                      value: null,
                      strokeWidth: 7.0,
                    ),
                  );
                }
              }),
        ),
      ),
    );
  }
}
