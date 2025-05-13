import 'dart:developer';

import 'package:abc/model/userInfo_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class My_profile extends StatefulWidget {
  @override
  State<My_profile> createState() => My_profileState();
}

class My_profileState extends State<My_profile> {
  UserinfoModel? user;
  @override
  void initState() {
    log("in init state");
    super.initState();
    Future.delayed(Duration.zero, () async {
      await getUserData();
    });
  }

  Future<void> getUserData() async {
    log("GET DATA");
    var response = await FirebaseFirestore.instance
        .collection("UserInfo")
        .doc(FirebaseAuth.instance.currentUser!.email)
        .get();

    user = UserinfoModel(
      name: response['name'],
      mobileNo: response['mobileNo'],
      address: response['address'],
      licence: response['licence'],
      Id: response.id,

      // likedVehicleModel(image: value["image"], title: value["title"],distance: value["distance"],price: value["price"],discount:value["discount"],seats: value["seats"],fuel: value["fuel"],Id:value["id"])
    );

    setState(() {});
    log("$user");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          " My Profile",
          style:
              GoogleFonts.quicksand(fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ),
      body: user == null
          ? Center(
              child: Text(
                "User Loading",
                style: GoogleFonts.quicksand(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
          : Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 40, right: 40),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            "assets/images/hello.gif",
                            height: 100,
                            width: 300,
                          ),
                        ],
                      ),
                      Container(
                        height: 60,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade400,
                              blurRadius: 4,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8, left: 15),
                          child: Text(
                            "Name:${user!.name}",
                            style: GoogleFonts.quicksand(
                                fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      Container(
                        height: 60,
                        // width: 240,
                        width: MediaQuery.of(context).size.width,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8, left: 15),
                          child: Text(" mobile no:${user!.mobileNo}",
                              style: GoogleFonts.quicksand(
                                  fontSize: 22, fontWeight: FontWeight.bold)),
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade400,
                              blurRadius: 4,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      Container(
                        height: 60,
                        width: MediaQuery.of(context).size.width,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 15, top: 8),
                          child: Text(
                            "Licence Number:${user!.licence}",
                            style: GoogleFonts.quicksand(
                                fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade400,
                              blurRadius: 4,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      Container(
                        height: 60,
                        width: MediaQuery.of(context).size.width,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8, left: 15),
                          child: Text(
                            "Address:${user!.address}",
                            style: GoogleFonts.quicksand(
                                fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade400,
                              blurRadius: 4,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                    ]),
              ),
            ),
    );
  }
}
