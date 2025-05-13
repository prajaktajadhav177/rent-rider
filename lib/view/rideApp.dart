import 'dart:async';
import 'dart:developer';

import 'package:abc/data/item_list.dart';
import 'package:abc/model/carModel.dart';
import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:abc/view/navigationbar.dart';
import 'package:abc/view/vehicleInfo.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class RideApp extends StatefulWidget {
  // void filterSearch(
  // // String query
  // List<Map<String,String>> filteredData=[];
  // String query='';
  // ){
  //   if(query.isEmpty){
  //     filteredList=itemList;
  //     filteredbrandList=brandList;
  //     filteredvehicleList=vehicleList;

  //   }else{
  //       filteredList=itemList.where((item)=>item["type"].toLowerCase().contains(query.toLowerCase())).toList();
  //       filteredbrandList=brandList.where((brand)=>brand["type"].toLowerCase().contains(query.toLowerCase())).toList();
  //        filteredvehicleList=vehicleList.where((vehicle)=>vehicle["type"].toLowerCase().contains(query.toLowerCase())).toList();
  //   }
  //   setState((){});
  // }
  RideApp({super.key});
  @override
  _RideAppState createState() => _RideAppState();
}

class _RideAppState extends State with TickerProviderStateMixin {
  // String query
  // final List<Map<String,String>> data=[{
  //   'name':"Cars"
  // },
  // { 'name':"Cycle"},
  // { 'name':"Bike"},
  // { 'name':"Scooty"},
  // { 'name':"Transportation"},

  // ];
  // List<Map<String,String>> filteredData=[];
  // String query='';
  final List<String> hints = [
    "Search for 'Cars'",
    "Search for 'bike'",
    "Search for 'Scooter'"
  ];
  late AnimationController _skyController;
  late AnimationController _carController;
  late Animation _carAnimation;

  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;
  /* final PageController _controller=PageController();
  Timer? _timer;
  int _currentpage=0;*/
  final List<Vehicle> car_list = [];
  Future<void> getCars() async {
    QuerySnapshot response =
        await FirebaseFirestore.instance.collection("Cars").get();
    log("data adding");
    for (var value in response.docs) {
      car_list.add(Vehicle(
          id: value.id,
          image: value["image"],
          title: value["title"],
          fuel: value["fuel"],
          seats: value["seats"],
          price: value["price"],
          discount: value["discount"],
          distance: value["distance"],
          total: value["total"],
          headings: value["heading"],
          ratings: value["ratings"],
          passenger: value["passenger"],
          images: value["images"],
          aim: value["aim"],
          Speed: value["Speed"],
          power: value["power"],
          Mph: value["Mph"],
          wheel: value["wheel"]));
    }
    setState(() {});
    log("data added successfully");
    log("$car_list");
  }

  final List<Vehicle> bike_List = [];
  Future<void> getbike() async {
    QuerySnapshot response =
        await FirebaseFirestore.instance.collection("Bikes").get();
    log("data adding");
    for (var value in response.docs) {
      bike_List.add(Vehicle(
          id: value.id,
          image: value["image"],
          title: value["title"],
          fuel: value["fuel"],
          seats: value["seats"],
          price: value["price"],
          discount: value["discount"],
          distance: value["distance"],
          total: value["total"],
          headings: value["heading"],
          ratings: value["ratings"],
          passenger: value["passenger"],
          images: value["images"],
          aim: value["aim"],
          Speed: value["Speed"],
          power: value["power"],
          Mph: value["Mph"],
          wheel: value["wheel"]));
    }
    setState(() {});
    log("data added successfully");
    log("$bike_List");
  }

  final List<Vehicle> cycle_List = [];
  Future<void> getcycle() async {
    QuerySnapshot response =
        await FirebaseFirestore.instance.collection("Cycles").get();
    log("data adding");
    for (var value in response.docs) {
      cycle_List.add(Vehicle(
          id: value.id,
          image: value["image"],
          title: value["title"],
          fuel: value["fuel"],
          seats: value["seats"],
          price: value["price"],
          discount: value["discount"],
          distance: value["distance"],
          total: value["total"],
          headings: value["heading"],
          ratings: value["ratings"],
          passenger: value["passenger"],
          images: value["images"],
          aim: value["aim"],
          Speed: value["Speed"],
          power: value["power"],
          Mph: value["Mph"],
          wheel: value["wheel"]));
    }
    setState(() {});
    log("data added successfully");
    log("$cycle_List");
  }

