import 'package:farmerapp/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';

class AgriplantHomeScreen extends StatelessWidget {
  const AgriplantHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: headerParts(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
           searchBarAndFilter(),
           SizedBox(height:20),
           SizedBox(
            height: 200,
            child: Container(
              decoration:BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: const Color.fromARGB(255, 205, 255, 207),
              ),
              child: Padding(
                padding:EdgeInsets.all(12),
                child: Row(
                  children:[
                    Flexible(child: Column(
                      children:[
                      Text("Best Crops and Products",
                        style:TextStyle(
                        color:const Color.fromARGB(255, 0, 156, 5),
                        fontSize: 20,
                        letterSpacing: -.5,
                        fontWeight: FontWeight.bold,
                      ),
                      ),
                      Text(
                        "At Fresh Quality & Afforable price",
                        style:TextStyle(fontSize:16),
                        ),
                        FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: ContinuousRectangleBorder(
                            borderRadius:BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: (){}, 
                        child: const Text("Order Now"),
                        ),
                    ]
                    )
                    ),
                    Center(
                      child: Image.asset("assets/veg_image.png",
                      width:190,),
                    )
                  ],
                  ),
                ),
            ),
            ),
        ],
        ),
    );
  }

  Row searchBarAndFilter() {
    return Row(
          children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search Here...",
                hintStyle: TextStyle(color: Colors.grey.shade400,
                ),
                isDense: true,
                contentPadding: const EdgeInsets.all(15),
                border:const  OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(10),

                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide:BorderSide(
                    color: Colors.green.shade300,
                ),
                borderRadius: BorderRadius.all(Radius.circular(10),
                ),

                 ),
                 prefixIcon: Icon(
                  IconlyLight.search,
                  color:Colors.grey,
                  ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left:12),
            child:IconButton(
              style:IconButton.styleFrom(
                backgroundColor: Colors.green,
                shape: ContinuousRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  ),
              ),
              onPressed: (){}, 
              icon: Icon(
                IconlyLight.filter, 
                color:Colors.white,
                size:33
              ),
                ),
            ),
      ],
    );
  }

  AppBar headerParts() {
    return AppBar(
      backgroundColor: Colors.white,
      centerTitle: false,
      title: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.black12,
            child: const Icon(Icons.menu),
          ),
          const SizedBox(width: 10),
          const Column(
            children: [
              Text(
                  "Hi User! 👋",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
              ),
               Text(
                  "Enjoy user Services",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black45,
                  ),
              ),
            ],
          )
        ],
      ),
      actions: [
        Padding(padding: EdgeInsets.only(right: 10), 
        child: Stack(
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.notifications,
                size:30,
                color: maingreencolor,
              ),
            ),
           const Positioned(
            right: 12,
            top: 12,
              child: CircleAvatar(
                radius:6.5,
                backgroundColor: Colors.red,
                child:Center(child: Text('3',style:TextStyle(color:Colors.white,fontSize: 9 ),
                ),
                )
              ),
            ),
          ],

        ),
        ),
      ],

    );
  }
}