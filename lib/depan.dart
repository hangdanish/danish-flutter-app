import 'package:flutter/material.dart';
import 'package:untitled1/home.dart';
import 'package:untitled1/profile.dart';
import 'package:untitled1/slide.dart';

class depan extends StatefulWidget {
  const depan({super.key});

  @override
  State<depan> createState() => _depanState();
}

class _depanState extends State<depan> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ClipOval(
                child: Image.asset("assets/images/tikus.jpg", height: 220, width: 220, fit: BoxFit.cover)),

            SizedBox(height: 45),

            Text("Welcome to my App", style: TextStyle(color: Colors.greenAccent, fontSize: 17)),

            SizedBox(height: 40),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(240, 70),
                backgroundColor: Colors.transparent,
                shape: RoundedRectangleBorder( // Add this
                  borderRadius: BorderRadius.circular(10),
                  side: const BorderSide(
                    color: Colors.greenAccent,
                    width: 2,
                  ),// Adjust value as needed
                ),
              ),
                onPressed: (){
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Welcome my Hero'),
                    ),
                  );
                  Future.delayed(const Duration(seconds: 2), () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => home()),
                    );
                  });

                  Navigator.push(context, MaterialPageRoute(builder: (context)=>home()));
                },
                child: Text("Home", style: TextStyle(color: Colors.greenAccent, fontSize: 17),)),

            SizedBox(height: 50),


          ],
        ),
      ),
    );
  }
}
