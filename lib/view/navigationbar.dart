import 'package:abc/view/like_page.dart';
import 'package:flutter/material.dart';

class bottomNavBarInfo extends StatefulWidget {
   bottomNavBarInfo({super.key});

  @override
  State<bottomNavBarInfo> createState() => _bottomNavBarInfoState();
}

class _bottomNavBarInfoState extends State<bottomNavBarInfo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
        bottomNavigationBar: 
    Container(
      decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.bottomLeft,end: Alignment.bottomRight,colors: [ Colors.blue, Colors.teal]),),
      height: 70,
      child:  Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          
         // const SizedBox(width: 30,),
          Icon(Icons.home,
          size: 40,
          
          ),
          //const SizedBox(width: 65,),
          GestureDetector(
            /*onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context){
                return VehicleRentalApp(image: image, price: price, title: title, distance: distance, discount: discount, seats: seats, total: total)
              }));
            },*/
            child: Icon(Icons.favorite_border_outlined,
            size: 40,
            
            ),
          ),
          //const SizedBox(width: 65,),
          Icon(Icons.notifications,
          size: 40,
          
          ),
         // const SizedBox(width: 65,
          
      
          
          Icon(Icons.person,
          size: 40,
          
          ),
        ],
      ),
    )
    );
  }
}