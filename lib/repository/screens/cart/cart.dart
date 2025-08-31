import 'package:blinkit/repository/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class Cart extends StatefulWidget {
  @override
  State<Cart> createState() => _cartscreen();
}

class _cartscreen extends State<Cart> {
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: Colors.white,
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
                child:  Uihelper.CustomTextField(controller: searchController),
              )
            ],
          ),

          Positioned(
            child: Image.asset('assets/images/carting.png',
            height: 250,
            width: 250,)
            ),

            Uihelper.CustomText(text: "Reordering will be easy", color: Color(0XFF000000), fontweight: FontWeight.bold, fontsize: 16,fontfamily: 'bold'),
            Uihelper.CustomText(text: "Items you order will show up here so you can buy", color: Color(0XFF000000), fontweight: FontWeight.bold, fontsize: 12),
            Uihelper.CustomText(text: "them again easily", color: Color(0XFF000000), fontweight: FontWeight.bold, fontsize: 12),
            SizedBox(height: 30,),
            Row(children: [
              SizedBox(width: 20,),
              Uihelper.CustomText(text: "Bestsellers", color: Color(0XFF000000), fontweight: FontWeight.bold, fontsize: 16,fontfamily: "bold")
            ],),
            SizedBox(height: 20,),
            Row(
              children: [
                SizedBox(
                  height: 100,
                  width: 390,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      
                SizedBox(width: 1,),
                Stack(
                  children: [
                    Container(
                      height: 110,
                      width: 150,
                      child: Image.asset('assets/images/milk.jpg',height: 180, width: 110,),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 94,left: 90),
                      child: Uihelper.CustomButton((){}),)
                  ],
                ),
                SizedBox(width: 1,),
                Stack(
                  children: [
                    Container(
                      height: 200,
                      width: 100,
                      child: Image.asset('assets/images/tomato.jpg',height: 90, width:200,),
                    ),
                    
                    Padding(
                      padding: EdgeInsets.only(top: 94,left: 90),
                      child: Uihelper.CustomButton((){}),)
                  ],
                ),
                SizedBox(width: 1,),
                 Stack(
                  children: [
                    Container(
                      height: 110,
                      width: 120,
                      child: Image.asset('assets/images/potato.jpg',height: 150, width:120,),
                    ),
                    
                    Padding(
                      padding: EdgeInsets.only(top: 94,left: 90),
                      child: Uihelper.CustomButton((){}),)
                  ],
                ),
                SizedBox(width: 1,),
                
              ],
                    
                  ),)
              ]

            ),

           
         
        ],
      ),
      )
    );
  }
}
