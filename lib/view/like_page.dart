import 'dart:developer';

import 'package:abc/model/booked_vehicle_Model.dart';
import 'package:abc/model/liked_vehicle_model.dart';
import 'package:abc/view/booking_details.dart';
import 'package:abc/view/ride.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
//import 'package:flutter_application_1/model/carModel.dart';
//import 'package:flutter_application_1/view/booking_details.dart';
import 'package:google_fonts/google_fonts.dart';

class VehicleRentalApp extends StatefulWidget {
  final String image;
  final String price;
  final String title;
  final String discount;
  final String distance;
  final String seats;
  final String total;
  final String fuel;
  final String selectedcity;

  VehicleRentalApp(
      {super.key,
      required this.image,
      required this.price,
      required this.title,
      required this.distance,
      required this.discount,
      required this.seats,
      required this.total,
      required this.fuel,
      required this.selectedcity});

  @override
  _VehicleRentalAppState createState() => _VehicleRentalAppState();
}

class _VehicleRentalAppState extends State<VehicleRentalApp> {
  final List<likedVehicleModel> likes = [];
  @override
  void initState() {
    super.initState();
    getlikedVehicles();
  }

  Future<void> getlikedVehicles() async {
    QuerySnapshot response =
        await FirebaseFirestore.instance.collection("likedVehicles").get();

    for (int i = 0; i < response.docs.length; i++) {
      likes.add(likedVehicleModel(
              image: response.docs[i]['image'],
              price: response.docs[i]['price'],
              title: response.docs[i]['title'],
              distance: response.docs[i]['distance'],
              discount: response.docs[i]['discount'],
              seats: response.docs[i]['seats'],
              fuel: response.docs[i]['fuel'],
              Id: response.docs[i].id)
          // likedVehicleModel(image: value["image"], title: value["title"],distance: value["distance"],price: value["price"],discount:value["discount"],seats: value["seats"],fuel: value["fuel"],Id:value["id"])
          );
    }
    setState(() {});
  }

  //bool sortByPriceAscending = true;

