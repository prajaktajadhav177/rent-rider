//import 'package:abc/data/item_list.dart';
//import 'package:abc/view/rideApp.dart';
import 'package:abc/view/splashscreen.dart';
//import 'package:abc/view/vehicleInfo.dart';
//import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
//import 'package:flutter/services.dart';
//import 'package:google_fonts/google_fonts.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: const FirebaseOptions(
          apiKey: "AIzaSyANUqFmi5yGvVVMq-5sY6SuSr8Krbl91lQ",
          appId: "562736413647",
          messagingSenderId: "1:562736413647:android:0f4b8e6a0c8267f08db0ba",
          projectId: "rentride-3bc29"));
  runApp((const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
