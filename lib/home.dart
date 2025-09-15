import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:untitled/cart.dart';

import 'cartModel.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    fetchProducts();
  }
  List<CartItem> cart = [];

  List<dynamic> products = [];
  bool isLoading = true;
  List<int> counters = [];

  void addToCart(dynamic product) {
    setState(() {
      final index = cart.indexWhere((item) => item.id == product["id"]);
      if (index >= 0) {
        cart[index].quantity++;
      } else {
        cart.add(CartItem(
          id: product["id"],
          title: product["title"],
          thumbnail: product["thumbnail"],
          price: (product["price"] as num).toDouble(),
        ));
      }
    });
  }








  Future<dynamic> fetchProducts() async {
    final url = "https://dummyjson.com/products";

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          products = data['products'];

          isLoading = false;
        });

        print(response.body);
        return data;
      } else {
        throw Exception("Failed with status code: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
        actions: [
          IconButton(onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context)=> Cart(cartItems: cart,)));
            }, icon: Icon(Icons.add_shopping_cart)),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return ListTile(
                  leading: Image.network(
                    product["thumbnail"],
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                  title: Text(product["title"]),
                  subtitle: Text("\$${product["price"]}"),
                  trailing: IconButton(onPressed: (){addToCart(product);}, icon: Icon(Icons.add_shopping_cart))
                );
              },
            ),
    );
  }
}
