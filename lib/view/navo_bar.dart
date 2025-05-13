import 'package:abc/main.dart';
import 'package:abc/view/booking_details.dart';
import 'package:abc/view/lastscreen.dart';
import 'package:abc/view/like_page.dart';
import 'package:abc/view/my_bookings.dart';
import 'package:abc/view/notification_screen.dart';
import 'package:abc/view/page2.dart';
import 'package:abc/view/payment_page.dart';
import 'package:abc/view/ride.dart';
import 'package:abc/view/rideApp.dart';
import 'package:abc/view/setting_screen.dart';
import 'package:abc/view/vehicleInfo.dart';
import 'package:flutter/material.dart';

class NavbarScreen extends StatefulWidget {
  const NavbarScreen({super.key});

  @override
  State<NavbarScreen> createState() => _NavbarScreenState();
}

class _NavbarScreenState extends State<NavbarScreen> {
  int _selectedIndex = 0;

  final List screenList = [
    RideApp(),
    VehicleRentalApp(
      image: "",
      price: "",
      title: "",
      distance: "",
      discount: "",
      seats: "",
      total: "",
      fuel: "",
      selectedcity: "",
    ),
    NotificationScreen(),
    LastScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: screenList.elementAt(_selectedIndex),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.teal,
          unselectedItemColor: Colors.grey,
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.favorite_border_outlined),
              label: 'Likes',
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.notifications),
              label: 'Notifications',
            ),
            BottomNavigationBarItem(
              icon: const Icon(
                Icons.person,
              ),
              label: 'Profile',
            ),
          ],
        ));
  }
}
