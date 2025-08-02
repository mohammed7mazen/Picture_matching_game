import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: true),
      home: play(),
    );
  }
}

class play extends StatefulWidget {
  const play({super.key});

  @override
  State<play> createState() => _playState();
}

class _playState extends State<play> {
  int imagge = 8;
  int lmagge = 7;

  void addimage() {
    imagge = Random().nextInt(8) + 1;
    lmagge = Random().nextInt(8) + 1;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo,
      appBar: AppBar(
        title: Center(child: Text("تطابق الصور",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),)),
        backgroundColor: Colors.indigo[800],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            imagge==lmagge
            ?'لقد نجحت معنا'
            :"حاول مره اخرة",
            style: TextStyle(fontSize: 45, color: Colors.white),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      setState(() {
                       addimage();
                      });
                    },
                    child: Image.asset("assets/image-$imagge.png"),
                  ),
                ),
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      setState(() {
                        addimage();
                      });
                    },
                    child: Image.asset("assets/image-$lmagge.png"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