  /*void sortCarsByPrice() {
    setState(() {
      car.sort((var1, var2) => sortByPriceAscending
          ? var1.price.compareTo(var2.price)
          : var2.price.compareTo(var1.price));
      sortByPriceAscending = !sortByPriceAscending;
    });
  }*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      //backgroundColor: Colors.amber,
      appBar: AppBar(
        title: const Text('Pune'),
        actions: [
          /*IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: () {},
          ),*/
          /*IconButton(
            icon: const Icon(Icons.sort),
            onPressed:(){}
          ),*/
        ],
      ),
      body: likes.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/images/nolike.gif"),
                  Text(
                    "Not liked Yet!!",
                    style: GoogleFonts.quicksand(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.only(
                top: 8,
                left: 5,
                right: 8,
                bottom: 2,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Vehicles available',
                    style: GoogleFonts.quicksand(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView.builder(
                      itemCount: likes.length,
                      itemBuilder: (context, index) {
                        final like = likes[index];
                        return Padding(
                          padding: const EdgeInsets.only(
                            left: 3,
                          ),
                          child: Container(
                            //height: 299,
                            //width: 20,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              //color: Colors.blue[50],
                              color: Colors.grey[50],
                            ),

                            child: Padding(
                              padding: const EdgeInsets.all(7),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        /*const SizedBox(
                                  height: 10,
                                ),*/
                                        Container(
                                          height: 150,
                                          width: 180,
                                          child: Image.asset(
                                            like.image,
                                            fit: BoxFit.fill,
                                            // width: 240,
                                            //height: 200,
                                          ),
                                        ),
                                      ]),
                                  const SizedBox(width: 17),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          like.title,
                                          style: GoogleFonts.quicksand(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold),
                                        ),
                                        Row(children: [
                                          Text(
                                            like.fuel,
                                            style: GoogleFonts.quicksand(
                                              fontSize: 14,
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 3,
                                          ),
                                          Text(
                                            "| Manual |",
                                            style: GoogleFonts.quicksand(
                                              fontSize: 14,
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 3,
                                          ),
                                          Text(
                                            like.seats,
                                            style: GoogleFonts.quicksand(
                                              fontSize: 14,
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 2,
                                          ),
                                          Text(
                                            "seats",
                                            style: GoogleFonts.quicksand(
                                              fontSize: 14,
                                            ),
                                          ),
                                        ]),
                                        const SizedBox(
                                          height: 2,
                                        ),
                                        Text(
                                          like.price,
                                          style: GoogleFonts.quicksand(
                                              color: Colors.teal,
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Container(
                                          height: 50,
                                          width: 140,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            //color: Colors.orange,
                                            color: Colors.grey[100],
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.grey
                                                    .withOpacity(0.3),
                                                spreadRadius: 1,
                                                blurRadius: 1,
                                                offset: Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                          child: Center(
                                            child: Text(
                                              'GET FLAT ${like.discount}% off\nUSE CODE DRIVE',
                                              style: GoogleFonts.quicksand(
                                                color: Colors.orange,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 7,
                                        ),
                                        Text(
                                          '${like.distance} KM | Prices exclude fuel cost',
                                          style: GoogleFonts.quicksand(
                                              fontSize: 12, color: Colors.grey),
                                        ),
                                        const SizedBox(
                                          height: 6,
                                        ),
                                        Row(
                                          children: [
                                            GestureDetector(
                                              child: ElevatedButton(
                                                onPressed: () {
                                                  Navigator.of(context).push(
                                                    MaterialPageRoute(
                                                      builder: (context) {
                                                        return MainApp(
                                                          price: widget.price,
                                                          total: widget.total,
                                                          seats: widget.seats,
                                                          fuel: widget.fuel,
                                                          image: widget.image,
                                                          title: widget.title,
                                                        );
                                                      },
                                                    ),
                                                  );
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  minimumSize:
                                                      const Size(125, 50),
                                                  backgroundColor: Colors.blue,
                                                ),
                                                child: Text(
                                                  'Book',
                                                  style: GoogleFonts.quicksand(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(
                                              height: 58,
                                              //width: 26,
                                            ),
                                            /*Padding(
                                        padding: const EdgeInsets.only(
                                          left: 20,
                                        ),*/
                                            //child:
                                            IconButton(
                                              icon: const Icon(
                                                Icons.favorite,
                                                color: Colors.red,
                                              ),
                                              onPressed: () async {
                                                print(like.Id);
                                                await FirebaseFirestore.instance
                                                    .collection("likedVehicles")
                                                    .doc(like.Id)
                                                    .delete();
                                                likes.removeAt(index);

                                                setState(() {});
                                                log("removed from liked card");
                                              },
                                            ),
                                            //),
                                            SizedBox(
                                              height: 10,
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

/*class CarCard extends StatelessWidget {
  final Vehicle car;

  CarCard({required this.car});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(
            vertical: 8,
          ),
          child: Expanded(
            child: Container(
              //color: Colors.blue[50],
              //height: 299,
              //width: 20,
              //decoration: BoxDecoration(),
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /*const SizedBox(
                                height: 10,
                              ),*/
                        Image.asset(
                          'assets/car1.png',
                          width: 150,
                          height: 100,
                        ),
                      ],
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            car.name,
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          Text(
                              '${car.fuel} | ${car.transmission} | ${car.seats} Seats'),
                          Text(
                            '₹${car.price}',
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Container(
                            height: 60,
                            width: 140,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              //color: Colors.orange,
                              color: Colors.grey[100],
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.3),
                                  spreadRadius: 1,
                                  blurRadius: 1,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Center(
                              child: Text(
                                'GET FLAT ${car.discount}% off\nUSE CODE DRIVE',
                                style: const TextStyle(color: Colors.orange),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 7,
                          ),
                          Text(
                            '${car.distance} KM | Prices exclude fuel cost',
                            style: const TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(
                            height: 6,
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) {
                                          return BookingDetails(
                                            vehicle: car,
                                          );
                                        },
                                      ),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    minimumSize: const Size(125, 50),
                                    backgroundColor: Colors.teal,
                                  ),
                                  child: const Text(
                                    'Book',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 60,
                              ),
                              /*Padding(
                                      padding: const EdgeInsets.only(
                                        left: 20,
                                      ),*/
                              //child:
                              IconButton(
                                icon: const Icon(
                                  Icons.favorite_border,
                                  color: Colors.black,
                                ),
                                onPressed: () {},
                              ),
                              //),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
        //],
      },
    );
  }
}*/
