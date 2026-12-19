import 'package:ecocycle_company/features/add_product/controller/add_product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Screen for adding a new product.
class AddProductView extends GetView<AddProductController> {
  const AddProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Product')),
      body: const Center(child: Text('Add Product Screen')),
    );
  }
}
