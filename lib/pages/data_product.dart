import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:smk_product_app/providers/product_provider.dart';
import 'package:smk_product_app/routes/app_routes.dart';
import 'package:smk_product_app/widgets/price_text.dart';

class DataProductPage extends StatefulWidget {
  const DataProductPage({super.key});

  @override
  State<DataProductPage> createState() => _DataProductPageState();
}

class _DataProductPageState extends State<DataProductPage> {
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final filtered = context.watch<ProductProvider>().products;
    return Scaffold(
      appBar: AppBar(title: Text('Data Product Page')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                labelText: 'Search Products',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) =>
                  context.read<ProductProvider>().setQuery(value),
            ),
            SizedBox(height: 16.0),
            filtered.isEmpty
                ? Center(
                    child: Text(
                      'No products found',
                      style: TextStyle(fontSize: 18.0),
                    ),
                  )
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text('Image')),
                        DataColumn(label: Text('Category')),
                        DataColumn(label: Text('Rating')),
                        DataColumn(label: Text('Price')),
                        DataColumn(label: Text('Actions')),
                      ],
                      rows: filtered
                          .map(
                            (product) => DataRow(
                              key: ValueKey(product.id), // 
                              cells: [
                                DataCell(Text(product.name)),
                                DataCell(Text(product.category)),
                                DataCell(Text(product.rating.toString())),
                                DataCell(PriceText(price: product.price)),
                                DataCell(
                                  Row(
                                    children: [
                                      IconButton(
                                        icon: Icon(
                                          Icons.edit,
                                          color: Colors.blue,
                                        ),
                                        onPressed: () {
                                          context.goNamed(
                                            'edit',
                                            pathParameters: {'id': product.id.toString()},
                                          );
                                        },
                                      ),
                                      IconButton(
                                        icon: Icon(
                                          Icons.delete,
                                          color: Colors.red,
                                        ),
                                        onPressed: () {
                                          print('Id Anda adalah ${product.id}');
                                          context.read<ProductProvider>().deleteProduct(product.id.toString());
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                          .toList(),
                    ),
                  ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.pushNamed(AppRoutes.addProduct);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
