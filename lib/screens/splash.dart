import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  // simulate a 2 second delay and route to the home page
  void loadData() async {
    await Future.delayed(Duration(seconds: 2));

    Navigator.pushNamed(context, '/login');
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal[900],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/icons/stethoscope.svg',
              color: Colors.white,
              width: 80,
              height: 80,
            ),
            SizedBox(height: 5,),
            Text(
              'MediConnect',
              style: TextStyle(
                fontSize: 38,
                fontWeight: FontWeight(800),
                color: Colors.white
              ),
            ),
            SizedBox(height: 10,),
            Text(
              'Your doctor, anywhere. Anytime.',
              style: TextStyle(
                color: const Color.fromARGB(255, 205, 205, 205),
                fontWeight: FontWeight(550),
                fontSize: 19.5,
                letterSpacing: 0
              ),
            ),
            SizedBox(height: 35,),
            SpinKitCircle(
              color: const Color.fromARGB(255, 182, 182, 182),
              size: 50,
            ),
          ],
        ),
      ),
    );
  }
}