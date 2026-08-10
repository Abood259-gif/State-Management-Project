import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_app/model/product_model.dart';
import 'package:responsive_app/state/cart_sate.dart';
import 'package:responsive_app/widgets/cartitem.dart';
import 'package:responsive_app/widgets/homeshell.dart';

class Cartscreen extends StatefulWidget {
  const Cartscreen({super.key});

  @override
  State<Cartscreen> createState() => _CartscreenState();
}

class _CartscreenState extends State<Cartscreen> {
  @override
  Widget build(BuildContext context) {
    print('Building CartScreen');
    return Scaffold(
      backgroundColor: const Color(0xFF212121),
      appBar: AppBar(
        backgroundColor: const Color(0xFF212121),
        title: const Text(
          'Cart',
          style: TextStyle(color: Colors.white, fontSize: 30),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF262626),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Consumer<CartProvider>(
                      builder: (BuildContext context, CartProvider state, Widget? child) {
                        return ListView.builder(
                          shrinkWrap:
                              true, // Allows the container height to grow with item count
                          physics:
                              const NeverScrollableScrollPhysics(), // Disables inner scrolling
                          itemCount: state.cartItems.length,
                          itemBuilder: (context, index) {
                            return Consumer<CartProvider>(
                              builder: (BuildContext context, state, Widget? child) {
                                return CartItemTile(
                                  isSelected:
                                      state.cartItems[index].isSelected,
                                  title: state.cartItems[index].product.name,
                                  price:
                                      '\$${state.cartItems[index].product.price.toStringAsFixed(2)}',
                                  quantity: state.cartItems[index].quantity,
                                  onIncrement: () =>
                                      state.increaseQuantity(index),
                                  onDecrement: () =>
                                      state.decreaseQuantity(index),
                                  onSelectedChanged: (bool? value) {
                                    state.toggleSelection(index);
                                  },
                                  image: state
                                      .cartItems[index]
                                      .product
                                      .image[0], // Assuming the first image is used
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 20),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: [
                          Text(
                            'Total:',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Consumer<CartProvider>(
                            builder: (context, state, child) => 
                             Text(
                              '\$${state.totalprice.toStringAsFixed(2)}',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
