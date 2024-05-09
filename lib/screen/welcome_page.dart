import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:newspaper_app/screen/homepage.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        //appBar: AppBar(title: Text('Welcome to ')),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'Welcome to the News Reader App',
                textAlign: TextAlign.center,
                style: TextStyle(
                    letterSpacing: 3,
                    fontSize: 50,
                    color: Colors.green,
                    fontWeight: FontWeight.bold),
              ),
              // SizedBox(
              //   height: MediaQuery.sizeOf(context).height * 0.1,
              // ),
              ClipOval(
                child: Image.asset(
                  'image/news1.png',
                  fit: BoxFit.cover,
                  matchTextDirection: true,
                ),
              ),
              SizedBox(height: 5),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  elevation: 10,
                  shadowColor: Colors.black.withOpacity(0.5),
                  minimumSize: Size(10, 5),
                  padding: EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                //style: const ButtonStyle(backgroundColor: Colors.blue),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const HomePage(),
                    ),
                  );
                },
                child: const Text(
                  'Get Started',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
