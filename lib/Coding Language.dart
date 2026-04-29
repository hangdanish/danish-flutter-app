import 'package:flutter/material.dart';
import 'package:untitled1/profile.dart';

class code extends StatefulWidget {
  const code({super.key});

  @override
  State<code> createState() => _codeState();
}

class _codeState extends State<code> {

  final List<Map<String, dynamic>> code =

  [
    {
      "id": "21",
      "name": "Python Simplicity",
      "description": "Easy-to-learn language popular for AI, data science, automation, and scripting.",
      "functions": ["Data Analysis", "AI & ML", "Automation", "Web Development"],
      "rate": "7.5/10"
    },
    {
      "id": "22",
      "name": "Java Power",
      "description": "Object-oriented language widely used for enterprise, Android, and large-scale applications.",
      "functions": ["OOP", "JVM", "Multithreading", "Spring Framework"],
      "rate": "2/10"
    },
    {
      "id": "23",
      "name": "HTML Structure",
      "description": "Markup language used to structure and display content on the web.",
      "functions": ["Web Pages", "Forms", "Semantic Tags", "Multimedia"],
      "rate": "7/10"
    },
    {
      "id": "24",
      "name": "C++ Core",
      "description": "High-performance programming language used for system software, games, and embedded systems.",
      "functions": ["OOP", "Pointers", "STL", "Memory Management"],
      "rate": "5/10"
    },
    {
      "id": "25",
      "name": "PHP Backend",
      "description": "Server-side scripting language commonly used for dynamic websites and APIs.",
      "functions": ["Server Logic", "Databases", "Forms Handling", "APIs"],
      "rate": "6/10"
    }
  ];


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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 45),
          child: Column(
            children: [

              SizedBox(height: 50),

              Text("various of coding Language", style: TextStyle(fontSize: 18)),

              SizedBox(height: 40),

              Expanded(child: ListView.builder(
                  itemCount: code.length,
                  itemBuilder: (context, index){
                    final c = code [index];

                    return GestureDetector(
                      onTap: (){},
                      child: Card(
                        margin: const EdgeInsets.symmetric(vertical: 15),
                          color: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12), // optional rounded corners
                          side: const BorderSide(
                            color: Colors.greenAccent,
                            width: 2,
                          ),
                        ),
                          child: ListTile(
                            leading:Image.asset("assets/images/${c["id"]}.png"),
                            title: Text("${c["name"]}", style: TextStyle(color: Colors.greenAccent)),
                            subtitle: Text("${c["description"]}", style: TextStyle(color: Colors.greenAccent)),
                            trailing: Text("${c["rate"]}", style: TextStyle(color: Colors.greenAccent)),
                          ),

                      ),
                    );
                  })),

              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