  final List<Vehicle> scooty_List = [];
  Future<void> getscooty() async {
    QuerySnapshot response =
        await FirebaseFirestore.instance.collection("Scooty").get();
    log("data adding");
    for (var value in response.docs) {
      scooty_List.add(Vehicle(
          id: value.id,
          image: value["image"],
          title: value["title"],
          fuel: value["fuel"],
          seats: value["seats"],
          price: value["price"],
          discount: value["discount"],
          distance: value["distance"],
          total: value["total"],
          headings: value["heading"],
          ratings: value["ratings"],
          passenger: value["passenger"],
          images: value["images"],
          aim: value["aim"],
          Speed: value["Speed"],
          power: value["power"],
          Mph: value["Mph"],
          wheel: value["wheel"]));
    }
    setState(() {});
    log("data added successfully");
    log("$scooty_List");
  }

  final List<Vehicle> Transportation_List = [];
  Future<void> gettransportation() async {
    QuerySnapshot response =
        await FirebaseFirestore.instance.collection("Transportation").get();
    log("data adding");
    for (var value in response.docs) {
      Transportation_List.add(Vehicle(
          id: value.id,
          image: value["image"],
          title: value["title"],
          fuel: value["fuel"],
          seats: value["seats"],
          price: value["price"],
          discount: value["discount"],
          distance: value["distance"],
          total: value["total"],
          headings: value["heading"],
          ratings: value["ratings"],
          passenger: value["passenger"],
          images: value["images"],
          aim: value["aim"],
          Speed: value["Speed"],
          power: value["power"],
          Mph: value["Mph"],
          wheel: value["wheel"]));
    }
    setState(() {});
    log("data added successfully");
    log("$Transportation_List");
  }

  final CarouselSliderController _carouselController =
      CarouselSliderController();
  int _currentindex = 0;
  int _hintIndex = 0;
  final List<String> _images = [
    "assets/images/i1.png",
    "assets/images/i2.png",
    "assets/images/i3.png",
    "assets/images/i5.png"
  ];

  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchcontroller = TextEditingController();

