import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_app/main_app.dart';
import 'package:responsive_app/state/cart_sate.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create: (BuildContext context) => CartProvider(),
  child: const MainApp()));
}

