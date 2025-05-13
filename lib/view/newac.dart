import 'dart:developer';

import 'package:abc/view/Custom_snackbar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import "letsgoscreen.dart";
import "package:google_fonts/google_fonts.dart";
import 'dart:async';

class Newac extends StatefulWidget {
  const Newac({super.key});

  @override
  State createState() => _NewacState();
}

class _NewacState extends State<Newac> {
  bool isFilled = false;
  bool isObscure = true;
  bool isObscure2 = true;
  bool isDisplayed = false;
  final TextEditingController _emailTextEditingController =
      TextEditingController();
  final TextEditingController _passwordTextEditingController =
      TextEditingController();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  // bool _showPassword = false;

  final TextEditingController _nameTextEditingController =
      TextEditingController();
  final TextEditingController _mobNoTextEditingController =
      TextEditingController();
  final TextEditingController _addressTextEditingController =
      TextEditingController();
  final TextEditingController _licenceTextEditingController =
      TextEditingController();
  final TextEditingController _passwordTextEditingController2 =
      TextEditingController();

  Future<void> _addUserInfo() async {
    String name = _nameTextEditingController.text;
    String mobileNo = _mobNoTextEditingController.text;
    String address = _addressTextEditingController.text;
    String licence = _licenceTextEditingController.text;

    Map<String, dynamic> userData = {
      'name': name,
      'mobileNo': mobileNo,
      'address': address,
      'licence': licence,
    };

    await FirebaseFirestore.instance
        .collection("UserInfo")
        .doc(FirebaseAuth.instance.currentUser!.email)
        .set(userData);
    print('Data added successfully');
  }

