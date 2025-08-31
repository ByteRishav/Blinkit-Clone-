import 'package:blinkit/repository/screens/bottomnav/bottomnavscreen.dart';
import 'package:blinkit/repository/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  @override
  State<Login> createState() => _LoginScreen();
}

class _LoginScreen extends State<Login> {
  @override
  Widget build(BuildContext contex) {
    return Scaffold(
      body: Center(
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Uihelper.CustomImage(img: 'loginphoto.png'),
            SizedBox(height: 30),
            Uihelper.CustomImage(img: 'logoo.png'),
            SizedBox(height: 20),
            Uihelper.CustomText(
              text: "India's last minute app",
              color: Colors.black,
              fontweight: FontWeight.bold,
              fontsize: 20,
              fontfamily: "bold",
            ),
            SizedBox(height: 20),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Container(
                height: 200,
                width: 350,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                ),

                child: Column(
                  children: [
                    SizedBox(height: 24),
                    Uihelper.CustomText(
                      text: "Rishav",
                      color: Colors.black,
                      fontweight: FontWeight.w500,
                      fontsize: 14,
                    ),
                    SizedBox(height: 8),
                    Uihelper.CustomText(
                      text: "XXXXX-15341",
                      color: Colors.black,
                      fontweight: FontWeight.bold,
                      fontsize: 14,
                      fontfamily: "bold",
                    ),
                    SizedBox(height: 20),
                    SizedBox(
                      height: 48,
                      width: 295,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Bottomnavscreen(),
                            ),
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Uihelper.CustomText(
                              text: "Login with",
                              color: Colors.white,
                              fontweight: FontWeight.bold,
                              fontsize: 15,
                            ),
                            SizedBox(width: 8),
                            Image.asset(
                              "assets/images/zomato-statisticscopy.jpg",
                              height: 23,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Uihelper.CustomText(
                      text:
                          "Access your saved addresses from Zomato automatically",
                      color: Color(0XFF9C9C9C),
                      fontweight: FontWeight.normal,
                      fontsize: 10,
                    ),
                    SizedBox(height: 10),
                    Uihelper.CustomText(
                      text: "or login with phone number",
                      color: Color(0XFF269237),
                      fontweight: FontWeight.normal,
                      fontsize: 14,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
