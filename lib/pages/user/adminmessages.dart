// ignore_for_file: camel_case_types, non_constant_identifier_names, use_key_in_widget_constructors, must_be_immutable, avoid_types_as_parameter_names

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class STATIC
{
  static String Name="";
  static String Email="";
  static String Message="";
  static String UID="";
  static String createdAt="";
}

class adminmessages extends StatelessWidget {
  List UserId = [];
  final String documentId;
  final firestoreInstance = FirebaseFirestore.instance;
  adminmessages(this.documentId);
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Messages"),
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
          padding: const EdgeInsets.all(8.0),
               child: StreamBuilder(
                 stream: FirebaseFirestore.instance.collection("replies").doc(documentId).collection("message_history").orderBy("createdAt", descending: true).snapshots(),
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

                               STATIC.Name=DocumentData['Name'];
                               STATIC.Message=DocumentData['Message'].toString();
                               STATIC.UID=DocumentData['uid'].toString();

                               return Padding(
                                 padding: const EdgeInsets.all(8.0),
                                 child: Card(

                                   child: ListTile(
                                     leading: const Icon(Icons.person),
                                     title: Text('From: ${STATIC.Name}'),
                                     trailing: const Icon(Icons.mail_sharp),
                                     subtitle: Text(
                                       STATIC.Message,
                                       textScaleFactor: 1.4,
                                     ),
                                   ),
                                   elevation: 8,
                                   shadowColor: Colors.white70,
                                   margin: const EdgeInsets.all(10),
                                   shape:  OutlineInputBorder(
                                       borderRadius: BorderRadius.circular(10),
                                       borderSide: const BorderSide(color: Colors.white)
                                   ),


                                 ),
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
