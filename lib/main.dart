// Group 4 Information
// Sarim Shah - 22K4299
// Rayyan Zafar - 22K4561
// Abdul Moiz Farooq - 21K4911
// Abdul Ali Ahmed - 21K3379

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AnimationPage(),
    );
  }
}

class AnimationPage extends StatelessWidget {
  const AnimationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Flutter Animations"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),

            Text(
              "Explicit Animation (Fade)",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            FadeInLogo(),

            Divider(height: 40),

            Text(
              "Implicit Animation",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            AnimatedBox(),
          ],
        ),
      ),
    );
  }
}

//EXPLICIT

class FadeInLogo extends StatefulWidget {
  const FadeInLogo({super.key});

  @override
  _FadeInLogoState createState() => _FadeInLogoState();
}

class _FadeInLogoState extends State<FadeInLogo>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    animation = Tween<double>(begin: 0, end: 1).animate(controller);

    controller.repeat(reverse: true); // loop
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: animation,
      child: FlutterLogo(size: 100),
    );
  }
}

// IMPLICIT

class AnimatedBox extends StatefulWidget {
  @override
  _AnimatedBoxState createState() => _AnimatedBoxState();
}

class _AnimatedBoxState extends State<AnimatedBox> {
  double width = 100;
  double height = 100;
  Color color = Colors.blue;
  BorderRadius borderRadius = BorderRadius.circular(10);

  void changeBox() {
    setState(() {
      width = width == 100 ? 200 : 100;
      height = height == 100 ? 200 : 100;
      color = color == Colors.blue ? Colors.red : Colors.blue;
      borderRadius = borderRadius == BorderRadius.circular(10)
          ? BorderRadius.circular(50)
          : BorderRadius.circular(10);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedContainer(
          duration: Duration(seconds: 1),
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: borderRadius,
          ),
        ),
        SizedBox(height: 10),
        ElevatedButton(
          onPressed: changeBox,
          child: Text("Animate"),
        ),
      ],
    );
  }
}