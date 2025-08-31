import 'package:flutter/material.dart';

class Uihelper {
  static CustomImage({required String img}) {
    return Image.asset("assets/images/$img",fit: BoxFit.cover,);
  }

  static CustomText({
    required String text,
    required Color color,
    required fontweight,
    String? fontfamily,
    required double fontsize,
  }) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontsize,
        fontWeight: fontweight,
        fontFamily:
            fontfamily ??
            "regular", // if given than impleament otherwise regular fontfamily will be in role
        color: color,
      ),
    );
  }

  static CustomTextField({required TextEditingController controller}) {
    return Container(
      height: 37,
      width: 346,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        border: Border.all(color: Color(0XFFC5C5C5)),
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: "search 'ice-cream'",
          prefixIcon: Icon(Icons.search),
          suffixIcon: Icon(Icons.mic),
        ),
      ),
    );
  }

  static CustomButton(VoidCallback callback) {
    return Container(
      height: 18, 
      width: 30,
      
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: Color(0XFF27AF34),
        ),
        borderRadius: BorderRadius.circular(4),


      ),

      child: Center(child: Text("Add",style: TextStyle(fontSize: 6, color: Color(0XFF27AF34 )),),),
    );
  }
}
