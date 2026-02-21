// ignore_for_file: avoid_print

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:smk_product_app/config/env.dart';
import 'package:smk_product_app/data/dummy_products.dart';
import 'package:smk_product_app/models/product.dart';
import 'package:uuid/uuid.dart';
import 'package:http/http.dart' as http;

class ProductProvider extends ChangeNotifier {
  // Sumber data utama (Dummy data untuk ilustrasi)
  List<Products> allProducts = [];
  // final _uuid = Uuid();

  String _query = '';
  String get query => _query;
  // String newId() => _uuid.v4();

  List<Products> get products {
    if (_query.isEmpty) {
      return allProducts;
    } else {
      return allProducts
          .where(
            (product) =>
                product.name.toLowerCase().contains(_query.toLowerCase()) ||
                (product.description != null &&
                    product.description!.toLowerCase().contains(
                      _query.toLowerCase(),
                    )),
          )
          .toList();
    }
  }

  Future<void> getProducts() async {
    try {
      final response = await http.get(Uri.parse('${Env.baseUrl}/products'));
      if (response.statusCode == 200) {
        final List<Products> loadedProducts = productFromJson(
          response.body,
        ).toList();
        allProducts = loadedProducts;
        notifyListeners();
      } else {
        print('Error');
      }
    } catch (e) {
      print('Error');
    }
  }
  // Get, Add, Update, Delete

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  Products? getById(String id) {
    for (final product in products) {
      if (product.id.toString() == id) {
        return product;
      }
    }
    return null;
  }
  // https://i.ibb.co.com/0pP32pTY/Screenshot-2026-02-10-141525.png

  void addProduct(Products product) async {
    try {
      final storage = FlutterSecureStorage();
      final token = await storage.read(key: "token");
      print(token);
      final response = await http.post(
        Uri.parse('${Env.baseUrl}/products'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${token}',
        },
        body: jsonEncode(product.toJson()),
      );
      print(response.statusCode);
      print(response.body);
      if (response.statusCode == 201) {
        print('Yeeee, Berhasil!');
        allProducts.add(product);
      } else {
        print('Gagal Untuk Menambahkan');
      }
    } catch (e) {
      print('Gagal Lagii');
    }
  }

  void updateProduct(Products product) async {
    print(product);
    try {
      final storage = FlutterSecureStorage();
      final token = await storage.read(key: "token");
      for (final i in allProducts) {
        if (i.id == product.id) {
          final response = await http.put(
            Uri.parse('${Env.baseUrl}/products/${product.id}'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${token}',
            },
            body: jsonEncode(product.toJson()),
          );

          print(response.statusCode);
          print(response.body);
          if (response.statusCode == 200) {
            final index = allProducts.indexOf(i);
            allProducts[index] = product;
            notifyListeners();
            print('Berhasil Di Update');
          } else {
            print('Gagal Untuk MengUpdate');
          }
        }
      }
    } catch (e) {
      print('Error ${e}');
    }
  }

  void deleteProduct(String id) async {
    try {
      final storage = FlutterSecureStorage();
      final token = await storage.read(key: "token");
      final response = await http.delete(
        Uri.parse('${Env.baseUrl}/products/${id}'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${token}',
        },
      );
      print(id);
      print(response.statusCode);
      print(response.body);
      if (response.statusCode == 200) {
        print('Berhasil di Hapus');
        allProducts.removeWhere((p) => p.id.toString() == id);
        notifyListeners();
      } else {
        print("Gagal Untuk Menghapus");
      }
    } catch (e) {
      print('Error ${e}');
    }
  }
}