  String _searchQuery = "";
  @override
  void initState() {
    super.initState();
    getCars();
    getbike();
    getcycle();
    getscooty();
    gettransportation();
    Timer.periodic(Duration(seconds: 2), (timer) {
      setState(
        () {
          _hintIndex = (_hintIndex + 1) % hints.length;
        },
      );
    });
    _skyController =
        AnimationController(vsync: this, duration: Duration(seconds: 5))
          ..repeat(reverse: true);
    _controller =
        AnimationController(vsync: this, duration: Duration(seconds: 5))
          ..repeat(reverse: true);
    _colorAnimation =
        ColorTween(begin: Colors.lightBlueAccent, end: Colors.deepPurple)
            .animate(_controller);
    _carController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 5),
    )..repeat(reverse: false);
    _carAnimation = Tween<double>(
      begin: -100.0,
      end: 400.0,
    ).animate(CurvedAnimation(parent: _carController, curve: Curves.easeInOut));
  }
  // void updateSearch(String value){
  //   setState(() {
  //     query=value.toLowerCase();
  //       filteredData=data.where((item)=>item["name"]!.toLowerCase().contains(query)).toList();
  //   });
  // }

  /* void _startAutoScroll(){
    _timer=Timer.periodic(Duration(seconds: 3),(timer){
      if(_currentpage <_images.length-1){
        _currentpage++;
      }else{
        _currentpage=0;
      }
      _controller.animateToPage(_currentpage, duration: Duration(milliseconds: 400), curve: Curves.easeInOut);
    });
  }*/
  @override
  void dispose() {
    _controller.dispose();
    _skyController.dispose();
    _carController.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal[50],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(builder: (context, Constraints) {
            return AnimatedBuilder(
                animation: Listenable.merge([_colorAnimation, _carAnimation]),
                builder: (context, child) {
                  return Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [_colorAnimation.value!, Colors.white],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                      child: Center(
                        child: Stack(
                          children: [
                            Positioned(
                              left: _carAnimation.value,
                              top: 80,
                              child: Image.asset(
                                "assets/Transportation/rentneha.png",
                                width: 100,
                                height: 80,
                              ),
                            ),
                            Center(
                                child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    "Find your Favourite vehicle",
                                    style: GoogleFonts.quicksand(
                                        fontSize: 40,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: TextField(
                                    style: const TextStyle(
                                      fontSize: 20,
                                    ),
                                    onChanged: (value) {
                                      setState(() {
                                        _searchQuery = value.toLowerCase();
                                      });
                                    },
                                    decoration: new InputDecoration(
                                      prefixIcon: Icon(Icons.search),
                                      hintText: hints[_hintIndex],
                                      hintStyle: GoogleFonts.quicksand(
                                        fontSize: 20,
                                        color: Colors.grey,
                                      ),
                                      border: OutlineInputBorder(),
                                      enabledBorder: const OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(35)),
                                        borderSide: BorderSide(
                                          color: Colors.teal,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ))
                          ],
                        ),
                      ));
                });
          }),

          //   SizedBox(height: 20,),
          /* AnimatedBuilder(animation: _colorAnimation, builder: (context,child){
                      return 
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [_colorAnimation.value!,Colors.white,],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter
                              )
                            ),
                           child: Center(
                             child: Column(
                               children: [
                                 Text("Find your Favourite vehicle",
                                                              
                                                                                                  
                                                                                                  
                                                                                                   
                                                                                        style:GoogleFonts.quicksand(
                                                                                          fontSize: 40,
                                                                                          fontWeight: FontWeight.w700,
                                                                                          color: Colors.white
                                                                                          
                                                                                        ),
                                                                                        
                                                              ),
                               
                                                     
                                                       
                                                       
                                                       
                                    Padding(
                                      padding: const EdgeInsets.all(10.0),
                                      child: TextField(
                                                      controller: _searchcontroller,
                                                      style:const TextStyle(
                                                        fontSize: 20,
                                                      ),
                                                      onChanged: (text) {
                                                        setState(() {
                                                        final  _searchedText=text.toLowerCase();
                                                        });
                                                      },
                                                      
                                                      decoration: new InputDecoration(
                                                        prefixIcon: Icon(Icons.search),
                                                       hintText: "Search Here",
                                                       hintStyle: GoogleFonts.quicksand(
                                                        fontSize: 20,
                                                        color: Colors.grey,
                                                    
                                                       ),
                                                       
                                                       border: OutlineInputBorder(),
                                                       enabledBorder: const OutlineInputBorder(
                                                        
                                                        borderRadius: BorderRadius.all(Radius.circular(35)),
                                                        borderSide: BorderSide(
                                                          color: Colors.teal,
                                                        ),
                                                       ),
                                                       
                                                      ),
                                                      
                                                    ),
                                    ),
                               ],
                             ),
                           ),
                          );
                      }),*/

          /* Container(
                                           // height: 250,
                                           width: MediaQuery.of(context).size.width,
                                            child:   
                                                
                                                  Padding(
                                                    padding: const EdgeInsets.all(8.0),
                                                    child: Text("Find your Favourite vehicle",
                                                    
                                                                                        
                                                                                        
                                                                                         
                                                                              style:GoogleFonts.quicksand(
                                                                                fontSize: 40,
                                                                                fontWeight: FontWeight.w700,
                                                                                color: Colors.white
                                                                                
                                                                              ),
                                                                              
                                                    ),
                                                  ),
                                                  
                                                
                                        
                                            
                                             decoration: BoxDecoration(
                                           gradient: LinearGradient(begin: Alignment.bottomLeft,end: Alignment.bottomRight,colors: [Colors.blue,Colors.teal]),
                                          //color: Colors.teal
                                           ),
                                                            
                                                                          
                                          ),*/
          /*  const SizedBox(
                                  height: 20,
                                ),
                                
                                  Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: TextField(
                                                    controller: _searchcontroller,
                                                    style:const TextStyle(
                                                      fontSize: 20,
                                                    ),
                                                    onChanged: (text) {
                                                      setState(() {
                                                      final  _searchedText=text.toLowerCase();
                                                      });
                                                    },
                                                    
                                                    decoration: new InputDecoration(
                                                      prefixIcon: Icon(Icons.search),
                                                     hintText: "Search Here",
                                                     hintStyle: GoogleFonts.quicksand(
                                                      fontSize: 20,
                                                      color: Colors.grey,
                                                  
                                                     ),
                                                     
                                                     border: OutlineInputBorder(),
                                                     enabledBorder: const OutlineInputBorder(
                                                      
                                                      borderRadius: BorderRadius.all(Radius.circular(35)),
                                                      borderSide: BorderSide(
                                                        color: Colors.teal,
                                                      ),
                                                     ),
                                                     
                                                    ),
                                                    
                                                  ),
                                  ),*/
          /*CarouselSlider(
                                                         
                                      options:CarouselOptions(
                                        height: 200,
                                        autoPlay: true,
                                        autoPlayInterval: Duration(seconds: 3),
                                        enlargeCenterPage: true,
                                      ),
                                      items: _images.map((url){
                                        return Builder(
                                          builder:(BuildContext context){
                                            return Image.asset(url,fit:BoxFit.cover,width: 1000, );
                                          }
                                        );
                                      },
                                    ).toList(),
                                    ),*/

          /*  PageView.builder(
                                  controller: _controller,
                                  itemCount: _images.length,
                                  itemBuilder: (context, index) {
                                    return Image.asset(_images[index],
                                    fit: BoxFit.cover,
                                    );
                                  },
                                ),*/
          /*  Container(
                                  alignment: Alignment.centerLeft,
                                  width: MediaQuery.sizeOf(context).width,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(50) ,
                                    color: Color.fromARGB(255, 213, 212, 212),
                                  ),
                                 child:  Padding(
                                   padding: const EdgeInsets.all(10.0),
                                   child: Icon(Icons.search_outlined),
                                 ),
                                ),*/
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  // mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CarouselSlider(
                      options: CarouselOptions(
                        height: 200,
                        autoPlay: true,
                        autoPlayInterval: Duration(seconds: 3),
                        enlargeCenterPage: true,
                        onPageChanged: (index, reason) {
                          setState(() {
                            _currentindex = index;
                          });
                        },
                      ),
                      items: _images.map(
                        (url) {
                          return Builder(builder: (BuildContext context) {
                            return Image.asset(
                              url,
                              fit: BoxFit.cover,
                              width: 1000,
                            );
                          });
                        },
                      ).toList(),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Center(
                      child: AnimatedSmoothIndicator(
                        activeIndex: _currentindex,
                        count: _images.length,
                        effect: const WormEffect(
                          dotHeight: 12,
                          dotWidth: 12,
                          activeDotColor: Colors.blue,
                          dotColor: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),

                    /* PageView.builder(
                                  controller: _controller,
                                  itemCount: _images.length,
                                  itemBuilder: (context, index) {
                                    return Image.asset(_images[index],
                                    fit: BoxFit.cover,
                                    );
                                  },
                                ),*/
                    //  SizedBox(height: 16),
                    Text(
                      "Cars",
                      style: GoogleFonts.quicksand(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Container(
                      height: 200,
                      //  color: Colors.amber,
                      child: ListView.builder(
                        //shrinkWrap: true,
                        // physics: NeverScrollableScrollPhysics(),
                        scrollDirection: Axis.horizontal,
                        itemCount: car_list.length,
                        itemBuilder: (context, index) {
                          if (_searchQuery.isEmpty ||
                              car_list[index]
                                  .title
                                  .toLowerCase()
                                  .contains(_searchQuery)) {
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => vehicledetail(
                                            //  airbag:car[index]['airbag']!,
                                            price: car_list[index].price,
                                            images: car_list[index].images,
                                            aim: car_list[index].aim,
                                            Mph: car_list[index].Mph,
                                            Speed: car_list[index].Speed,
                                            power: car_list[index].power,
                                            wheel: car_list[index].wheel,
                                            fuel: car_list[index].fuel,
                                            passenger:
                                                car_list[index].passenger,
                                            heading: car_list[index].headings,
                                            ratings: car_list[index].ratings,
                                            image: car_list[index].image,
                                            title: car_list[index].title,
                                            total: car_list[index].total,
                                            discount: car_list[index].discount,
                                            distance: car_list[index].distance,
                                            seats: car_list[index].seats,
                                            id: car_list[index].id)));
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(10)),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.grey.withOpacity(0.5),
                                          spreadRadius: 5,
                                          blurRadius: 7,
                                          offset: Offset(
                                            0,
                                            3,
                                          ))
                                    ]),
                                // color: Colors.pink,
                                margin: EdgeInsets.all(8),
                                height: 200,
                                width: 200,
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Image.asset(
                                        car_list[index].image,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    // SizedBox(height: 20,),
                                    Spacer(),

                                    Text(
                                      car_list[index].title,
                                      style: GoogleFonts.quicksand(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),

                                    Text(car_list[index].price,
                                        style: GoogleFonts.quicksand(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                          color: Colors.teal,
                                        )),
                                  ],
                                ),
                              ),
                            );
                          } else {
                            return Container();
                          }
                        },
                      ),
                    ),
                    SizedBox(height: 16),
                    //  Text('Middle Text'),
                    //  SizedBox(height: 16),
                    Text(
                      "Cycle",
                      style: GoogleFonts.quicksand(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                    Container(
                      height: 200,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: cycle_List.length,
                          itemBuilder: (context, index) {
                            if (_searchQuery.isEmpty ||
                                cycle_List[index]
                                    .title
                                    .toLowerCase()
                                    .contains(_searchQuery)) {
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => vehicledetail(
                                              aim: cycle_List[index].aim,
                                              images: cycle_List[index].images,
                                              Mph: cycle_List[index].Mph,
                                              Speed: cycle_List[index].Speed,
                                              power: cycle_List[index].power,
                                              wheel: cycle_List[index].wheel,
                                              fuel: cycle_List[index].fuel,
                                              passenger:
                                                  cycle_List[index].passenger,
                                              heading:
                                                  cycle_List[index].headings,
                                              ratings:
                                                  cycle_List[index].ratings,
                                              image: cycle_List[index].image,
                                              title: cycle_List[index].title,
                                              total: cycle_List[index].total,
                                              discount:
                                                  cycle_List[index].discount,
                                              distance:
                                                  cycle_List[index].distance,
                                              seats: cycle_List[index].seats,
                                              price: cycle_List[index].price,
                                              id: cycle_List[index].id)));
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(10)),
                                      boxShadow: [
                                        BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            spreadRadius: 5,
                                            blurRadius: 7,
                                            offset: Offset(
                                              0,
                                              3,
                                            ))
                                      ]),
                                  margin: EdgeInsets.all(8),
                                  width: 200,
                                  height: 200,
                                  child: Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Image.asset(
                                          cycle_List[index].image,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Spacer(),
                                      Text(
                                        cycle_List[index].title,
                                        style: GoogleFonts.quicksand(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                      Text(cycle_List[index].price,
                                          style: GoogleFonts.quicksand(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15,
                                              color: Colors.teal))
                                    ],
                                  ),
                                ),
                              );
                            } else {
                              return Container();
                            }
                            ;
                          }),
                    ),
                    SizedBox(height: 16),
                    Text(
                      "Bike",
                      style: GoogleFonts.quicksand(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Container(
                      height: 200,
                      // color: Colors.amber,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: bike_List.length,
                          itemBuilder: (context, index) {
                            if (_searchQuery.isEmpty ||
                                bike_List[index]
                                    .title
                                    .toLowerCase()
                                    .contains(_searchQuery)) {
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => vehicledetail(
                                              aim: bike_List[index].aim,
                                              images: bike_List[index].images,
                                              Mph: bike_List[index].Mph,
                                              Speed: bike_List[index].Speed,
                                              power: bike_List[index].power,
                                              wheel: bike_List[index].wheel,
                                              fuel: bike_List[index].fuel,
                                              passenger:
                                                  bike_List[index].passenger,
                                              heading:
                                                  bike_List[index].headings,
                                              ratings: bike_List[index].ratings,
                                              image: bike_List[index].image,
                                              title: bike_List[index].title,
                                              total: bike_List[index].total,
                                              discount:
                                                  bike_List[index].discount,
                                              distance:
                                                  bike_List[index].distance,
                                              seats: bike_List[index].seats,
                                              price: bike_List[index].price,
                                              id: bike_List[index].id)));
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(10)),
                                      boxShadow: [
                                        BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            spreadRadius: 5,
                                            blurRadius: 7,
                                            offset: Offset(
                                              0,
                                              3,
                                            ))
                                      ]),
                                  //color: Colors.pink,
                                  margin: EdgeInsets.all(8),
                                  height: 200,
                                  width: 200,
                                  child: Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Image.asset(
                                          bike_List[index].image,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Spacer(),
                                      Text(
                                        bike_List[index].title,
                                        style: GoogleFonts.quicksand(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                      Text(bike_List[index].price,
                                          style: GoogleFonts.quicksand(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15,
                                              color: Colors.teal))
                                    ],
                                  ),
                                ),
                              );
                            } else {
                              return Container();
                            }
                            ;
                          }),
                    ),

                    SizedBox(height: 16),
                    Text(
                      "Scooty",
                      style: GoogleFonts.quicksand(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Container(
                      height: 200,
                      // color: Colors.amber,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: scooty_List.length,
                          itemBuilder: (context, index) {
                            if (_searchQuery.isEmpty ||
                                scooty_List[index]
                                    .title
                                    .toLowerCase()
                                    .contains(_searchQuery)) {
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => vehicledetail(
                                                id: scooty_List[index].id,
                                                aim: scooty_List[index].aim,
                                                images:
                                                    scooty_List[index].images,
                                                Mph: scooty_List[index].Mph,
                                                Speed: scooty_List[index].Speed,
                                                power: scooty_List[index].power,
                                                wheel: scooty_List[index].wheel,
                                                fuel: scooty_List[index].fuel,
                                                passenger: scooty_List[index]
                                                    .passenger,
                                                heading:
                                                    scooty_List[index].headings,
                                                ratings:
                                                    scooty_List[index].ratings,
                                                image: scooty_List[index].image,
                                                title: scooty_List[index].title,
                                                total: scooty_List[index].total,
                                                discount:
                                                    scooty_List[index].discount,
                                                distance:
                                                    scooty_List[index].distance,
                                                seats: scooty_List[index].seats,
                                                price: scooty_List[index].price,
                                              )));
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(10)),
                                      boxShadow: [
                                        BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            spreadRadius: 5,
                                            blurRadius: 7,
                                            offset: Offset(
                                              0,
                                              3,
                                            ))
                                      ]),
                                  // color: Colors.pink,
                                  margin: EdgeInsets.all(8),
                                  height: 200,
                                  width: 200,
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        scooty_List[index].image,
                                        // fit: BoxFit.cover,
                                      ),
                                      Spacer(),
                                      Text(
                                        scooty_List[index].title,
                                        style: GoogleFonts.quicksand(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                      Text(scooty_List[index].price,
                                          style: GoogleFonts.quicksand(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15,
                                              color: Colors.teal))
                                    ],
                                  ),
                                ),
                              );
                            } else {
                              return Container();
                            }
                            ;
                          }),
                    ),
                    SizedBox(height: 16),
                    Text(
                      "Transportation",
                      style: GoogleFonts.quicksand(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Container(
                      height: 200,
                      //  color: Colors.amber,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: Transportation_List.length,
                          itemBuilder: (context, index) {
                            if (_searchQuery.isEmpty ||
                                Transportation_List[index]
                                    .title
                                    .toLowerCase()
                                    .contains(_searchQuery)) {
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => vehicledetail(
                                                id: Transportation_List[index]
                                                    .id,
                                                price:
                                                    Transportation_List[index]
                                                        .price,
                                                images:
                                                    Transportation_List[index]
                                                        .images,
                                                aim: Transportation_List[index]
                                                    .aim,
                                                Mph: Transportation_List[index]
                                                    .Mph,
                                                Speed:
                                                    Transportation_List[index]
                                                        .Speed,
                                                power:
                                                    Transportation_List[index]
                                                        .power,
                                                wheel:
                                                    Transportation_List[index]
                                                        .wheel,
                                                fuel: Transportation_List[index]
                                                    .fuel,
                                                passenger:
                                                    Transportation_List[index]
                                                        .passenger,
                                                heading:
                                                    Transportation_List[index]
                                                        .headings,
                                                ratings:
                                                    Transportation_List[index]
                                                        .ratings,
                                                image:
                                                    Transportation_List[index]
                                                        .image,
                                                title:
                                                    Transportation_List[index]
                                                        .title,
                                                total:
                                                    Transportation_List[index]
                                                        .total,
                                                discount:
                                                    Transportation_List[index]
                                                        .discount,
                                                distance:
                                                    Transportation_List[index]
                                                        .distance,
                                                seats:
                                                    Transportation_List[index]
                                                        .seats,
                                              )));
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(10)),
                                      boxShadow: [
                                        BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            spreadRadius: 5,
                                            blurRadius: 7,
                                            offset: Offset(
                                              0,
                                              3,
                                            ))
                                      ]),
                                  // color: Colors.pink,
                                  margin: EdgeInsets.all(8),
                                  height: 200,
                                  width: 200,
                                  child: Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Image.asset(
                                          Transportation_List[index].image,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Spacer(),
                                      Text(
                                        Transportation_List[index].title,
                                        style: GoogleFonts.quicksand(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                      Text(Transportation_List[index].price,
                                          style: GoogleFonts.quicksand(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15,
                                              color: Colors.teal))
                                    ],
                                  ),
                                ),
                              );
                            } else {
                              return Container();
                            }
                            ;
                          }),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      // bottomNavigationBar:  bottomNavBarInfo(),
    );
  }
}
