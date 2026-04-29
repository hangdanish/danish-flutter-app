import 'package:flutter/material.dart';

class dua extends StatefulWidget {
  const dua({super.key});

  @override
  State<dua> createState() => _duaState();
}

class _duaState extends State<dua> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.greenAccent,

      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("SIAP", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40, color: Colors.white),)
          ],
        ),
      ),
    );
  }
}
