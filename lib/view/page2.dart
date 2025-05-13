import 'package:abc/view/booking_details.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SecondScreen extends StatefulWidget {
  final String Date;
  final String Date1;
  final String image;
  final String price;
  final String title;
  // final String discount;
  //final String distance;
  final String seats;
  final String total;
  final String fuel;
  final String selectedcity;

  // final String selectedcity;

  SecondScreen({
    super.key,
    required this.Date,
    required this.Date1,
    required this.price,
    required this.total,
    required this.seats,
    required this.fuel,
    required this.image,
    required this.title,
    required this.selectedcity,
  });
  @override
  State createState() {
    return _SecondScreen();
  }
}

class _SecondScreen extends State<SecondScreen> {
  //  _SecondScreen({super.key});
  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                height: 290,
                child: Image.asset("assets/location/rentride.png"),
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                //height: 576,
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25)),
                    color: Colors.blue),
                child: Column(children: [
                  Row(children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      height: 100,
                      width: MediaQuery.of(context).size.width,
                      // color: Colors.red,
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20)),
                          color: Colors.blue),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Red Mazda 6- elite Esaste",
                                      style: GoogleFonts.quicksand(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white)),
                                  Row(children: [
                                    const Icon(
                                      Icons.star,
                                      color: Colors.yellow,
                                    ),
                                    const SizedBox(
                                      width: 3,
                                    ),
                                    Text(
                                      "4.8",
                                      style: GoogleFonts.quicksand(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.white),
                                    )
                                  ]),
                                ]),
                            Text(
                              "2 Doors",
                              style: GoogleFonts.quicksand(
                                  fontSize: 15,
                                  fontWeight: FontWeight.normal,
                                  color: Colors.white),
                            )
                          ]),
                    ),
                  ]),
                  Container(
                    padding: const EdgeInsets.all(25),
                    height: 450,
                    width: MediaQuery.of(context).size.width,
                    //color: Colors.black,
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20)),
                        color: Colors
                            .white //const Color.fromARGB(255, 248, 247, 247)),
                        // Colors.teal[50],
                        ),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Overview",
                            style: GoogleFonts.quicksand(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                color: Colors.black),
                          ),
                          const SizedBox(
                            height: 6,
                          ),
                          Row(children: [
                            Container(
                              height: 70,
                              width: 170,
                              //color: Colors.black,
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: const Color.fromARGB(
                                        245, 108, 106, 106)),
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.white,
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Start",
                                      style: GoogleFonts.quicksand(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400,
                                          color: const Color.fromARGB(
                                              245, 174, 172, 172)),
                                    ),
                                    Text(
                                      widget.Date,
                                      style: GoogleFonts.quicksand(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Container(
                              height: 70,
                              width: 170,
                              //color: Colors.black,
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: const Color.fromARGB(
                                        245, 108, 106, 106)),
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.white,
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "End",
                                      style: GoogleFonts.quicksand(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400,
                                          color: const Color.fromARGB(
                                              245, 108, 106, 106)),
                                    ),
                                    Text(
                                      widget.Date1!,
                                      style: GoogleFonts.quicksand(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ]),
                          const SizedBox(
                            height: 25,
                          ),
                          Text(
                            "Pick up location",
                            style: GoogleFonts.quicksand(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                color: Colors.black),
                          ),
                          const SizedBox(
                            height: 6,
                          ),
                          Container(
                            padding: const EdgeInsets.all(10),
                            height: 50,
                            width: 500,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                    color: const Color.fromARGB(
                                        245, 194, 189, 189)),
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(10))),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  child: Row(children: [
                                    const Icon(Icons.location_on_outlined),
                                    Text(
                                      widget.selectedcity,
                                      //widget.selectedcity!,
                                      // "Ngemplak,Sleman",
                                      style: GoogleFonts.quicksand(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold),
                                    )
                                  ]),
                                ),
                                //+ const  Icon(Icons.keyboard_arrow_down_outlined)
                                /*Text(
                                  "0.5km",
                                  style: GoogleFonts.quicksand(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: const Color.fromARGB(
                                          245, 194, 189, 189)),
                                )*/
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text(
                            "Payment",
                            style: GoogleFonts.quicksand(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                color: Colors.black),
                          ),
                          const SizedBox(
                            height: 6,
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => BookingDetails(
                                      price: widget.price,
                                      total: widget.total,
                                      seats: widget.seats,
                                      fuel: widget.fuel,
                                      image: widget.image,
                                      title: widget.title,
                                      Date: widget.Date,
                                      Date1: widget.Date1,
                                      selectedcity: widget.selectedcity)));
                            },
                            child: Container(
                              height: 70,
                              width: 500,
                              decoration: const BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10))),
                              child: Center(
                                child: Text(
                                  "Proceed",
                                  style: GoogleFonts.quicksand(
                                      fontSize: 25,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ]),
                  ),
                ]),
              ),
            ]),
      ),
    );
  }
}
