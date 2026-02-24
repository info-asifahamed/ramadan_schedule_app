import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TasbihCounterPage extends StatefulWidget {
  const TasbihCounterPage({super.key});

  @override
  State<TasbihCounterPage> createState() => _TasbihCounterPageState();
}

class _TasbihCounterPageState extends State<TasbihCounterPage> {

  bool isOn = false; //switch state
  int counter = 46;  //example counter value
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Tasbih Counter",
          style: GoogleFonts.playfairDisplay(
            fontSize: 20,
            color: Color(0xFF000000),
            fontWeight: FontWeight.normal,
          ),
        ),
        leading: Image.asset("assets/images/arrow-back-outline.png"),
        actions: [
          Padding(
            padding: EdgeInsets.all(12),
            child: Container(
              height: 70,
              width: 85,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFCEC5D8).withOpacity(.8),
                image: DecorationImage(
                  image: AssetImage(
                      "assets/images/bell_notification.png"),
                ),
              ),
            ),
          )
        ],
      ),


      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10),
            Center(
              child: Container(
                height: 447,
                width: 328,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: AssetImage(
                        "assets/images/tasbih_counter_section.png"),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      Color(0xFF764CA5).withOpacity(.72),
                      BlendMode.darken,
                    ),
                  ),
                ),
                child: Column(
                  children: [
        
                    SizedBox(height: 40),
        
                    Text(
                      "الله أكبر",
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 23,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
        
                    SizedBox(height: 28),
        
                    Container(
                      height: 24,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.65),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(
                        child: Text(
                          "0:00:40",
                          style: GoogleFonts.dmSans(
                            fontSize: 15,
                            color: Color(0xFF764CA5),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
        
                    SizedBox(height: 33),
        
                    Text(
                      "Tasbih Counter",
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
        
                    SizedBox(height: 33),
        
                    Text(
                      counter.toString().padLeft(3, '0'),
                      style: GoogleFonts.dmSans(
                        fontSize: 40,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
        
                    SizedBox(height: 33),
        
                    GestureDetector(
                          onTap: () {
                            setState(() {
                              isOn = !isOn;
                            });
                          },
                          child: AnimatedContainer(
                            duration: Duration(milliseconds: 250),
                            height: 39,
                            width: 93,
                            padding: EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              gradient: LinearGradient(
                                colors: isOn
                                    ? [Color(0xFF3B235A), Color(0xFF764CA5)]
                                    : [Color(0xFF2D1D3F), Color(0xFF2D1D3F)],
                              ),
                            ),
                            child: Align(
                              alignment:
                              isOn ? Alignment.centerRight : Alignment.centerLeft,
                              child: AnimatedContainer(
                                duration: Duration(milliseconds: 250),
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFFA8A0B8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black26,
                                      blurRadius: 4,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                    SizedBox(height: 30),

                    //3 functional button/image
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/images/reset_button.png"),
                        SizedBox(width: 30,),
                        Image.asset("assets/images/stop_button.png"),
                        SizedBox(width: 30,),
                        Image.asset("assets/images/pause_button.png"),
                      ],
                    )
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
        
            //add theme
            Padding(
              padding: const EdgeInsets.only(right: 229),
              child: Text(
                "Add Theme",
                style: GoogleFonts.playfairDisplay(
                  fontSize: 19,
                  color: Color(0xFF000000),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        
            SizedBox(height: 19),
        
            //theme ROW => 2 container
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  height: 155, width: 158,
                  decoration: BoxDecoration(
                    color: Colors.purple,
                    borderRadius: BorderRadius.circular(9),
                    image: DecorationImage(image: AssetImage("assets/images/theme_1.png")),
                  ),
                ),
                Container(
                  height: 155, width: 158,
                  decoration: BoxDecoration(
                    color: Colors.purple,
                    borderRadius: BorderRadius.circular(9),
                    image: DecorationImage(image: AssetImage("assets/images/theme_2.png")),
                  ),
                ),
              ],
            ),

          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Color(0xFF9F81BE),   // 🟣 Purple background
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white,
          items: [
            BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/images/home_icon.png")), label: "Home"),
            BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/images/calendar_icon.png")), label: "Calender"),
            BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/images/schedule_icon.png")), label: "Schedule"),
            BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/images/settings_icon.png")), label: "Settings"),
      ]),

    );
  }
}