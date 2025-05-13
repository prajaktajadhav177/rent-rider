import 'package:abc/model/booked_vehicle_Model.dart';
import 'package:abc/view/page2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:flutter/widgets.dart';
//import 'package:rentri/page2.dart';
//import "page2.dart";

class MainApp extends StatefulWidget {
  final String image;
  final String price;
  final String title;
  final String seats;
  final String total;
  final String fuel;

  const MainApp({
    super.key,
    required this.price,
    required this.total,
    required this.seats,
    required this.fuel,
    required this.image,
    required this.title,
  });

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  bool isOn = false;
  final List<String> cities = [
    'pune',
    'Mumbai',
    'lucknow',
    'Nashik',
    'Solapur',
    'Satara'
  ];
  String? selectedcity;
  void toggleIcon() {
    setState(() {
      isOn = !isOn;
    });
    toggleBottomSheet();
  }

  void toggleBottomSheet() {
    if (isOn) {
      setState(() {
        isOn = true;
      });
      showModalBottomSheet(
          context: context,
          builder: (BuildContext context) {
            Container(
                // height: 470,
                //width: 450,
                child: Column(children: [
              const SizedBox(
                height: 7,
              ),
              Container(
                height: 2,
                width: 60,
                color: Colors.black,
              ),
              const SizedBox(
                height: 10,
              ),
              Center(
                child: Text(
                  "Driver Details",
                  style: GoogleFonts.quicksand(
                      fontSize: 25, fontWeight: FontWeight.w500),
                ),
              ),
            ]));
            return Column(
              children: [
                const SizedBox(
                  height: 7,
                ),
                Container(
                  height: 2,
                  width: 60,
                  color: Colors.black,
                ),
                Center(
                  child: Text(
                    "Driver Details",
                    style: GoogleFonts.quicksand(
                        fontSize: 25, fontWeight: FontWeight.w500),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                      itemCount: 3,
                      itemBuilder: (BuildContext context, int index) {
                        return Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                  // height: 470,
                                  //width: 450,
                                  child: Column(
                                children: [
                                  const SizedBox(
                                    height: 7,
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    height: 170,
                                    width: 500,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          color: Color.fromARGB(
                                              255, 238, 181, 201)),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10)),
                                      color: Color.fromARGB(255, 241, 213, 223),
                                    ),
                                    child: Row(children: [
                                      Container(
                                        height: 100,
                                        width: 100,
                                        decoration: BoxDecoration(
                                            color: Colors.white,
                                            border: Border.all(
                                                color: Colors.black)),
                                        child: const Icon(
                                          Icons.person,
                                          color: Colors.black,
                                          size: 100,
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 15,
                                      ),
                                      Container(
                                          height: 200,
                                          width: 270,
                                          color: Colors.white,
                                          child: Padding(
                                            padding: const EdgeInsets.all(3.0),
                                            child: Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(
                                                      "Name : ",
                                                      style:
                                                          GoogleFonts.quicksand(
                                                              fontSize: 20,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                    ),
                                                    Text(
                                                      "Ramdas Raju",
                                                      style:
                                                          GoogleFonts.quicksand(
                                                              fontSize: 20,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400),
                                                    )
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    Text(
                                                      "Contact no. : ",
                                                      style:
                                                          GoogleFonts.quicksand(
                                                              fontSize: 20,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                    ),
                                                    Text(
                                                      "99876XXXxX",
                                                      style:
                                                          GoogleFonts.quicksand(
                                                              fontSize: 20,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400),
                                                    )
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    Text(
                                                      "License no. : ",
                                                      style:
                                                          GoogleFonts.quicksand(
                                                              fontSize: 20,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                    ),
                                                    Text(
                                                      "XXXXXXXxX",
                                                      style:
                                                          GoogleFonts.quicksand(
                                                              fontSize: 20,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400),
                                                    )
                                                  ],
                                                ),
                                                ElevatedButton(
                                                  style: const ButtonStyle(
                                                      backgroundColor:
                                                          WidgetStatePropertyAll(
                                                              Colors.blue)),
                                                  onPressed: () {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      const SnackBar(
                                                          content: Text(
                                                              "Driver Selected Successfully!")),
                                                      snackBarAnimationStyle:
                                                          AnimationStyle(
                                                              curve: Curves
                                                                  .easeInOut),
                                                    );
                                                    Navigator.pop(context);
                                                    setState(() {});
                                                  },
                                                  child: const Text(
                                                    "Book",
                                                    style: TextStyle(
                                                        color: Colors.white),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )),
                                    ]),
                                  ),
                                  const SizedBox(
                                    height: 15,
                                  ),
                                ],
                              ))
                            ]);
                      }),
                ),
              ],
            );
          }).whenComplete(() {
        setState(() {
          isOn = true;
        });
      });
    }
  }

  String Date = "Select Date";
  String Date1 = "Select Date";
  TimeOfDay? selectedTime;
  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
        context: context, initialTime: selectedTime ?? TimeOfDay.now());
    if (pickedTime != null && pickedTime != selectedTime) {
      setState(() {
        selectedTime = pickedTime;
      });
    }
  }

  TimeOfDay? selectedTime1;
  Future<void> _selectTime1(BuildContext context) async {
    final TimeOfDay? pickedTime1 = await showTimePicker(
        context: context, initialTime: selectedTime1 ?? TimeOfDay.now());
    if (pickedTime1 != null && pickedTime1 != selectedTime1) {
      setState(() {
        selectedTime1 = pickedTime1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 50,
              ),
              Row(children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: const Icon(
                      Icons.keyboard_arrow_left_outlined,
                      size: 30,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 60,
                ),
                Row(
                  children: [
                    Text(
                      "Date & ",
                      style: GoogleFonts.quicksand(
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "Time",
                      style: GoogleFonts.baloo2(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(255, 215, 130, 2),
                      ),
                    ),
                  ],
                ),
              ]),
              const SizedBox(
                height: 35,
              ),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: const LinearGradient(
                        colors: [Color(0xFFF0F8FF), Color(0xFFE0E7FF)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: Offset(0, 10),
                      ),
                    ]),
                // color: Colors.amber,
                width: MediaQuery.of(context).size.width,
                height: 668,
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 1,
                        width: double.infinity,
                        decoration: const BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12),
                                topRight: Radius.circular(12))),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Center(
                        child: Container(
                          height: 90,
                          width: 360,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          child: Row(children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      "Book with driver",
                                      style: GoogleFonts.quicksand(
                                          fontSize: 25,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  Expanded(
                                      child: Text(
                                    "Don't have a driver?book with the driver",
                                    style: GoogleFonts.quicksand(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w400,
                                        color: const Color.fromARGB(
                                            245, 108, 106, 106)),
                                  )),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () => {
                                toggleIcon(),
                              },
                              child: Icon(
                                isOn ? Icons.toggle_on : Icons.toggle_off,
                                color: isOn
                                    ? Colors.blue
                                    : const Color.fromARGB(255, 194, 192, 192),
                                size: 50,
                              ),
                            ),
                          ]),
                        ),
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                      Text(
                        "City",
                        style: GoogleFonts.quicksand(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                      GestureDetector(
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          height: 50,
                          width: 365,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(10),
                            color: const Color.fromARGB(255, 243, 241, 241),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              DropdownButton(
                                  hint: const Text(
                                    "Select City",
                                    style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.normal),
                                  ),
                                  value: selectedcity,
                                  icon: const Padding(
                                    padding: const EdgeInsets.only(left: 235.0),
                                    child: Icon(
                                        Icons.keyboard_arrow_down_outlined),
                                  ),
                                  items: cities.map((String city) {
                                    return DropdownMenuItem(
                                      value: city,
                                      child: Text(city),
                                    );
                                  }).toList(),
                                  onChanged: (String? newValue) {
                                    setState(() {
                                      selectedcity = newValue!;
                                    });
                                  })
                              // Text(
                              // "Pune",
                              //style: GoogleFonts.quicksand(
                              //  fontSize: 20, fontWeight: FontWeight.w600),
                              //),
                              //  GestureDetector(child:
                              // Icon(Icons.keyboard_arrow_down_outlined),
                              // onTap: () {

                              //},)
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                      Row(children: [
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Start Date",
                                style: GoogleFonts.quicksand(
                                    fontSize: 20, fontWeight: FontWeight.w600),
                              ),
                              GestureDetector(
                                child: Container(
                                  padding: EdgeInsets.all(5),
                                  height: 50,
                                  // color: const Color.fromARGB(236, 243, 241, 241),
                                  width: 170,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey),
                                    borderRadius: BorderRadius.circular(10),
                                    color: const Color.fromARGB(
                                        255, 243, 241, 241),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        Date,
                                        style: GoogleFonts.quicksand(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w600),
                                      ),
                                      const SizedBox(
                                        width: 2,
                                      ),
                                      Icon(Icons.keyboard_arrow_down_outlined),
                                    ],
                                  ),
                                ),
                                onTap: () async {
                                  DateTime? pickedDate = await showDatePicker(
                                      context: context,
                                      firstDate: DateTime(2024),
                                      lastDate: DateTime(2025));
                                  String formattedDate =
                                      DateFormat.yMMMd().format(pickedDate!);
                                  setState(() {
                                    Date = formattedDate;
                                  });
                                },
                              ),
                            ]),
                        const SizedBox(
                          width: 25,
                        ),
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "End Date",
                                style: GoogleFonts.quicksand(
                                    fontSize: 20, fontWeight: FontWeight.w600),
                              ),
                              GestureDetector(
                                child: Container(
                                  padding: EdgeInsets.all(5),
                                  height: 50,
                                  width: 170,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey),
                                    borderRadius: BorderRadius.circular(10),
                                    color: const Color.fromARGB(
                                        255, 243, 241, 241),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        Date1!,
                                        style: GoogleFonts.quicksand(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w600),
                                      ),
                                      const SizedBox(
                                        width: 2,
                                      ),
                                      Icon(Icons.keyboard_arrow_down_outlined),
                                    ],
                                  ),
                                ),
                                onTap: () async {
                                  DateTime? pickedDate = await showDatePicker(
                                      context: context,
                                      firstDate: DateTime(2024),
                                      lastDate: DateTime(2025));
                                  String formattedDate =
                                      DateFormat.yMMMd().format(pickedDate!);
                                  setState(() {
                                    Date1 = formattedDate;
                                  });
                                },
                              ),
                            ]),
                      ]),
                      const SizedBox(
                        height: 40,
                      ),
                      Row(children: [
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Start-Time",
                                style: GoogleFonts.quicksand(
                                    fontSize: 20, fontWeight: FontWeight.w600),
                              ),
                              GestureDetector(
                                  child: Container(
                                    padding: const EdgeInsets.all(10),
                                    height: 50,
                                    // color: const Color.fromARGB(236, 243, 241, 241),
                                    width: 170,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey),
                                      borderRadius: BorderRadius.circular(10),
                                      color: const Color.fromARGB(
                                          255, 243, 241, 241),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          selectedTime != null
                                              ? selectedTime!.format(context)
                                              : 'Select Time',
                                          style: GoogleFonts.quicksand(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w600),
                                        ),
                                        const SizedBox(
                                          width: 2,
                                        ),
                                        Icon(
                                            Icons.keyboard_arrow_down_outlined),
                                      ],
                                    ),
                                  ),
                                  onTap: () {
                                    _selectTime(context);
                                  })
                            ]),
                        const SizedBox(
                          width: 25,
                        ),
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Return-time",
                                style: GoogleFonts.quicksand(
                                    fontSize: 20, fontWeight: FontWeight.w600),
                              ),
                              GestureDetector(
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  height: 50,
                                  width: 170,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey),
                                    borderRadius: BorderRadius.circular(10),
                                    color: const Color.fromARGB(
                                        255, 243, 241, 241),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        selectedTime1 != null
                                            ? selectedTime1!.format(context)
                                            : 'Select Time',
                                        style: GoogleFonts.quicksand(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w600),
                                      ),
                                      const SizedBox(
                                        width: 2,
                                      ),
                                      const Icon(
                                          Icons.keyboard_arrow_down_outlined),
                                    ],
                                  ),
                                ),
                                onTap: () {
                                  _selectTime1(context);
                                },
                              ),
                            ]),
                      ]),
                      const SizedBox(
                        height: 60,
                      ),
                      GestureDetector(
                        onTap: () async {
                          if (Date != "Select Date" &&
                              Date1 != "Select Date" &&
                              selectedTime != null &&
                              selectedTime1 != null &&
                              selectedcity != null) {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => SecondScreen(
                                        Date: Date,
                                        Date1: Date1,
                                        price: widget.price,
                                        total: widget.total,
                                        seats: widget.seats,
                                        fuel: widget.fuel,
                                        image: widget.image,
                                        title: widget.title,
                                        selectedcity: selectedcity!,

                                        // selectedcity: selectedcity,
                                      )),
                            );
                          } else {
                            ScaffoldMessenger.of(context)
                                .showSnackBar(const SnackBar(
                                    content: Text(
                              " Please Complete the field",
                              style: TextStyle(fontSize: 15),
                            )));
                          }

                          setState(() {});
                        },
                        child: Container(
                          height: 70,
                          width: 365,
                          decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.blue),
                          child: Center(
                            child: Text(
                              "Next",
                              style: GoogleFonts.quicksand(
                                  fontSize: 25,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
