import 'package:blinkit/repository/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class Printscreen extends StatefulWidget {
  @override
  State<Printscreen> createState() => _printscreen();
}

class _printscreen extends State<Printscreen> {
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFFBF0CE),
      body: 
        
         Column(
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
            SizedBox(height: 30,),
            Uihelper.CustomText(text: "Print Store", color: Colors.black, fontweight: FontWeight.bold, fontsize: 32,),
            Uihelper.CustomText(text: "Blinkit ensures secure prints at every stage", color: Color(0XFF9C9C9C), fontweight: FontWeight.bold, fontsize:  14),
            SizedBox(height: 40,),
            Stack(
              children: [
                Container(
              height: 200,
              width: 361,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.white
              ),
              child: Column(

                children: [
                  SizedBox(height: 20,),
                  
                 Row(
                  children: [ 
                  SizedBox(width: 20,),
                  Uihelper.CustomText(text: "Documents", color: Colors.black, fontweight: FontWeight.bold, fontsize: 14)
                  ],),
                  
                  SizedBox(height: 10,),
                  Row(
                    children: [
                      SizedBox(width: 20,),
                      Icon(Icons.star,size: 15,),
                      Uihelper.CustomText(text: "  price starting at rs 3/page", color: Color(0XFF9C9C9C), fontweight: FontWeight.normal, fontsize: 14),
                     
                      
                      
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    children: [
                      SizedBox(width: 20,),
                      Icon(Icons.star,size: 15,),
                      Uihelper.CustomText(text: "  Paper quality: 70GSM", color: Color(0XFF9C9C9C), fontweight: FontWeight.normal, fontsize: 14),
          
                      
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    children: [
                      SizedBox(width: 20,),
                      Icon(Icons.star,size: 15,),
                      Uihelper.CustomText(text: "  Single side prints", color: Color(0XFF9C9C9C), fontweight: FontWeight.normal, fontsize: 14),
          
                      
                    ],
                  ),
                  SizedBox(height: 15,),
                  Row(
                    children: [
                      SizedBox(width: 20,),
                      SizedBox(
                    height: 45,
                    width: 130, 

                    child: ElevatedButton(
                      onPressed: (){},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0XFF27AF34),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        )
                      ), 
                      child: Text("Upload Files",style: TextStyle(
                        fontSize: 14,
                        color: Colors.white
                      ),)),
                    
                    )
                    ],
                  ),

                 
                
                

                ],
                
              ),
              
             )
             ,

             Positioned(
              top: 60,
              right: 20,
              child: SizedBox(
                height: 100,
                width: 100,
                child: Image.asset('assets/images/docs.jpg'),
              )
              )
              ],
            )
          ],
        ),
      
    );
  }
}
