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
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
      ),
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
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Flutter"),
          centerTitle: true,
          // leading: Icon(Icons.login),
          // backgroundColor: Colors.teal,
          // actions: [Icon(Icons.search), Icon(Icons.logout_sharp)],
        ),
        drawer: Drawer(
          child: Builder(
            builder: (BuildContext context) {
              return Column(
                children: [
                  ListTile(
                    title: Text("Log out"),
                    trailing: Icon(Icons.logout),
                    onTap: () {
                      Navigator.pop(context); // Now context is valid
                    },
                  ),
                ],
              );
            },
          ),
        ),

        floatingActionButton: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FloatingActionButton(
              onPressed: () {
                print("Button is pressed");
              },
              child: Icon(Icons.add),
            ),
            SizedBox(height: 10.0),
            FloatingActionButton(
              onPressed: () {
                print("Button is pressed");
              },
              child: Icon(Icons.add),
            ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          destinations: [
            NavigationDestination(icon: Icon(Icons.home), label: "Home"),
            NavigationDestination(icon: Icon(Icons.search), label: "Search"),
            NavigationDestination(icon: Icon(Icons.person), label: "Profile"),
          ],
          onDestinationSelected: (int value) {
            setState(() {
              currentIndex = value;
            });
          },
          selectedIndex: currentIndex,
        ),
        body: currentIndex == 0
            ? Center(child: Text("Home page"))
            : currentIndex == 1
            ? Center(child: Text("Search page"))
            : Center(child: Text("Profile page")),
      ),
    );
  }
}
