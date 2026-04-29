import 'package:flutter/material.dart';
import 'package:untitled1/calculator.dart';
import 'package:untitled1/home.dart';
import 'package:untitled1/satu.dart';
import 'package:untitled1/signin.dart';

class profile extends StatefulWidget {
  const profile({super.key});

  @override
  State<profile> createState() => _profileState();
}

class _profileState extends State<profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        toolbarHeight: 100,
        title: Text("Home"),
        centerTitle: true,
        backgroundColor: Colors.greenAccent,
      ),

      body: Padding(
        padding: const EdgeInsets.all(50.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          
              SizedBox(height: 10),
          
              Center(
                child:             ClipOval(
                    child: Image.asset("assets/images/tikus.jpg", height: 220, width: 220, fit: BoxFit.cover)),
              ),
          
              SizedBox(height: 70),
          
              Text("Username:", style: TextStyle(fontSize: 18)),
          
              SizedBox(height: 20),
          
              Text("Phone Number:", style: TextStyle(fontSize: 18)),
          
              SizedBox(height: 20),
          
              Text("Email:", style: TextStyle(fontSize: 18)),
          
              SizedBox(height: 20),
          
              Text("Password:", style: TextStyle(fontSize: 18)),
          
              SizedBox(height: 50),
          
              Center(
                child:Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
          
                    SizedBox(
                      height: 60,
                      width: 130,
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.greenAccent,
                          ),
                          onPressed: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>satu()));
                          },
                          child: Text("Sign Out", style: TextStyle(color: Colors.black, fontSize: 16))),
                    ),
          
                    SizedBox(width: 50),
          
                    SizedBox(
                      height: 60,
                      width: 130,
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.greenAccent,
                          ),
                          onPressed: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>signin()));
                          },
                          child: Text("Sign In", style: TextStyle(color: Colors.black, fontSize: 16))),
                    ),
          
                  ],
                ),
              ),
          
              SizedBox(height: 20),
          
            ],
          ),
        ),
      ),

    );
  }
}
