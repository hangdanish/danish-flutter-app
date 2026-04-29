import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled1/depan.dart';
import 'package:untitled1/profile.dart';

class signin extends StatefulWidget {
  const signin({super.key});

  @override
  State<signin> createState() => _signinState();
}

class _signinState extends State<signin> {

  bool _dialogShown = false;

  final _formkey = GlobalKey <FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final auth = FirebaseAuth.instance;

  Future<void> signup() async {

    String email = emailController.text.trim();
    String pass = passController.text.trim();

    if (email.isEmpty || pass.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Email and Password is Empty")));
      return;
    }

    if (!email.contains("@")){
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Enter a valid Email Address")));
      return;
    }

    if (pass.length <6){
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Password must be atleast 6 characters")));
      return;
    }

    //send to firebase
    try{
      final userCredential = await auth.createUserWithEmailAndPassword(
          email: emailController.text,
          password: passController.text
      );

      final user = userCredential.user;

      if(user == null){
        throw Exception("Registration Failed");
      }

      //if success
      Navigator.push(context, MaterialPageRoute(builder: (context)=>depan()));

    }catch(e){
      print("Error: ${e}");
    }

  }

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

                SizedBox(height: 50),

                Text("Sign Up",style: TextStyle(fontSize: 30)),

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

                  onPressed: signup,

                  // onPressed: () {
                  //
                  //   if (_formkey.currentState!.validate()) {
                  //     String e = emailController.text;
                  //     String w = passController.text;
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
                  //                 Text("Password: $w"),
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
                  //                     MaterialPageRoute(builder: (context) => profile()),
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
                  //         MaterialPageRoute(builder: (context) => profile()),
                  //       );
                  //     }
                  //   }
                  // },
                  child: const Text("Submit",style: TextStyle(color: Colors.greenAccent, fontSize: 17)),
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
