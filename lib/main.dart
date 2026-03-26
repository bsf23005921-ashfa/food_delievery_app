import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> foods = [
    {
      "name": "Burger",
      "price": "Rs. 500",
      "image": "https://via.placeholder.com/150"
    },
    {
      "name": "Pizza",
      "price": "Rs. 1200",
      "image": "https://via.placeholder.com/150"
    },
    {
      "name": "Fries",
      "price": "Rs. 300",
      "image": "https://via.placeholder.com/150"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Food App"),
        backgroundColor: Colors.orange,
        actions: [
          Icon(Icons.search),
          SizedBox(width: 10),
        ],
      ),

      body: Column(
        children: [

          // 🔍 Search Bar
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search food...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),

          // 🗂️ Categories
          Container(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                categoryItem("Burger"),
                categoryItem("Pizza"),
                categoryItem("Drinks"),
                categoryItem("Desserts"),
              ],
            ),
          ),

          // 🍔 Food List
          Expanded(
            child: ListView.builder(
              itemCount: foods.length,
              itemBuilder: (context, index) {
                return foodCard(
                  foods[index]["name"]!,
                  foods[index]["price"]!,
                  foods[index]["image"]!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // 📌 Category Widget
  Widget categoryItem(String title) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8),
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.circular(20),
      ),
      alignment: Alignment.center,
      child: Text(
        title,
        style: TextStyle(color: Colors.white),
      ),
    );
  }

  // 📌 Food Card Widget
  Widget foodCard(String name, String price, String image) {
    return Card(
      margin: EdgeInsets.all(10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      elevation: 5,
      child: ListTile(
        leading: Image.network(image),
        title: Text(name),
        subtitle: Text(price),
        trailing: ElevatedButton(
          onPressed: () {},
          child: Text("Add"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
          ),
        ),
      ),
    );
  }
}