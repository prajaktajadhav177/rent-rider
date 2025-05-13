import 'dart:developer';
import 'dart:ui';

import 'package:abc/model/liked_vehicle_model.dart';
import 'package:abc/view/booking_details.dart';
import 'package:abc/view/like_page.dart';
import 'package:abc/view/navigationbar.dart';
import 'package:abc/view/page2.dart';
import 'package:abc/view/ride.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:abc/view/rideApp.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class vehicledetail extends StatefulWidget {
  //const vehicledetail({super.key});
  final String image;
  final String title;
  final String ratings;
  final String heading;
  final String passenger;
  final String fuel;
  final String wheel;
  final String power;
  final String Mph;
  final String Speed;
  final String aim;
  final String price;
  final List images;
  final String total;
  final String discount;
  final String seats;
  final String distance;
  final String id;
  
  //String airbag;

  // List<Map<String,String>> details=[{'heading':"car Info"}];
  vehicledetail(
      {super.key,
      required this.id,
      required this.image,
      required this.title,
      required this.ratings,
      required this.heading,
      required this.passenger,
      required this.fuel,
      required this.wheel,
      required this.power,
      required this.Mph,
      required this.Speed,
      required this.aim,
      required this.price,
      required this.images,
      required this.discount,
      required this.distance,
      required this.total,
      required this.seats,
     });

  @override
  State<vehicledetail> createState() => _vehicledetailState();
}

