import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:untitled1/profile.dart';

class control extends StatefulWidget {
  const control({super.key});

  @override
  State<control> createState() => _controlState();
}

class _controlState extends State<control> {

  final DatabaseReference _myRTDB = FirebaseDatabase.instanceFor(
      app: Firebase.app(),
      databaseURL: "https://untitled1-1afd8-default-rtdb.asia-southeast1.firebasedatabase.app")
      .ref();

  bool led = false;

  void readSwitchStatus(){
    _myRTDB.child("actuator/led").onValue.listen(
        (event){
          setState(() {
            led = event.snapshot.value as bool? ?? false;
          });
        }
    );
  }

  void updateLedSwitch(bool value){
    _myRTDB.child("actuator/led").set(value);
    setState(() {
      led = value;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    readSwitchStatus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        toolbarHeight: 100,
        title: Text("Control Panel"),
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
              child: Row(
                children: [
                  Text("Led Switch"),
                  Switch(
                      value: led,
                      onChanged: (bool value){
                        updateLedSwitch(value);
                      }
                  ),
                ],
              )
            ),



          ],
        ),
      ),

    );
  }
}
