// ignore_for_file: file_names, camel_case_types, non_constant_identifier_names

import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intelligent_eye/pages/admin/home.dart';
import 'package:intelligent_eye/pages/admin/login.dart';

class verifyEmailPageAdmin extends StatefulWidget {
  const verifyEmailPageAdmin({Key? key}) : super(key: key);

  @override
  State<verifyEmailPageAdmin> createState() => _verifyEmailPageAdminState();
}

class _verifyEmailPageAdminState extends State<verifyEmailPageAdmin> {
  bool isEmailVerified = false;
  bool canResendEMail = false;
  Timer? timer;
  Logout(BuildContext context) {
    FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => adminLogin()));
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    isEmailVerified = FirebaseAuth.instance.currentUser!.emailVerified;
    if (!isEmailVerified) {
      sendVerificationEmail();
      timer = Timer.periodic(
        const Duration(seconds: 3),
        (_) => checkEmailVerified(),
      );
    }
  }

  Future checkEmailVerified() async {
    await FirebaseAuth.instance.currentUser!.reload();
    setState(() {
      isEmailVerified = FirebaseAuth.instance.currentUser!.emailVerified;
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  Future sendVerificationEmail() async {
    try {
      final user = FirebaseAuth.instance.currentUser!;
      await user.sendEmailVerification();
      setState(() => canResendEMail = false);
      await Future.delayed(const Duration(seconds: 5));
      setState(() => canResendEMail = true);
    } catch (e) {
      Fluttertoast.showToast(
          msg: " Email not Verified",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.black45,
          textColor: Colors.white);
    }
  }

  var firebaseUser = FirebaseAuth.instance.currentUser;
  @override
  Widget build(BuildContext context) => isEmailVerified
      //firebaseUser!.uid
      ? adminHome()
      : Scaffold(
          appBar: AppBar(
            title: const Text('Verify Email'),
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
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "A verification email has been sent to your email",
                      style: TextStyle(fontSize: 20),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size.fromHeight(50),
                        ),
                        onPressed:
                            canResendEMail ? sendVerificationEmail : null,
                        icon: const Icon(Icons.email, size: 32),
                        label: const Text(
                          'Resent Email',
                          style: TextStyle(fontSize: 24),
                        )),
                    const SizedBox(
                      height: 8,
                    ),
                    TextButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                      ),
                      onPressed: () => Logout(context),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(fontSize: 24),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        );
}