class _vehicledetailState extends State<vehicledetail>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Alignment> _colorAnimation;
  bool is_favorite = false;
  bool isLiked = true;
  Future<void> likedVehicles(String image, String name, String price,
      String discount, String seats, String fuel, String distance,String id) async {
    // await FirebaseFirestore.instance.collection("likedVehicles").add({
    //   "image": image,
    //   "title": name,
    //   "price": price,
    //   "fuel": fuel,
    //   "seats": seats,
    //   "discount": discount,
    //   "distance": distance,
    //   "id":id
    // });
    await FirebaseFirestore.instance.collection("likedVehicles").doc(id).set({
      "image": image,
      "title": name,
      "price": price,
      "fuel": fuel,
      "seats": seats,
      "discount": discount,
      "distance": distance,
      "id":id
    });


    log("Liked vehicle $name");
  }

  // late ValueNotifier<double> _pageNotifier;
  final PageController _pageController = PageController(viewportFraction: 0.8);
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 5),
    )..repeat(reverse: true);

    _colorAnimation = Tween(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    _pageController.dispose();
    super.dispose();
  }
  // final List<String> photourls=["assets/Transportation/c24.png","assets/Transportation/c24.png","assets/Transportation/c24.png",

  //];

  final List<likedVehicleModel> likes = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //s  backgroundColor: Colors.teal[50],
      body: Center(
        child: Column(
          //mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SizedBox(height: 10,),

            /* AnimatedBuilder(
                          animation: ,
                           return Container(
                              child: Column(
                                children: [
                                  Expanded(child: PageView.builder(
                                    controller: _pageController,
                                    itemCount: widget.images.length,
                                    itemBuilder: (context,index){
                                      return AnimatedBuilder(animation: _pageController, 
                                      builder: (context,child){
                                        double value=1.0;
                                        if(_pageController.position.haveDimensions){
                                          value=_pageController.page!-index;
                                          value=(1-(value.abs()*0.3)).clamp(0.8, 1.0);
                                        }
                                        return Transform.scale(
                                          scale: value,
                                          child: Column(
                                            children: [
                                              Container(
                                                margin: EdgeInsets.symmetric(horizontal: 10,vertical: 20),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(16),
                                                  image: DecorationImage(
                                                    image: AssetImage(widget.images[index]),
                                                    fit: BoxFit.cover
                                                    ),
                                                ),
                                              ),
                                            
                                          
                                           SizedBox(height: 16,),
                                       Center(child: SmoothPageIndicator(controller: _pageController, count: 3,effect: ExpandingDotsEffect(activeDotColor: Colors.blue,dotColor: Colors.grey,dotHeight: 8,dotWidth: 8,spacing: 6),)),
                                            ],
                                          ),
                                        );
                                      }
                                      );
                                    }
                                    )),s
                                ],
                              ),
                            ),
                         );*/

            /*AnimatedBuilder(animation: _colorAnimation,
                           builder: (context,child){
                            return Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(colors: [_colorAnimation.value!,Colors.white],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                ),
                              ),
                              child: Row(
                                children: [
                                  
                                   Stack(
                                     children: [ Padding(
                                       padding: const EdgeInsets.all(8.0),
                                       child: PageView(controller: _pageController,
                                       children: [
                                        Image.asset(widget.images[0]),
                                        Image.asset(widget.images[1],),
                                        Image.asset(widget.images[2],),
                                        Image.asset(widget.images[3],),
                                                                       
                                       ],),
                                     ),
                                     ],
                                   ),
                                
                              
                               SizedBox(height: 16,),
                               Center(child: SmoothPageIndicator(controller: _pageController, count: 3,effect: ExpandingDotsEffect(activeDotColor: Colors.blue,dotColor: Colors.grey,dotHeight: 8,dotWidth: 8,spacing: 6),)),
                                ],
                              ),
                            );
                           }
                           ),*/
            Expanded(
              child: Container(
                width: MediaQuery.of(context).size.width,
                color: Colors.grey[350],
                child: PageView(
                  controller: _pageController,
                  children: [
                    Image.asset(
                      widget.images[0],
                    ),
                    Image.asset(
                      widget.images[1],
                      // fit: BoxFit.cover,
                      //
                    ),
                    Image.asset(
                      widget.images[2],
                    ),
                    Image.asset(
                      widget.images[3],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Center(
                child: SmoothPageIndicator(
              controller: _pageController,
              count: 3,
              effect: const ExpandingDotsEffect(
                  activeDotColor: Colors.blue,
                  dotColor: Colors.grey,
                  dotHeight: 8,
                  dotWidth: 8,
                  spacing: 6),
            )),

            /*   ListView.builder(scrollDirection: Axis.horizontal,
                                 itemCount: widget.images.length,
                                 itemBuilder: (context,index){
                                  return Container(
                                    margin: EdgeInsets.symmetric(horizontal: 5),
                              
                                    height: 250,
                                    width: MediaQuery.of(context).size.width,
                                  //  child: Image.asset(widget.image),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                                       borderRadius: BorderRadius.all(Radius.circular(10)),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.grey.withOpacity(0.5),
                                                          spreadRadius: 5,
                                                          blurRadius: 7,
                                                          offset: Offset(0,3, )
                                                        )
                                                      ]
                                    ),
                                   child: Image.asset(widget.images[index]),
                                    );
                                 }
                                 ),
                               */

            //  const SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text(
                    widget.title,
                    style: GoogleFonts.quicksand(
                        fontWeight: FontWeight.bold, fontSize: 22),
                  ),
                  const Spacer(),
                  GestureDetector(
                      onTap: () async {
                        setState(() {
                          is_favorite = !is_favorite;
                        });

                        if (is_favorite == true) {
                          likedVehicles(
                              widget.image,
                              widget.title,
                              widget.price,
                              widget.discount,
                              widget.seats,
                              widget.fuel,
                              widget.distance,widget.id);
                        }else{
                          log("Data deleted");
                          await FirebaseFirestore.instance.collection("likedVehicles").doc(widget.id).delete();
                        }

                        //  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>VehicleRentalApp(  image: widget.image,price: widget.price,title:widget.title,distance:widget.distance,discount:widget.discount,seats:widget.seats,total:widget.total,fuel: widget.fuel, )));
                      },
                      child: Icon(
                          is_favorite ? Icons.favorite : Icons.favorite_border,
                          color: is_favorite ? Colors.red : Colors.black))
                ],
              ),
            ),
            // SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                widget.price,
                style: GoogleFonts.quicksand(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.teal),
              ),
            ),
            Row(
              children: [
                const Icon(
                  Icons.star,
                  color: Colors.amber,
                ),
                Text(
                  widget.ratings,
                  style: GoogleFonts.quicksand(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                ),
                Text(
                  " (100+ Review)",
                  style: GoogleFonts.quicksand(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                widget.heading,
                style: GoogleFonts.quicksand(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: Colors.black),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  const Icon(
                    Icons.people,
                    color: Colors.blue,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(widget.passenger),
                  const SizedBox(
                    width: 45,
                  ),
                  const Icon(
                    Icons.local_gas_station,
                    color: Colors.blue,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(widget.fuel),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Container(
                width: 300,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),

                  border: Border.all(color: Colors.black),
                  color: Colors.blue[100],

                  // color: Colors.grey[300]
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      //     Icon(Icons.),

                      Text(
                        "Wheels:- ",
                        style: GoogleFonts.quicksand(
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                          // color: Colors.teal
                        ),
                      ),

                      Text(
                        widget.wheel,
                        style: GoogleFonts.quicksand(
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                          // color: Colors.teal
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      //   Text("Manufactured In-"),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Container(
                width: 300,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),

                  border: Border.all(color: Colors.black),
                  color: Colors.blue[100],

                  //color: Colors.grey[300]
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Manufactured In- India",
                    style: GoogleFonts.quicksand(
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      // color: Colors.teal
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Container(
                width: 300,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),

                  border: Border.all(color: Colors.black),
                  color: Colors.blue[100],

                  // color: Colors.grey[300]
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Driving Type:- Manual",
                    style: GoogleFonts.quicksand(
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      // color: Colors.teal
                    ),
                  ),
                ),
              ),
            ),

            // const  Icon(Icons.ac_unit),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                widget.aim,
                style: GoogleFonts.quicksand(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: Colors.black),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Container(
                    height: 80,
                    width: 80,
                    //color: Colors.amber,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),

                      border: Border.all(color: Colors.black),
                      color: Colors.orange,

                      // color: Colors.amber,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Max Power",
                          style: GoogleFonts.quicksand(
                              fontWeight: FontWeight.w700,
                              //fontSize: 16,
                              color: Colors.white),
                        ),
                        Text(
                          widget.power,
                          style: GoogleFonts.quicksand(
                              fontWeight: FontWeight.w700,
                              //  fontSize: 16,
                              color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: 30,
                  ),
                  Container(
                    height: 80,
                    width: 80,
                    //color: Colors.amber,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),

                      border: Border.all(color: Colors.black),
                      color: Colors.orange,
                      // color: Colors.amber,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "0-60 Mph",
                          style: GoogleFonts.quicksand(
                              fontWeight: FontWeight.w700,
                              //  fontSize: 16,
                              color: Colors.white),
                        ),
                        Text(
                          widget.Mph,
                          style: GoogleFonts.quicksand(
                              fontWeight: FontWeight.w700,
                              //  fontSize: 16,
                              color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: 30,
                  ),
                  Container(
                    height: 80,
                    width: 80,
                    //   color: Colors.blue[100],
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.black),
                      color: Colors.orange,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Top Speed",
                          style: GoogleFonts.quicksand(
                              fontWeight: FontWeight.w700,
                              //  fontSize: 16,
                              color: Colors.white),
                        ),
                        Text(
                          widget.Speed,
                          style: GoogleFonts.quicksand(
                              fontWeight: FontWeight.w700,
                              //  fontSize: 16,
                              color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),

            // SizedBox(width: 100,),

            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      //Navigator.pushNamed(/SecondScreen, routeName);
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => MainApp(
                                price: widget.price,
                                total: widget.total,
                                seats: widget.seats,
                                fuel: widget.fuel,
                                image: widget.image,
                                title: widget.title,
                               
                              )));
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: 200,
                      height: 50,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color:
                              Colors.blue // Color.fromARGB(255, 50, 173, 162),
                          ),
                      child: Text(
                        "Book",
                        style: GoogleFonts.quicksand(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),

      // bottomNavigationBar:  bottomNavBarInfo(),
    );
  }
}
