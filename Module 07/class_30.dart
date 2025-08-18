import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.green),
      darkTheme: ThemeData(primarySwatch: Colors.brown),
      debugShowCheckedModeBanner: false,
      home: HomeActivity(),
    );
  }
}

class HomeActivity extends StatelessWidget {
  HomeActivity({super.key});

  // Explicitly declaring the type for the list.
  List<Map<String, String>> MyItems = [
    {"img": "https://user-images.githubusercontent.com/55774240/151201813-4c0426f2-af8c-439b-964f-1e4ce6d28d3d.png", "title": "Anan"},
    {"img": "https://user-images.githubusercontent.com/55774240/151201813-4c0426f2-af8c-439b-964f-1e4ce6d28d3d.png", "title": "Miad"},
    {"img": "https://user-images.githubusercontent.com/55774240/151201813-4c0426f2-af8c-439b-964f-1e4ce6d28d3d.png", "title": "Masum"},
    {"img": "https://user-images.githubusercontent.com/55774240/151201813-4c0426f2-af8c-439b-964f-1e4ce6d28d3d.png", "title": "Miraj"},
    {"img": "https://user-images.githubusercontent.com/55774240/151201813-4c0426f2-af8c-439b-964f-1e4ce6d28d3d.png", "title": "Meheraj"}
  ];

  // Updated method signature with proper typing for the message parameter
  MySnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // Button style with the existing customization
  ButtonStyle get buttonStyle => ElevatedButton.styleFrom(
    padding: const EdgeInsets.all(20),
    backgroundColor: Colors.greenAccent,
    foregroundColor: Colors.black,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),
  );

  // Method to reduce code duplication for both drawer and endDrawer
  Widget buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            child: UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Colors.green),
              accountName: const Text(
                "Ariful Islam Masum",
                style: TextStyle(color: Colors.black),
              ),
              accountEmail: const Text("arifulislam97@gmail.com"),
              currentAccountPicture: const CircleAvatar(
                radius: 80,
                backgroundImage: NetworkImage(
                  "https://i.pinimg.com/736x/9d/84/09/9d8409f31712045b9741288acef0059e.jpg",
                ),
              ),
            ),
          ),
          ListTile(
            title: const Text("Home"),
            leading: const Icon(Icons.home),
            onTap: () {
              MySnackBar(context, "Home Button");
            },
          ),
          ListTile(
            leading: const Icon(Icons.message),
            title: const Text("Contact"),
            onTap: () {
              MySnackBar(context, "Contact button");
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Profile"),
            onTap: () {
              MySnackBar(context, "Profile button");
            },
          ),
          ListTile(
            leading: const Icon(Icons.email),
            title: const Text("Email"),
            onTap: () {
              MySnackBar(context, "Email button");
            },
          ),
          ListTile(
            leading: const Icon(Icons.phone_android),
            title: const Text("Phone"),
            onTap: () {
              MySnackBar(context, "Phone button");
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Inventory Management"),
        titleSpacing: 0,
        toolbarHeight: 60,
        elevation: 24,
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            onPressed: () {
              MySnackBar(context, "Comment");
            },
            icon: const Icon(Icons.access_alarm),
          ),
          IconButton(
            onPressed: () {
              MySnackBar(context, "Search");
            },
            icon: const Icon(Icons.accessible),
          ),
          IconButton(
            onPressed: () {
              MySnackBar(context, "Ariful");
            },
            icon: const Icon(Icons.ac_unit),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        elevation: 10,
        backgroundColor: Colors.green,
        onPressed: () {
          MySnackBar(context, "I am floating action button");
        },
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: "Contact"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
        onTap: (int index) {
          if (index == 0) {
            MySnackBar(context, "I am a home button");
          }
          if (index == 1) {
            MySnackBar(context, "I am a message button");
          }
          if (index == 2) {
            MySnackBar(context, "I am a profile button");
          }
        },
      ),
      drawer: buildDrawer(context),
      endDrawer: buildDrawer(context),
      body: ListView.builder(
        itemCount: MyItems.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              final title = MyItems[index]['title'];
              if (title != null) {
                MySnackBar(context, title);
              }
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
              width: double.infinity,
              height: 200,
              child: Image.network(MyItems[index]['img']!, fit: BoxFit.fill),
            ),
          );
        },
      ),
    );
  }
}
