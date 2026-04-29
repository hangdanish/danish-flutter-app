import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:untitled1/profile.dart';

class dashboard extends StatefulWidget {
  const dashboard({super.key});

  @override
  State<dashboard> createState() => _dashboardState();
}

class _dashboardState extends State<dashboard> {

  final DatabaseReference _myRTDB = FirebaseDatabase.instanceFor(
      app: Firebase.app(),
      databaseURL: "https://untitled1-1afd8-default-rtdb.asia-southeast1.firebasedatabase.app")
      .ref();

  String rssi = "0";

  void _readSensor(){
    _myRTDB.child("Sensor/rssi").onValue.listen(
            (event){
              final Object? rssiData = event.snapshot.value;

              setState(() {
                rssi = rssiData.toString();
              });

            });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _readSensor();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        toolbarHeight: 100,
        title: Text("Dashboard"),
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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              color: Colors.transparent,
              elevation: 6,
              margin: EdgeInsets.all(20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
                side: const BorderSide(
                  color: Colors.greenAccent,
                  width: 2,),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.wifi,
                      color: Colors.greenAccent,
                      size: 50,
                    ),
                    SizedBox(height: 10,),
                    Text("RSSI Sensor", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),),
                    SizedBox(height: 8,),
                    Text("$rssi db", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),),
                  ],
                ),
              ),
            ),



          ],
        ),
      ),

    );
  }
}
