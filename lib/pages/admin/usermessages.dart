// ignore_for_file: non_constant_identifier_names, camel_case_types, avoid_types_as_parameter_names, must_be_immutable, use_key_in_widget_constructors

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intelligent_eye/pages/admin/reply.dart';
import 'package:rflutter_alert/rflutter_alert.dart';



class STATIC
{
  static String Name="";
  static String Email="";
  static String Message="";
  static String UID="";
  static String createdAt="";
}
class usermessages extends StatelessWidget {
  List UserId = [];
  @override
  Widget build(BuildContext context) {
    // CollectionReference users = FirebaseFirestore.instance.collection('users');

    return Scaffold(
      appBar: AppBar(
        title: const Text("Messages"),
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
              stream: FirebaseFirestore.instance.collection("messages").orderBy('createdAt', descending: true).snapshots(),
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
                            // print(DocumentData);
                            STATIC.Name=DocumentData['Name'].toString();
                            STATIC.Email=DocumentData['Email'].toString();
                            STATIC.Message=DocumentData['Message'].toString();
                            STATIC.UID=DocumentData['uid'].toString();
                            STATIC.createdAt=DocumentData['createdAt'].toString();

                            return Column(
                              children: [
                                ListTile(
                                  leading: const Icon(Icons.person),
                                  title: Text(
                                    STATIC.Name,
                                    textScaleFactor: 1.5,
                                  ),
                                  trailing: const Icon(Icons.mail),
                                  subtitle: Text(
                                    STATIC.Message,
                                    textScaleFactor: 1.4,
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
                                        title: "Reply?",
                                        desc: "Do you want to reply to this user?",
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
                                              "Reply",
                                              style: TextStyle(color: Colors.white, fontSize: 18),
                                            ),
                                            onPressed: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        reply(DocumentData['uid'])),
                                              );
                                              // Navigator.pop(context);
                                            },
                                            color: Colors.blue,
                                          )
                                        ]).show();

                                  },
                                ),
                                Text("Sent By: ${STATIC.Email}",style: const TextStyle(color: Colors.green)),
                                Text("At: ${STATIC.createdAt}",style: const TextStyle(color: Color(0xFF81D4FA)),),
                                // DocumentData["VideoURL"]==""?const Center(child: Text("Not yet Replied",style: TextStyle(color: Colors.red))):const Center(child: Text("Already Replied",style: TextStyle(color: Colors.green),))
                              ],
                            );

                          } else {
                            return Container();
                          }
                        },
                        separatorBuilder: (context, int) {
                          return const Divider();
                        },
                        itemCount: snapshot.data!.docs.length
                    );
                  } else {
                    return const Center(
                      child: Text(
                        "No Messages Till Now ",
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
              },
          ),
        ),
      ),
    );
  }
}