  String _displayedText = "";
  final String _fullText = "Welcome To ";
  int _index = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  void _startTyping() {
    _timer = Timer.periodic(const Duration(milliseconds: 200), (timer) {
      if (_index < _fullText.length) {
        setState(() {
          _displayedText += _fullText[_index];
          _index++;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  bool _isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _displayedText,
                  style: GoogleFonts.quicksand(
                    fontSize: 32,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "RentRider",
                  style: GoogleFonts.quicksand(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              "Create an account to find a vehicle",
              style: GoogleFonts.quicksand(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 2,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF4A00E0), Color(0xFF8E2DE2)],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade400,
                      blurRadius: 4,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: TextField(
                  controller: _nameTextEditingController,
                  decoration: InputDecoration(
                    hintText: "Enter Name",
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade400,
                      blurRadius: 4,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: TextField(
                  controller: _mobNoTextEditingController,
                  decoration: InputDecoration(
                    hintText: "Enter Mob. No",
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade400,
                      blurRadius: 4,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: TextField(
                  controller: _addressTextEditingController,
                  decoration: InputDecoration(
                    hintText: "Enter Address",
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade400,
                      blurRadius: 4,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: TextField(
                  controller: _licenceTextEditingController,
                  decoration: InputDecoration(
                    hintText: "Enter Licence Number",
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),
            _buildTextField("Enter Email", icon: Icons.email_outlined),
            _buildPasswordField("Password"),
            _buildPasswordField2("Re-enter Password"),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Checkbox(
                  value: isFilled,
                  onChanged: (value) {
                    setState(() {
                      isFilled = value!;
                    });
                  },
                ),
                Expanded(
                  child: Text(
                    "I agree to the terms and conditions",
                    style: GoogleFonts.quicksand(),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      isDisplayed = !isDisplayed;
                    });
                  },
                  icon: Icon(
                    isDisplayed ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                  ),
                ),
              ],
            ),
            if (isDisplayed)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  height: 200,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade400,
                        blurRadius: 4,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: SingleChildScrollView(
                    child: Text(
                      '''
Welcome to RentRider! These Terms and Conditions ("Terms") govern your use of the RentRider app and related services. By using RentRider, you agree to the terms outlined.
1. You must be at least 18 years old.
2. Protect your account details.
3. Use the app responsibly.
4. No unauthorized actions allowed.
''',
                      style: GoogleFonts.quicksand(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 20),
            /*ElevatedButton(

              
              onPressed:
              
              
              
              
              
              
              
               () async {
                _addUserInfo();

                if (_emailTextEditingController.text.trim().isNotEmpty &&
                    _passwordTextEditingController.text.trim().isNotEmpty) {
                  try {
                    UserCredential userCredential =
                        await _firebaseAuth.createUserWithEmailAndPassword(
                      email: _emailTextEditingController.text.trim(),
                      password: _passwordTextEditingController.text.trim(),
                    );
                    log("USER CREDENTIALS :$userCredential");
                    CustomSnackbar.showCustomSnackbar(
                      message: "User Register Successfully",
                      context: context,
                    );
                    Navigator.of(context).pop();
                  } on FirebaseAuthException catch (error) {
                    print("${error.code}");
                    print("${error.message}");
                    CustomSnackbar.showCustomSnackbar(
                      message: error.message!,
                      context: context,
                    );
                  }
                } else {
                  CustomSnackbar.showCustomSnackbar(
                    message: "Please enter valid fields",
                    context: context,
                  );
                }
              },
              style: ButtonStyle(
                padding: WidgetStateProperty.all(
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 10)),
                backgroundColor: WidgetStateProperty.all(Colors.blueAccent),
              ),
              child: Text(
                "Sign Up",
                style: GoogleFonts.quicksand(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),*/

            ElevatedButton(
              onPressed: _isLoading
                  ? null // Disable the button while loading
                  : () async {
                      setState(() {
                        _isLoading = true; // Show the loader
                      });

                      try {
                        if (_emailTextEditingController.text
                                .trim()
                                .isNotEmpty &&
                            _passwordTextEditingController.text
                                .trim()
                                .isNotEmpty) {
                          if (isFilled) {
                            if (_passwordTextEditingController.text.trim() ==
                                _passwordTextEditingController2.text.trim()) {
                              UserCredential userCredential =
                                  await _firebaseAuth
                                      .createUserWithEmailAndPassword(
                                email: _emailTextEditingController.text.trim(),
                                password:
                                    _passwordTextEditingController.text.trim(),
                              );
                              await _addUserInfo();

                              log("USER CREDENTIALS :$userCredential");
                              CustomSnackbar.showCustomSnackbar(
                                message: "User Register Successfully",
                                context: context,
                              );

                              Navigator.of(context).pop();
                            } else {
                              CustomSnackbar.showCustomSnackbar(
                                message: "Password doesn't match",
                                context: context,
                              );
                            }
                          } else {
                            CustomSnackbar.showCustomSnackbar(
                              message:
                                  "Please read terms and condition's carefully and accept them",
                              context: context,
                            );
                          }
                        } else {
                          CustomSnackbar.showCustomSnackbar(
                            message: "Please enter valid fields",
                            context: context,
                          );
                        }
                      } on FirebaseAuthException catch (error) {
                        print("${error.code}");
                        print("${error.message}");
                        CustomSnackbar.showCustomSnackbar(
                          message: error.message!,
                          context: context,
                        );
                      } finally {
                        setState(() {
                          _isLoading = false; // Hide the loader
                        });
                      }
                    },
              style: ButtonStyle(
                padding: WidgetStateProperty.all(
                  const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                ),
                backgroundColor: WidgetStateProperty.all(Colors.blueAccent),
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 24,
                      width: 24,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : Text(
                      "Sign Up",
                      style: GoogleFonts.quicksand(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String hintText, {IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade400,
              blurRadius: 4,
              spreadRadius: 1,
            ),
          ],
        ),
        child: TextField(
          controller: _emailTextEditingController,
          decoration: InputDecoration(
            prefixIcon: icon != null ? Icon(icon, color: Colors.grey) : null,
            hintText: hintText,
            filled: true,
            fillColor: Colors.grey[200],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField(String hintText) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade400,
              blurRadius: 4,
              spreadRadius: 1,
            ),
          ],
        ),
        child: TextField(
          controller: _passwordTextEditingController,
          obscureText: isObscure,
          obscuringCharacter: '*',
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.lock, color: Colors.grey),
            suffixIcon: IconButton(
              icon: Icon(
                isObscure ? Icons.visibility_off : Icons.visibility,
                color: Colors.grey,
              ),
              onPressed: () {
                setState(() {
                  isObscure = !isObscure;
                });
              },
            ),
            hintText: hintText,
            filled: true,
            fillColor: Colors.grey[200],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField2(String hintText) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade400,
              blurRadius: 4,
              spreadRadius: 1,
            ),
          ],
        ),
        child: TextField(
          controller: _passwordTextEditingController2,
          obscureText: isObscure2,
          obscuringCharacter: '*',
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.lock, color: Colors.grey),
            suffixIcon: IconButton(
              icon: Icon(
                isObscure2 ? Icons.visibility_off : Icons.visibility,
                color: Colors.grey,
              ),
              onPressed: () {
                setState(() {
                  isObscure2 = !isObscure2;
                });
              },
            ),
            hintText: hintText,
            filled: true,
            fillColor: Colors.grey[200],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }
}
