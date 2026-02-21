import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smk_product_app/models/product.dart';
import 'package:smk_product_app/providers/product_provider.dart';

class FormProductPage extends StatefulWidget {
  String? productId;
  FormProductPage({this.productId});

  @override
  State<FormProductPage> createState() => _FormProductPageState();
}

class _FormProductPageState extends State<FormProductPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController imageUrlController = TextEditingController();
  TextEditingController ratingController = TextEditingController();

  bool get isEditMode =>
      widget.productId !=
      null; // Bakal true jika Widget Id tidak sama dengan null/kosong
  initState() {
    super.initState();
    if (isEditMode) {
      final product = context.read<ProductProvider>().getById(widget.productId!);
      if (product != null) {
        nameController.text = product.name;
        priceController.text = product.price.toString();
        descriptionController.text = product.description.toString();
        categoryController.text = product.category;
        imageUrlController.text = product.imageUrl;
        ratingController.text = product.rating.toString();
      }
    }
  }

saveProduct() {
    final provider = context.read<ProductProvider>();

    final newProduct = Products(
      id: isEditMode ? int.parse(widget.productId!) : 0,
      name: nameController.text,
      price: int.parse(priceController.text),
      description: descriptionController.text,
      category: categoryController.text,
      imageUrl: imageUrlController.text,
      rating: double.parse(ratingController.text),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    if (isEditMode) {
      provider.updateProduct(newProduct);
    } else {
      provider.addProduct(newProduct);
    }
    
    Navigator.pop(context);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form Product Page')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Product Name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: priceController,
              decoration: InputDecoration(
                labelText: 'Price',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 10),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            SizedBox(height: 10),
            TextField(
              controller: categoryController,
              decoration: InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: imageUrlController,
              decoration: InputDecoration(
                labelText: 'Image URL',
                border: OutlineInputBorder(),
              ),
            ),
            Image.network(
              imageUrlController.text,
              width: 100,
              height: 100,
              webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
              errorBuilder: (context, error, stackTrace) {
                return Text('Invalid Image URL');
              },
            ),
            SizedBox(height: 10),
            TextField(
              controller: ratingController,
              decoration: InputDecoration(
                labelText: 'Rating',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => saveProduct(),
              child: Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
