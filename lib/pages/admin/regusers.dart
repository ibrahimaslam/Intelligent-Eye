// ignore_for_file: must_be_immutable, non_constant_identifier_names, avoid_types_as_parameter_names, use_key_in_widget_constructors

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

class GetUserName extends StatelessWidget {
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
              stream: FirebaseFirestore.instance.collection("users").orderBy('createdAt', descending: true).snapshots(),
              builder: (context,
                  AsyncSnapshot<QuerySnapshot<Map<String, dynamic>>> snapshot) {
                if (snapshot.hasData && snapshot.data != null) {
                  if (snapshot.data!.docs.isNotEmpty) {
                    return ListView.separated(
                        itemBuilder: (BuildContext, int index) {

                          Map<String, dynamic> DocumentData =
                              snapshot.data!.docs[index].data();

                          if (DocumentData.isNotEmpty) {
                            if (!UserId.contains(DocumentData["uid"])) {
                              UserId.add(DocumentData["uid"]);
                            }

                            return ListTile(
                              leading: const Icon(Icons.person),
                              title: Text(
                                DocumentData["fullname"],
                                textScaleFactor: 1.5,
                              ),
                              trailing: const Icon(Icons.delete),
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
                                  animationDuration: Duration(milliseconds: 400),
                                );

                                Alert(
                                    context: context,
                                    style: alertStyle,
                                    title: "Detete?",
                                    desc: "Are you sure you want to delete this User?",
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
                                          "Delete",
                                          style: TextStyle(color: Colors.white, fontSize: 18),
                                        ),
                                        onPressed: () {
                                          FirebaseFirestore.instance
                                              .collection('users')
                                              .doc(DocumentData["uid"])
                                              .get()
                                              .then(
                                                (doc) {
                                              if (doc.exists) {
                                                doc.reference.delete();
                                              }
                                            },
                                          );
                                          Navigator.pop(context);
                                        },
                                         color: Colors.blue,
                                      )
                                    ]).show();


                              },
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
