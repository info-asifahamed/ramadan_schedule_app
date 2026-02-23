import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Image.asset("assets/images/menu_bar.png"),
                    SizedBox(width: 10,),
                    Text("Home", style: GoogleFonts.playfairDisplay(
                      fontSize: 20, color: Color(0xFF000000),
                      fontWeight: FontWeight.bold,
                    ),),
                  ],
                ),
                Container(
                  height: 30, width: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFCE5D8).withOpacity(0.76),
                    image: DecorationImage(image: AssetImage('assets/images/bell_notification.png'))
                  ),
                ),
              ],
            ),
          ),
          Divider(thickness: 2,),
          SizedBox(height: 10),

          Container(
            height: 143, width: 367,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(
                image: AssetImage("assets/images/1st_container.png"),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              children: [
                SizedBox(height: 30,),
                Text("Today", style: GoogleFonts.playfairDisplay(fontSize: 16, color: Color(0xFFFFFFFF), fontWeight: FontWeight.bold,),),
                SizedBox(height: 1,),
                Text("6th Ramadan ", style: GoogleFonts.playfairDisplay(fontSize: 14, color: Color(0xFFFFFFFF), fontWeight: FontWeight.normal,),),
                Text("Monday, 24 February 2026", style: GoogleFonts.playfairDisplay(fontSize: 14, color: Color(0xFFFFFFFF), fontWeight: FontWeight.normal,),),
                SizedBox(height: 5,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 20, width: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                      ),
                      child: Center(child: Text("Sehri Time: 5:08 am", style: GoogleFonts.playfairDisplay(fontSize: 11, color: Color(0xFF000000), fontWeight: FontWeight.normal,),)),
                    ),
                    SizedBox(width: 10,),
                    Container(
                      height: 20, width: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                      ),
                      child: Center(child: Text("Efter Time: 6:00 pm", style: GoogleFonts.playfairDisplay(fontSize: 11, color: Color(0xFF000000), fontWeight: FontWeight.normal,),)),
                    ),
                  ],
                ),
              ],
            ),
          ),

        ],
      ),

    );
  }
}
