import 'package:flutter/material.dart';
import 'package:untitled1/profile.dart';

class calculator extends StatefulWidget {
  const calculator({super.key});

  @override
  State<calculator> createState() => _calculatorState();
}

class _calculatorState extends State<calculator> {

  double height = 1.0;
  TextEditingController weightController = TextEditingController();

  AlertDialog PopUp(double height, double weight){

    double bmi = weight/(height*height);
    String category = "";

    if(bmi < 18.5){
      category = "Underweight";
    }

    else if(bmi >= 18.5 && bmi < 25){
      category = "Normal";
    }

    else if(bmi >= 25 && bmi < 30){
      category = "Overweight";
    }

    else if(bmi >= 30 && bmi < 35){
      category = "Obes";
    }

    else if(bmi >= 35){
      category = "Obes dooh";
    }

    return AlertDialog(
      title: Text("Your BMI"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text("${bmi.toStringAsFixed(2)}"),
          Text(category)
        ],
      ),
    );
  }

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

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [

              SizedBox(height: 50),

              Image.asset("assets/images/table.png"),

              SizedBox(height: 90),

              Text("${height.toStringAsFixed(2)}m"),

              Slider(
                min: 0.00,
                  max: 3.00,
                  value: height,
                  activeColor: Color(0xFF0156D1),     // filled part
                  inactiveColor: Colors.grey,
                  onChanged: (heightValue){
                    setState(() {
                      height = heightValue;
                    });
                  }),

              Text("height (m)", style: TextStyle(fontSize: 20),),

              SizedBox(height: 100),

              TextField(
                controller: weightController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.transparent,
                  labelText: "Weight(kg)",
                  hintText: "masuk betul ii",
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.greenAccent)
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.greenAccent),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.greenAccent, width: 2),
                  ),
                ),
              ),

              SizedBox(height: 60),

              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(150, 70),
                    backgroundColor: Colors.transparent,
                    shape: RoundedRectangleBorder( // Add this
                      borderRadius: BorderRadius.circular(10),
                      side: const BorderSide(
                        color: Colors.greenAccent,
                        width: 2,), // Adjust value as needed
                    ),
                  ),
                  onPressed: (){

                    double weight = double.parse(weightController.text);
                    showDialog(
                        context: context,
                        builder: (BuildContext context){
                          return PopUp(height, weight);
                        });

                  },
                  child: Text("Kira", style: TextStyle(color: Colors.greenAccent),)),
            ],
          ),
        ),
      ),
    );
  }
}
