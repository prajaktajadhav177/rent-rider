import 'dart:developer';

import 'package:abc/model/booked_vehicle_Model.dart';
import 'package:abc/view/payment_page.dart';
import 'package:abc/view/ride.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
//import 'package:flutter_application_1/model/carModel.dart';
//import 'package:flutter_application_1/view/payment_page.dart';
import 'package:google_fonts/google_fonts.dart';

class BookingDetails extends StatefulWidget {
  final String image;
  final String price;
  final String title;
  final String seats;
  final String total;
  final String fuel;
  final String Date;
  final String Date1;
  final String selectedcity;

  //final vehicle = cars[index];
  BookingDetails({
    super.key,
    required this.price,
    required this.total,
    required this.seats,
    required this.fuel,
    required this.image,
    required this.title,
    required this.Date,
    required this.Date1,
    required this.selectedcity,
  });

  @override
  State<BookingDetails> createState() => _BookingDetailsState();
}

class _BookingDetailsState extends State<BookingDetails> {
  Future<void> getnotify(
    String title,
    String message,
  ) async {
    await FirebaseFirestore.instance.collection("Notification").add({
      "title": title,
      "message": message,
    });
    log("notified");
  }

  Future<void> bookVehicles(String image, String name, String Date,
      String Date1, String selectedcity) async {
    await FirebaseFirestore.instance.collection("BookedVehicles").add({
      "image": image,
      "title": name,
      "Date": Date,
      "Date1": Date1,
      "selectedcity": selectedcity,
    });
    log("Booked Vegicle $name");
  }

