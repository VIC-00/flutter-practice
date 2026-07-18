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
      home: SafeArea(
        child: Scaffold(
          appBar: AppBar(title: Text("Flutter App"), centerTitle: true),
        
          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                
                
                UserAccountsDrawerHeader(
                decoration: BoxDecoration(border: Border.all(style: BorderStyle.solid), color: Colors.teal,borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30))),
                
                  accountName: Text("John Doe"),
                  accountEmail: Text("jhmmd"),
                  currentAccountPicture: CircleAvatar(
                    radius: 60,
                    backgroundImage: AssetImage("assets/images/bg.jpg"),
                  ),
                ),
        
                ListTile(
                  leading: Icon(Icons.abc),
                  onTap: () {
                    print("icon1");
                  },
                  title: Text("data"),
                ),
                ListTile(
                  title: Text("settings"),
                  onTap: () {
                    print("settings page");
                  },
                  leading: Icon(Icons.settings),
                ),
              ],
            ),
          ),
        
          bottomNavigationBar: NavigationBar(
            destinations: [
              NavigationDestination(icon: Icon(Icons.home), label: "Home"),
              NavigationDestination(icon: Icon(Icons.person), label: "Profile"),
              NavigationDestination(
                icon: Icon(Icons.settings),
                label: "Settings",
              ),
            ],
            selectedIndex: 1,
            onDestinationSelected: (int value) {},
          ),
        
          floatingActionButton: Container(
            color: Colors.amber,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 16.0,
              children: [
                FloatingActionButton.extended(
                  onPressed: () {},
                  icon: Icon(Icons.add),
                  label: Text("Home"),
                ),
        
                FloatingActionButton.extended(
                  onPressed: () {},
                  elevation: 10,
                  icon: Icon(Icons.add),
                  label: Text("Home"),
                ),
        
                FloatingActionButton.extended(
                  onPressed: () {},
                  icon: Icon(Icons.add),
                  label: Text("Home"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
