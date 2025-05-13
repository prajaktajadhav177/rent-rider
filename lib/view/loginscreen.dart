import "dart:developer";

import "package:abc/view/Custom_snackbar.dart";
import "package:abc/view/newac.dart";
import "package:cloud_firestore/cloud_firestore.dart";
import "package:firebase_auth/firebase_auth.dart";
import "package:flutter/material.dart";

import "letsgoscreen.dart";

import "lastscreen.dart";
import "package:google_fonts/google_fonts.dart";

class RentRider extends StatefulWidget {
  const RentRider({super.key});
  @override
  State createState() => _RentRider();
}

class _RentRider extends State<RentRider> with TickerProviderStateMixin {
  bool isobscure = true;
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<Offset> _positionAnimation;
  final TextEditingController _emailTextEditingController =
      TextEditingController();
  final TextEditingController _passwordtextEditingController =
      TextEditingController();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  bool _showPassword = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _positionAnimation =
        Tween<Offset>(begin: const Offset(0, 1), end: const Offset(0, 0))
            .animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal[50],
      body: Container(
        decoration: const BoxDecoration(
            gradient: LinearGradient(
                colors: [Color.fromARGB(255, 187, 208, 242), Colors.white],
                begin: Alignment.topCenter,
                end: Alignment.bottomRight)),
        child: Stack(
          children: [
            Container(),
            SlideTransition(
              position: _positionAnimation,
              child: FadeTransition(
                opacity: _opacityAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 130,
                      width: 130,
                      child: Image.asset(
                        'assets/images/Logo.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Center(
                        child: Container(
                          height: 40,
                          width: 240,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          child: TextField(
                            controller: _emailTextEditingController,
                            decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.black),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              hintText: "Enter email",
                              hintStyle: TextStyle(color: Colors.black),
                              prefixIcon:
                                  Icon(Icons.person, color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Center(
                        child: Container(
                          height: 40,
                          width: 240,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          child: TextField(
                            controller: _passwordtextEditingController,
                            obscureText: isobscure,
                            decoration: InputDecoration(
                              focusedBorder: const OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: Color.fromARGB(255, 22, 3, 45)),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              hintText: "Enter Password",
                              hintStyle: const TextStyle(color: Colors.black),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    isobscure = !isobscure;
                                  });
                                },
                                icon: Icon(
                                  isobscure
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.black,
                                ),
                              ),
                              prefixIcon:
                                  const Icon(Icons.lock, color: Colors.black),
                            ),
                            obscuringCharacter: '*',
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor:
                              WidgetStateProperty.all(Colors.white),
                        ),
                        onPressed: () async {
                          if (_emailTextEditingController.text
                                  .trim()
                                  .isNotEmpty &&
                              _passwordtextEditingController.text
                                  .trim()
                                  .isNotEmpty) {
                            try {
                              UserCredential userCredential =
                                  await _firebaseAuth
                                      .signInWithEmailAndPassword(
                                email: _emailTextEditingController.text,
                                password: _passwordtextEditingController.text,
                              );
                              log("C2W :UserCredentials:${userCredential.user!.email}");

                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (context) {
                                    return Letsgoscreen(
                                      email: userCredential.user!.email!,
                                    );
                                  },
                                ),
                              );
                            } on FirebaseAuthException catch (error) {
                              log("C2W : ERROR :${error.code}");
                              log("C2W : ERROR :${error.message}");
                              CustomSnackbar.showCustomSnackbar(
                                message: error.code,
                                context: context,
                              );
                            }

                            Map<String, dynamic> data = {
                              'emailid':
                                  _emailTextEditingController.text.trim(),
                              'password':
                                  _passwordtextEditingController.text.trim()
                            };

                            FirebaseFirestore.instance
                                .collection("User")
                                .add(data);
                          }

                          /*   Navigator.push(
                          
                          context,
                          MaterialPageRoute(builder: (context) => const Letsgoscreen(email: '',)),
                        );*/
                        },
                        child: SizedBox(
                          height: 20,
                          width: 200,
                          child: Center(
                            child: Text(
                              "Login",
                              style: GoogleFonts.quicksand(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Center(
                      child: Text(
                        "Forgotten Password ?",
                        style: GoogleFonts.quicksand(
                            color: Colors.blue, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                                builder: (context) => const Newac()),
                          );
                        },
                        child: SizedBox(
                          height: 20,
                          width: 200,
                          child: Center(
                            child: Text(
                              "Create new account",
                              style: GoogleFonts.quicksand(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.facebook_rounded,
                                color: Colors.blue)),
                        IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.apple, color: Colors.grey)),
                        IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.g_mobiledata_rounded)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      /*bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.grey[300],

            ///gradient: LinearGradient(begin: Alignment.bottomCenter,end: Alignment.bottomLeft,colors: [ const Color.fromARGB(255, 90, 172, 240), Colors.teal]),
          ),
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // const SizedBox(width: 30,),
              Icon(
                Icons.home,
                size: 40,
              ),
              //const SizedBox(width: 65,),
              Icon(
                Icons.favorite_border_outlined,
                size: 40,
              ),
              //const SizedBox(width: 65,),
              GestureDetector(
                onTap: (){
                   Navigator.push(
                    context,MaterialPageRoute(builder: (context)=>NotificationScreen())
                  );
                },
                child: Icon(
                  Icons.notifications,
                  size: 40,
                ),
              ),
              // const SizedBox(width: 65,

              GestureDetector(
                onTap: (){
                  Navigator.push(
                    context,MaterialPageRoute(builder: (context)=>LastScreen())
                  );
                },
                child: Icon(
                  Icons.person,
                  size: 40,
                ),
              ),
            ],
          ),
        )*/
    );
  }
}
