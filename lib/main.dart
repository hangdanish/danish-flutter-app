import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled1/calculator.dart';
import 'package:untitled1/control.dart';
import 'package:untitled1/dashboard.dart';
import 'package:untitled1/depan.dart';
import 'package:untitled1/dua.dart';
import 'package:untitled1/firebase_options.dart';
import 'package:untitled1/home.dart';
import 'package:untitled1/last_dashboard.dart';
import 'package:untitled1/profile.dart';
import 'package:untitled1/satu.dart';
import 'package:untitled1/signin.dart';
import 'package:untitled1/slide.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform 
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFF242424),


        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        textTheme: GoogleFonts.montserratTextTheme(Theme.of(context).textTheme.apply(
          bodyColor: Colors.greenAccent, 
          displayColor: Colors.greenAccent,
        )),
        useMaterial3: true,
      ),
      // home: const depan(),
      initialRoute: "/",

      routes: {
        "/" : (context)=>satu(),
        "/signin" : (context) => signin(),
        "/depan" : (context) => depan(),
        "/profile" : (context) => profile(),
      },
    );
  }
}


