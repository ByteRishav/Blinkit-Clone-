import 'package:blinkit/repository/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  @override
  State<Homescreen> createState() => _homescreen();
}

class _homescreen extends State<Homescreen> {
  var megaSale = [
    {"img": "candles.jpg", "text": "Lights\nCandles"},
    {"img": "chocklates.jpg", "text": "confectionry\nitems"},
    {"img": "appliances.jpg", "text": "appliances"},
    {"img": "home.jpg", "text": "Home\nlives"},
  ];

  var products = [
    {"img": "candle.jpg", "text": "Candles", "price": "79"},
    {"img": "confec.jpg", "text": "Sweets", "price": "79"},
    {"img": "diwalipack.jpg", "text": "Diwali-Pack", "price": "79"},
  ];
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                color: Colors.red,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 20),
                    Row(
                      children: [
                        SizedBox(width: 20),

                        Uihelper.CustomText(
                          text: 'Blinkit.in',
                          color: Colors.white,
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
                          color: Colors.white,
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
                          color: Colors.white,
                          fontweight: FontWeight.bold,
                          fontsize: 14,
                          fontfamily: "bold",
                        ),
                        Uihelper.CustomText(
                          text: ' - Rishav sharma , Himachal-Pradesh',
                          color: Colors.white,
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
          Container(height: 1, width: double.infinity, color: Colors.white),
          Container(
            height: 250,
            width: double.infinity,
            color: Colors.red,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      height: 100,
                      width: 50,
                      child: Uihelper.CustomImage(img: 'crackers.jpg'),
                    ),

                    Uihelper.CustomText(
                      text: "Mega Diwali Sale",
                      color: Colors.white,
                      fontweight: FontWeight.bold,
                      fontsize: 20,
                      fontfamily: 'bold',
                    ),
                    Container(
                      height: 100,
                      width: 50,
                      child: Uihelper.CustomImage(img: 'crackers.jpg'),
                    ),
                  ],
                ),

                Expanded(
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.all(8),
                        child: Column(
                          children: [
                            Container(
                              height: 90,
                              width: 80,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: ClipRRect(
                                child: Uihelper.CustomImage(
                                  img: megaSale[index]["img"].toString(),
                                ),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(18),
                                ),
                              ),
                            ),

                            Uihelper.CustomText(
                              text: megaSale[index]["text"].toString(),
                              color: Colors.white,
                              fontweight: FontWeight.normal,
                              fontsize: 14,
                            ),
                          ],
                        ),
                      );
                    },
                    itemCount: megaSale.length,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Container(
                        height: 100,
                        width: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          child: Uihelper.CustomImage(
                            img: products[index]["img"].toString(),
                          ),
                        ),
                      ),
                      Uihelper.CustomText(text: products[index]["text"].toString(), color: Colors.black, fontweight: FontWeight.normal, fontsize: 14),
                      Row(children: [
                        Icon(Icons.timer),
                        SizedBox(width: 5,),
                        Uihelper.CustomText(text: "16 mins", color: Colors.black, fontweight: FontWeight.normal, fontsize: 14)
                      ],),

                      Row(
                        
                        children: [
                        Icon(Icons.currency_rupee),
                        SizedBox(width: 2,),
                        Uihelper.CustomText(text: products[index]["price"].toString(), color: Colors.black, fontweight: FontWeight.normal, fontsize: 14)
                      ],),
                      
                    ],
                  ),
                );
              },
              itemCount: products.length,
            ),
          ),
        ],
      ),
    );
  }
}
