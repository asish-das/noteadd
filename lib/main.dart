import 'package:app/home_page.dart';
import 'package:app/login.dart';
import 'package:app/withprovider/notepad_logic.dart';
import 'package:app/withprovider/upload.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp( ChangeNotifierProvider(create: (_) =>Add(), child:MaterialApp(

        debugShowCheckedModeBanner: false,

        home: datapage(),

      ),));

}

/*class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: datapage(),
    );
  }
}*/

