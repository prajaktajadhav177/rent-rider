import 'package:abc/model/booked_vehicle_model.dart';
import 'package:abc/model/notification_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'lastScreen.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  int? selectedIndex; // Keep track of the selected item
  final List<NotificationModel> notify = [];
  Future<void> getnotify() async {
    QuerySnapshot response =
        await FirebaseFirestore.instance.collection("Notification").get();

    for (var value in response.docs) {
      notify.add(NotificationModel(
        title: value["title"],
        message: value["message"],
      ));
    }
    setState(() {});
  }

  @override
  void initState() {
    getnotify();
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /*
      appBar: AppBar(
        title: Text(
          "Notifications",
          style: GoogleFonts.quicksand(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blue,
        elevation: 4,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(
              text: "Cards",
            ),
            Tab(
              text: "List",
            ),
          ],
        ),
      ),*/

      appBar: AppBar(
        title: Text(
          "Notifications",
          style: GoogleFonts.quicksand(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blue,
        elevation: 4,
      ),
      body: notify.isEmpty
          ? Center(
              child: Text(
                "No Notifications Yet",
                style: GoogleFonts.quicksand(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
          : Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: ListView.builder(
                    itemCount: notify.length,
                    itemBuilder: (context, index) {
                      final notification = notify[index];
                      final isSelected =
                          selectedIndex == index; // Check if selected
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.notifications_active,
                                      size: 30,
                                      color: isSelected
                                          ? Colors.blue
                                          : Colors.blue.shade400,
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      notification.title,
                                      style: GoogleFonts.quicksand(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold),
                                    )
                                  ],
                                ),
                              ),
                              const SizedBox(height: 5),
                              Container(
                                  child: Text(
                                notification.message,
                                style: GoogleFonts.quicksand(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromARGB(255, 102, 101, 101)),
                              )),
                              Divider(color: Colors.grey.shade300),
                            ],
                          ),
                        ),
                      );
                    }),
              ),
            ),
    );
  }
}
