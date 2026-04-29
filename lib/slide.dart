import 'package:flutter/material.dart';
import 'package:untitled1/profile.dart';

class slide extends StatelessWidget {
  const slide({super.key});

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

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [

            SizedBox(height: 70),

            Text("What's monster your choose"),

            SizedBox(height: 20),

            SizedBox(height: 200,
              child: CarouselView(
                    itemExtent: MediaQuery.of(context).size.width * 0.50,
                    shrinkExtent: 150,
                    children: [
                      _slidemonster("assets/images/naga.png"),
                      _slidemonster("assets/images/carberus.png"),
                      _slidemonster("assets/images/phoenix.png"),
                      _slidemonster("assets/images/ikan.png"),
                    ]),
            ),

            SizedBox(height: 70,),

            Text("Lets choose yours, weapon!!!"),

            SizedBox(height: 20,),

            SizedBox(height: 200,
              child: CarouselView(
                  itemExtent: MediaQuery.of(context).size.width * 0.50,
                  shrinkExtent: 150,
                  children: [
                    _slideweapon("assets/images/pedang.png"),
                    _slideweapon("assets/images/tukul.png"),
                    _slideweapon("assets/images/spear.png"),
                    _slideweapon("assets/images/bow.png"),
                  ]),
            ),

          ],
        ),
      ),
    );
  }


  Widget _slidemonster(String monster){
    return Container(
      child: Center(
          child: Image.asset(monster,height: double.infinity ,width: double.infinity, fit: BoxFit.fill,)),
    );
  }

  Widget _slideweapon(String weapon){
    return Container(
      child: Center(
          child: Image.asset(weapon,height: double.infinity ,width: double.infinity, fit: BoxFit.fill,)),
    );
  }


}
