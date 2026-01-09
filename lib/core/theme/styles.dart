
import 'package:flutter/painting.dart';

class Styles {
   //static const String fontName = "Poppins";
  TextStyle h1TextStyleBold(Color color){
  return TextStyle(fontSize: 20,fontWeight: FontWeight.w700,color: color,);
}
  TextStyle h1TextStyleSemiBold(Color color){
  return TextStyle(fontSize: 20,fontWeight: FontWeight.w600,color: color);
}

TextStyle largeBodyTextRegular(Color color) {
    return TextStyle( fontWeight: FontWeight.w400, fontSize: 16, color: color);
  }

TextStyle smalBodyTextMedium(Color color){
  return TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: color);
}
TextStyle smalBodyTextRegular(Color color){
  return TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: color);
}
 TextStyle caption1TextMedium(Color color) {
    return TextStyle( fontWeight: FontWeight.w500, fontSize: 12, color: color);
  }
}