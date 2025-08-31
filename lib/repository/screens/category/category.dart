import 'package:blinkit/repository/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class Category extends StatefulWidget {
  @override
  State<Category> createState() => _categoryscreen();
}

class _categoryscreen extends State<Category> {
  var groceryKitchen = [
    {"img": "veg.jpg", "text": "vegetable & \nFruits "},

    {"img": "atta.jpg", "text": "atta, Dal & \nRice "},

    {"img": "oil.jpg", "text": "Oil, ghee & \nMasala "},

    {"img": "dairy.jpg", "text": "Dairy, Bread & \nMilk "},

    {"img": "biscuits.jpg", "text": "Biscuits & \nBakery "},
  ];

  var groceryKitchen2 = [
    {"img": "dryfruits.jpg", "text": "dry-fruits "},

    {"img": "kitchen.jpg", "text": "Kitchen\nappliances "},

    {"img": "cofee.jpg", "text": "cofee "},

    {"img": "cream.jpg", "text": " cream "},

    {"img": "magie.jpg", "text": "noodles"},
  ];

  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  height: 200,
                  width: double.infinity,
                  color: Color(0XFFF7CB45),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 20),
                      Row(
                        children: [
                          SizedBox(width: 20),

                          Uihelper.CustomText(
                            text: 'Blinkit.in',
                            color: Colors.black,
                            fontweight: FontWeight.bold,
                            fontsize: 15,
                            fontfamily: "bold",
                          ),
                        ],
                      ),

                      Row(
                        children: [
                          SizedBox(width: 20),
                          Uihelper.CustomText(
                            text: '16 minutes',
                            color: Colors.black,
                            fontweight: FontWeight.bold,
                            fontsize: 20,
                            fontfamily: "bold",
                          ),
                        ],
                      ),

                      Row(
                        children: [
                          SizedBox(width: 20),
                          Uihelper.CustomText(
                            text: 'HOME',
                            color: Colors.black,
                            fontweight: FontWeight.bold,
                            fontsize: 14,
                            fontfamily: "bold",
                          ),
                          Uihelper.CustomText(
                            text: ' - Rishav sharma , Himachal-Pradesh',
                            color: Colors.black,
                            fontweight: FontWeight.bold,
                            fontsize: 12,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Positioned(
                  right: 20,
                  bottom: 63,
                  child: CircleAvatar(
                    radius: 15,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: Colors.black, size: 20),
                  ),
                ),

                Positioned(
                  bottom: 10,
                  left: 16,
                  child: Uihelper.CustomTextField(controller: searchController),
                ),
              ],
            ),

            SizedBox(height: 30),
            Row(
              children: [
                SizedBox(width: 20),
                Uihelper.CustomText(
                  text: "Grocery & Kitchen",
                  color: Colors.black,
                  fontweight: FontWeight.bold,
                  fontsize: 14,
                  fontfamily: "bold",
                ),
              ],
            ),

            Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: 20),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 8.0,right: 8.0),
                            child: Container(
                              
                              height: 150,
                              width: 80,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.black
                              ),
                              child: Uihelper.CustomImage(
                                img: groceryKitchen[index]["img"].toString(),
                              ),
                            ),
                          ),
                          Text("${groceryKitchen[index]["text"]}"),
                        ],
                      ),
                    );
                  },
                  itemCount: groceryKitchen.length,
                ),
              ),
            ),
            
            
           

            Expanded(
              
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(left: 8.0,right: 8.0), 
                    child: Column(
                      
                      children: [
                         Container(
                          height: 80,
                          width: 80,
                          child: Uihelper.CustomImage(img: groceryKitchen2[index]["img"].toString() ),
                         ),
                          Text("${groceryKitchen2[index]["text"]}"),
                      ],
                    ));
                },
              itemCount: groceryKitchen2.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
