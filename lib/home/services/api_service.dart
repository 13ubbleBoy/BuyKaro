import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';


class ApiService {
  static const String baseURL = "https://api.escuelajs.co/api/v1";

  static Future<List<ProductModel>> fetchProducts() async {
    final response = await http.get(
      Uri.parse("https://api.escuelajs.co/api/v1/products"),
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);

      return data.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load products");
    }
  }
}