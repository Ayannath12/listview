import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    var arrNames = ['karim', 'rahim', 'lahim', 'rahin','karim', 'rahim', 'lahim', 'rahin'];
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.orange, title: Text('Hello')),
      body: ListView.separated(
        itemBuilder: (context, index) {
          return Text(
            arrNames[index],
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w100),
          );
        },
        itemCount: arrNames.length,
        // itemExtent: 500,
        separatorBuilder: (context, index) {
          return Divider(height: 20,thickness: 2,);
        },
      ),

      // Center(
      //    child: ListView(
      //     scrollDirection: Axis.horizontal,
      //     reverse: true,
      //     children: [
      //       Padding(
      //         padding: const EdgeInsets.all(8.0),
      //         child: Text("ONE",style: TextStyle(fontSize: 21,fontWeight: FontWeight.w200),),
      //       ),
      //       Padding(
      //         padding: const EdgeInsets.all(8.0),
      //         child: Text("TOW",style: TextStyle(fontSize: 21,fontWeight: FontWeight.w200),),
      //       ),
      //       Padding(
      //         padding: const EdgeInsets.all(8.0),
      //         child: Text("THREE",style: TextStyle(fontSize: 21,fontWeight: FontWeight.w200),),
      //       ),
      //       Padding(
      //         padding: const EdgeInsets.all(8.0),
      //         child: Text("FOUR",style: TextStyle(fontSize: 21,fontWeight: FontWeight.w200),),
      //       ),
      //       Padding(
      //         padding: const EdgeInsets.all(8.0),
      //         child: Text("FIVE",style: TextStyle(fontSize: 21,fontWeight: FontWeight.w200),),
      //       ),
      //     ],
      //    ),
      //  ),
    );
  }
}
