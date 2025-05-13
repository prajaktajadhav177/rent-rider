import 'package:abc/model/booked_vehicle_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import "package:google_fonts/google_fonts.dart";

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  State createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  // final List<Map<String, String>> bookings = [
  //   {
  //     "title": "Booking 1",
  //     "details": "Details of Booking 1",
  //     "date": "15 Nov 2024",
  //     "time": "10:30 AM",
  //     "pickup": "Katraj",
  //     "drop": "Kolhapur",
  //     "status": "Paid"
  //   },
  //   {
  //     "title": "Booking 2",
  //     "details": "Details of Booking 2",
  //     "date": "14 Nov 2024",
  //     "time": "02:15 PM",
  //     "pickup": "Shivajinagar",
  //     "drop": "Kalyan",
  //     "status": "Pending"
  //   },
  //   {
  //     "title": "Booking 3",
  //     "details": "Details of Booking 3",
  //     "date": "13 Nov 2024",
  //     "time": "09:00 AM",
  //     "pickup": "Pune",
  //     "drop": "Nagpur",
  //     "status": "Paid"
  //   },
  // ];

  final List<BookedVehicleModel> bookings = [];
  @override
  void initState() {
    super.initState();
    getBookedVehicles();
  }

  Future<void> getBookedVehicles() async {
    QuerySnapshot response =
        await FirebaseFirestore.instance.collection("BookedVehicles").get();

    for (var value in response.docs) {
      bookings.add(BookedVehicleModel(
          image: value["image"],
          name: value["title"],
          Date: value["Date"],
          Date1: value["Date1"],
          selectedcity: value["selectedcity"]));
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My Rides",
          style: GoogleFonts.quicksand(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        elevation: 4,
      ),
      body: bookings.isEmpty
          ? Center(
              child: Column(
                children: [
                  Image.asset("assets/images/nobook.png"),
                  Text(
                    "Not Booking Yet",
                    style: GoogleFonts.quicksand(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView.builder(
                itemCount: bookings.length,
                itemBuilder: (context, index) {
                  final booking = bookings[index];
                  return Card(
                    elevation: 5,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(15),
                      onTap: () {
                        // Navigate or show details
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "${booking.name} tapped!",
                              style: GoogleFonts.quicksand(
                                  fontSize: 25, fontWeight: FontWeight.bold),
                            ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                /* const Icon(
                            Icons.car_rental,
                            size: 40,
                            color: Colors.blue,
                          ),*/

                                SizedBox(
                                  height: 120,
                                  width: 100,
                                  child: Image.asset(
                                    booking.image,
                                    //  fit: BoxFit.cover,
                                  ),
                                ),

                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        booking.name,
                                        style: GoogleFonts.quicksand(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        // booking["details"] ?? "",
                                        "Status : Booked",
                                        style: GoogleFonts.quicksand(
                                            fontSize: 14,
                                            color: const Color.fromARGB(
                                                255, 35, 34, 34),
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ),
                                // Column(
                                //   crossAxisAlignment: CrossAxisAlignment.end,
                                //   children: [
                                //     Text(
                                //        booking.Date ,

                                //       style: GoogleFonts.quicksand(
                                //         fontSize: 14,
                                //         color: Colors.grey.shade600,
                                //       ),
                                //     ),
                                //     Text(
                                //       // booking["time"] ?? "",
                                //       "",
                                //       style: GoogleFonts.quicksand(
                                //         fontSize: 14,
                                //         color: Colors.grey.shade600,
                                //       ),
                                //     ),
                                //   ],
                                // ),
                              ],
                            ),
                            const Divider(height: 20, color: Colors.grey),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.location_on,
                                      color: Colors.green,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      // booking["pickup"] ?? "",
                                      booking.selectedcity,
                                      style: GoogleFonts.quicksand(
                                        fontSize: 14,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    const SizedBox(width: 5),
                                    Text(
                                      booking.Date,
                                      style: GoogleFonts.quicksand(
                                        fontSize: 14,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                    Text(
                                      booking.Date1,
                                      style: GoogleFonts.quicksand(
                                        fontSize: 14,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Text(
                                  "Status:Paid ",
                                  style: GoogleFonts.quicksand(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey.shade800,
                                  ),
                                ),
                                /*Text(
                            // booking["status"] ?? "",
                            "",
                            style: GoogleFonts.quicksand(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              // color: booking["status"] == "Paid"
                              //     ? Colors.green
                              //     : Colors.red,
                            ),
                          ),*/
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
