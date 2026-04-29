import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled1/dua.dart';
import 'package:untitled1/profile.dart';
import 'package:untitled1/signin.dart';

class satu extends StatefulWidget {
  const satu({super.key});

  @override
  State<satu> createState() => _satuState();
}

class _satuState extends State<satu> {
  // bool _dialogShown = false;

  final _formkey = GlobalKey <FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController= TextEditingController();
  final auth = FirebaseAuth.instance;



  @override
  Widget build(BuildContext context) {
    return Scaffold(


      body: Center(
        child: Form(
          key: _formkey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Text("Login Page",style: TextStyle(fontSize: 30)),

                SizedBox(height: 25),

                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText:"Email",
                    border: OutlineInputBorder()
                  ),
                  validator: (value){
                    if(value == null || value.isEmpty)
                      return"kosong bre";
                    return null;
                  },
                ),

                SizedBox(height: 25),

                TextFormField(
                  controller: passController,
                  decoration: InputDecoration(
                      labelText:"Password",
                      border: OutlineInputBorder()
                  ),
                  validator: (value){
                    if(value == null || value.isEmpty)
                      return"kosong bre";
                    return null;
                  },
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

                  onPressed: () async {
                    // 1. Get the actual text values
                    String email = emailController.text.trim();
                    String pass = passController.text.trim();

                    // 2. Perform checks on the strings, NOT the controllers
                    if (email.isEmpty || pass.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Email and Password are Empty")));
                      return;
                    }

                    if (!email.contains("@")) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Enter a valid Email Address")));
                      return;
                    }

                    if (pass.length < 6) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Password must be at least 6 characters")));
                      return;
                    }

                    try {
                      // 3. Use the trimmed strings for Firebase
                      final userCredential = await auth.signInWithEmailAndPassword(
                          email: email,
                          password: pass
                      );

                      if (userCredential.user != null) {
                        // Use pushNamed since you defined routes in main.dart
                        Navigator.pushReplacementNamed(context, "/depan");
                      }
                    } catch (e) {
                      print("Error: $e");
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Login Failed: ${e.toString()}")),
                      );
                    }
                  },

                  // onPressed: () {
                  //   if (_formkey.currentState!.validate()) {
                  //     String e = emailController.text;
                  //     String p = passController.text;
                  //
                  //
                  //
                  //     if (!_dialogShown) {
                  //       showDialog(
                  //         context: context,
                  //         builder: (BuildContext context) {
                  //           return AlertDialog(
                  //             title: const Text("Confirm?"),
                  //             content: Column(
                  //               mainAxisSize: MainAxisSize.min, // important!
                  //               crossAxisAlignment: CrossAxisAlignment.start,
                  //               children: [
                  //                 Text("Email: $e"),
                  //                 Text("Password: $p")
                  //               ],
                  //             ),
                  //             actions: [
                  //               TextButton(
                  //                 onPressed: () {
                  //                   setState(() {
                  //                     _dialogShown = true;
                  //                   });
                  //
                  //                   Navigator.pop(context); // close dialog
                  //
                  //                   Navigator.push(
                  //                     context,
                  //                     MaterialPageRoute(builder: (context) => dua()),
                  //                   );
                  //                 },
                  //                 child: const Text("Yes"),
                  //               ),
                  //             ],
                  //           );
                  //         },
                  //       );
                  //     } else {
                  //       Navigator.push(
                  //         context,
                  //         MaterialPageRoute(builder: (context) => dua()),
                  //       );
                  //     }
                  //   }
                  // },
                  child: const Text("Submit", style: TextStyle(color: Colors.greenAccent),),
                ),

                SizedBox(height: 20),

                Center(
                  child: GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>signin()));
                    },
                    child: Text("Doesn't have an account? Click Sign up here", style: TextStyle(fontSize: 13),),),
                ),

                SizedBox(height: 30),



            ],
            ),
          ),
        ),
      ),
    );
  }
}

extension on TextEditingController {

  get length => null;

  get isEmpty => null;

  get contains => null;


}