  //final Vehicle vehicle;
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      //backgroundColor: Colors.teal[50],
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
        ),
        title: const Text(
          "Booking Details",
          style: TextStyle(
            fontSize: 22,
            color: Colors.blueGrey,
          ),
        ),
        backgroundColor: Colors.grey[200],
      ),
      body: SingleChildScrollView(
        child: SizedBox(
          //height: MediaQuery.of(context).size.height,
          child: Padding(
            padding: const EdgeInsets.only(left: 8, right: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: GoogleFonts.quicksand(
                      fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.local_gas_station,
                      color: Colors.blue,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "Petrol",
                      style: GoogleFonts.quicksand(
                          fontSize: 16, color: Colors.blue),
                    ),
                    const SizedBox(width: 16),
                    const Icon(Icons.settings, color: Colors.blue),
                    const SizedBox(width: 4),
                    Text(
                      "Manual",
                      style: GoogleFonts.quicksand(
                        fontSize: 16,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Icon(Icons.event_seat, color: Colors.blue),
                    const SizedBox(width: 4),
                    Text(
                      widget.seats,
                      style: GoogleFonts.quicksand(
                        fontSize: 16,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(
                      width: 3,
                    ),
                    Text(
                      "Seats",
                      style: GoogleFonts.quicksand(
                        fontSize: 16,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 13),
                Center(
                  child: Container(
                    height: 190,
                    width: 470,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        15,
                      ),
                      color: Colors.grey[50],
                    ),
                    child: Image.asset(
                      widget.image,
                      //height: 150,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 13,
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 15,
                      right: 15,
                    ),
                    child: Row(
                      children: [
                        Container(
                          child: Padding(
                            padding: const EdgeInsets.only(
                                //left: 6,
                                ),
                            child: Text(
                              "100 kms included, without fuel\n Extra Kms @ ₹8/Km",
                              style: GoogleFonts.quicksand(
                                color: Colors.blue,
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          //),
                          //),
                          //),
                        ),
                        //Spacer(),
                        const SizedBox(
                            //width: 22,
                            ),
                        Spacer(),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.of(context)
                                .push(MaterialPageRoute(builder: (context) {
                              return MainApp(
                                price: widget.price,
                                total: widget.total,
                                seats: widget.seats,
                                fuel: widget.fuel,
                                image: widget.image,
                                title: widget.title,
                              );
                            }));
                          },
                          /*child: Container(
                            height: 30,
                            width: 130,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.black,
                              ),
                              borderRadius: BorderRadius.circular(
                                15,
                              ),
                            ),*/
                          //child: Center(
                          child: Text(
                            "Change Plan",
                            style: GoogleFonts.quicksand(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 14,
                            ),
                            //),
                          ),
                        ),
                        //),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 13,
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey[50],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            "Base price",
                            style: GoogleFonts.quicksand(
                              fontSize: 18,
                            ),
                          ),
                          trailing: Text(
                            widget.price,
                            style: GoogleFonts.quicksand(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            "Delivery & pickup charge",
                            style: GoogleFonts.quicksand(
                              fontSize: 18,
                            ),
                          ),
                          trailing: Text(
                            "₹500",
                            style: GoogleFonts.quicksand(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            "Refundable security deposit",
                            style: GoogleFonts.quicksand(
                              fontSize: 18,
                            ),
                          ),
                          trailing: Text(
                            "₹2000",
                            style: GoogleFonts.quicksand(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Divider(
                          height: 28,
                        ),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          /*title: Padding(
                            padding: EdgeInsets.only(
                              top: 20,
                            ),
                            child: */
                          title: Text(
                            "Total",
                            style: GoogleFonts.quicksand(
                                fontSize: 19, fontWeight: FontWeight.bold),
                          ),
                          //),
                          trailing: Text(
                            widget.total,
                            style: GoogleFonts.quicksand(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            "Inclusive of taxes & insurance",
                            style: GoogleFonts.quicksand(
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 12,
                ),
                Container(
                  height: 70,
                  width: 470,
                  child: ElevatedButton(
                    onPressed: () {
                      bookVehicles(widget.image, widget.title, widget.Date,
                          widget.Date1, widget.selectedcity);
                      getnotify("Ride Booked",
                          "Your Ride is booked successfully. Get ready for your journey");

                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return PaymentConfirmationScreen(
                                total: widget.total,
                                Date: widget.Date,
                                Date1: widget.Date1);
                          },
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      "Pay Now",
                      style: GoogleFonts.quicksand(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/*import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/carModel.dart';

class VehicleListScreen extends StatelessWidget {
  final List<Vehicle> cars;

  VehicleListScreen({required this.cars});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Vehicles'),
      ),
      body: ListView.builder(
        itemCount: cars.length,
        itemBuilder: (context, index) {
          final vehicle = cars[index];
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vehicle.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('Fuel: ${vehicle.fuel}'),
                  Text('Transmission: ${vehicle.transmission}'),
                  Text('Seats: ${vehicle.seats}'),
                  Text('Price: ₹${vehicle.price}'),
                  Text('Discount: ${vehicle.discount}%'),
                  Text('Distance: ${vehicle.distance} km'),
                  Text('Charge: ₹${vehicle.charge}'),
                  Text('Deposit: ₹${vehicle.deposite}'),
                  Text('Total: ₹${vehicle.total}'),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}*/

/*import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/carModel.dart';

class VehicleListScreen extends StatelessWidget {
  final List<Vehicle> cars;

  const VehicleListScreen({Key? key, required this.cars}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Vehicles'),
      ),
      body: cars.isNotEmpty
          ? ListView.builder(
              itemCount: cars.length,
              itemBuilder: (context, index) {
                final vehicle = cars[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          vehicle.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text('Fuel: ${vehicle.fuel}'),
                        Text('Transmission: ${vehicle.transmission}'),
                        Text('Seats: ${vehicle.seats}'),
                        Text('Price: ₹${vehicle.price}'),
                        Text('Discount: ${vehicle.discount}%'),
                        Text('Distance: ${vehicle.distance} km'),
                        Text('Charge: ₹${vehicle.charge}'),
                        Text('Deposit: ₹${vehicle.deposite}'),
                        Text('Total: ₹${vehicle.total}'),
                      ],
                    ),
                  ),
                );
              },
            )
          : Center(
              child: Text('No vehicles available',
                  style: Theme.of(context).textTheme.headlineLarge),
            ),
    );
  }
}*/
