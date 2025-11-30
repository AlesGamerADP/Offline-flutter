import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/producto_form_screen.dart';
import '../models/producto.dart';

class AppRoutes {
  static const String home = '/';
  static const String productoForm = '/producto-form';
  static const String productoDetail = '/producto-detail';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      home: (context) => const HomeScreen(),
      productoForm: (context) {
        final args = ModalRoute.of(context)?.settings.arguments;
        return ProductoFormScreen(producto: args is Producto ? args : null);
      },
    };
  }
}

