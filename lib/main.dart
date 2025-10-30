import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    height: 178,
                    width: 128,
                    decoration: BoxDecoration(
                      color: Color(0xFFB3B0AB),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Image(
                      image: AssetImage("assets/Personal Photo.jpg"),
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: 15),
                  Column(
                    children: [
                      Text(
                        "Mohammed Al Ateegi",
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "AI Developer | Front-End Dev",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w300,
                          color: Colors.grey[800],
                        ),
                      ),
                      SizedBox(height: 14),
                      Row(
                        children: [
                          CustomIconStyle(icon: Icons.mail),
                          SizedBox(width: 15),
                          CustomIconStyle(icon: Icons.phone),
                          SizedBox(width: 15),
                          CustomIconStyle(icon: Icons.video_call),
                          SizedBox(width: 15),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                "About",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 8),
              Text(
                "AI developer and data scientist skilled in building intelligent automation and machine learning solutions.Proven success in developing Copilot Studio agents and real-time vision models that streamline workflows andtransform data into deployable products. Adept at integrating AI systems with business tools like Power Apps,Teams, and Outlook to deliver measurable impact. ",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
              ),
              SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text("Address", style: TextStyle(fontSize: 24)),
                            Icon(Icons.location_on_outlined, color: Colors.grey[800],),
                          ],
                        ),
                        Text(" 7288 Nahdah Dist. Villa 4\nUthman Bin Sanad Al Basri"),
                        SizedBox(height: 16),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text("Company", style: TextStyle(fontSize: 24)),
                            Icon(Icons.work_outline_outlined, color: Colors.grey[800],),
                          ],
                        ),
                        Text("Riyadh Air - IT Dept.\nSunday - Thursday\n9:00 AM - 5:00 PM"),
                            SizedBox(width: 50),
                      ],
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Image(
                          image: AssetImage("assets/home_map_img.png"),
                          height: 200,
                          width: 150,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomIconStyle extends StatelessWidget {
  const CustomIconStyle({super.key, required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Icon(icon, color: Colors.black, size: 32),
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        color: Colors.black26,
        borderRadius: BorderRadius.circular(14),
      ),
    );
  }
}
