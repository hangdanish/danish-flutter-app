import 'package:flutter/material.dart';
import 'package:untitled1/Coding%20Language.dart';
import 'package:untitled1/calculator.dart';
import 'package:untitled1/dashboard.dart';
import 'package:untitled1/last_dashboard.dart';
import 'package:untitled1/profile.dart';
import 'package:untitled1/satu.dart';
import 'package:untitled1/slide.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(


      appBar: AppBar(
        toolbarHeight: 100,
        title: Text("Home"),
        centerTitle: true,
        backgroundColor: Colors.greenAccent,
        actions: [
          IconButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>profile()));
              },
              icon: Icon(Icons.person, color: Colors.white,))
        ],
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // SizedBox(height: 30),
              //
              // Text("what's you wannna do?", style: TextStyle(fontSize: 18)),
          
              SizedBox(height: 70),

              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(280, 70),
                    backgroundColor: Colors.transparent,
                    shape: RoundedRectangleBorder( // Add this
                      borderRadius: BorderRadius.circular(10),
                      side: const BorderSide(
                        color: Colors.greenAccent,
                        width: 2,),// Adjust value as needed
                    ),
                  ),
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Ikan()));
                  },
                  child: Text("App Last", style: TextStyle(color: Colors.greenAccent, fontSize: 17))),

              SizedBox(height: 70),
          
              // ElevatedButton(
              //     style: ElevatedButton.styleFrom(
              //       minimumSize: Size(280, 70),
              //       backgroundColor: Colors.transparent,
              //       shape: RoundedRectangleBorder( // Add this
              //         borderRadius: BorderRadius.circular(10),
              //         side: const BorderSide(
              //           color: Colors.greenAccent,
              //           width: 2,),// Adjust value as needed
              //       ),
              //     ),
              //     onPressed: (){
              //       Navigator.push(context, MaterialPageRoute(builder: (context)=>calculator()));
              //     },
              //     child: Text("BMI Calculator", style: TextStyle(color: Colors.greenAccent, fontSize: 17))),
              //
              // SizedBox(height: 70),
              //
              // ElevatedButton(
              //     style: ElevatedButton.styleFrom(
              //       minimumSize: Size(280, 70),
              //       backgroundColor: Colors.transparent,
              //       shape: RoundedRectangleBorder( // Add this
              //         borderRadius: BorderRadius.circular(10),
              //         side: const BorderSide(
              //           color: Colors.greenAccent,
              //           width: 2,),// Adjust value as needed
              //       ),
              //     ),
              //     onPressed: (){
              //       Navigator.push(context, MaterialPageRoute(builder: (context)=>slide()));
              //     },
              //     child: Text("Options", style: TextStyle(color: Colors.greenAccent, fontSize: 17))),
              //
              // SizedBox(height: 70),
              //
              // ElevatedButton(
              //     style: ElevatedButton.styleFrom(
              //       minimumSize: Size(280, 70),
              //       backgroundColor: Colors.transparent,
              //       shape: RoundedRectangleBorder( // Add this
              //         borderRadius: BorderRadius.circular(10),
              //         side: const BorderSide(
              //           color: Colors.greenAccent,
              //           width: 2,),
              //       ),
              //     ),
              //     onPressed: (){
              //       Navigator.push(context, MaterialPageRoute(builder: (context)=>code()));
              //     },
              //     child: Text("Code language", style: TextStyle(color: Colors.greenAccent, fontSize: 17))),
              //
              // SizedBox(height: 70),
              //
              // ElevatedButton(
              //     style: ElevatedButton.styleFrom(
              //       minimumSize: Size(280, 70),
              //       backgroundColor: Colors.transparent,
              //       shape: RoundedRectangleBorder( // Add this
              //         borderRadius: BorderRadius.circular(10),
              //         side: const BorderSide(
              //           color: Colors.greenAccent,
              //           width: 2,),
              //       ),
              //     ),
              //     onPressed: (){
              //       Navigator.push(context, MaterialPageRoute(builder: (context)=>dashboard()));
              //     },
              //     child: Text("Dashboard", style: TextStyle(color: Colors.greenAccent, fontSize: 17))),

              // SizedBox(height: 70),

            ],
          ),
        ),
      ),
    );
  }
}
