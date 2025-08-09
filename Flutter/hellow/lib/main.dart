import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 37, 134, 61),
          brightness: Brightness.dark,
        ),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My App')),
      body: Container(
        child: Stack(
          children: [
            Image.asset(
              'assets/images/image.png',
              fit: BoxFit.cover,
              height: 300,
            ),
            SizedBox(height: 300, child: Center(child: Text("Hello"))),
            ListTile(
              title: Text("Hello world"),
              leading: Icon(Icons.home),
              tileColor: Colors.amber,
              textColor: Colors.black,
              iconColor: Colors.black54,
              trailing: Text("Undo"),
              onTap: () {
                print("Hello");
              },
              onLongPress: () {
                print("Long press");
              },
            ),
          ],
        ),
      ),
      // body: Wrap(
      //   children: [
      //     Text("jkhcaskjgujygsduygWJKHDIU"),
      //     Text(
      //       "lamojhnbhjtd tgydta nhdtjjbqwn hdtytyqtwhgbhg jfgjhghdsvbyjrta werghjdvhafgya3gj  tyadgh hfghjtrykda hv ytyurt3 ",
      //     ),
      //     Text("jkhcaskjgujygsduygWJKHDIU"),
      //     Text(
      //       "lamojhnbhjtd tgydta nhdtjjbqwn hdtytyqtwhgbhg jfgjhghdsvbyjrta werghjdvhafgya3gj  tyadgh hfghjtrykda hv ytyurt3 ",
      //     ),
      //     Text("jkhcaskjgujygsduygWJKHDIU"),
      //     Text(
      //       "lamojhnbhjtd tgydta nhdtjjbqwn hdtytyqtwhgbhg jfgjhghdsvbyjrta werghjdvhafgya3gj  tyadgh hfghjtrykda hv ytyurt3 ",
      //     ),
      //   ],
      // ),
    );
  }
}
