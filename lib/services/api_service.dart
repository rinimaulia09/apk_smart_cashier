import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://localhost:8000/api';
  
  // Categories endpoints
  static Future<List<dynamic>> getCategories() async {
    final response = await http.get(Uri.parse('$baseUrl/categories'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['data'] as List;
    } else {
      throw Exception('Failed to load categories');
    }
  }
  
  static Future<dynamic> getCategory(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/categories/$id'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['data'];
    } else {
      throw Exception('Failed to load category');
    }
  }
  
  // Products endpoints
  static Future<List<dynamic>> getProducts() async {
    final response = await http.get(Uri.parse('$baseUrl/products'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['data'] as List;
    } else {
      throw Exception('Failed to load products');
    }
  }
  
  static Future<dynamic> getProduct(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/products/$id'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['data'];
    } else {
      throw Exception('Failed to load product');
    }
  }
  
  // Customers endpoints
  static Future<List<dynamic>> getCustomers() async {
    final response = await http.get(Uri.parse('$baseUrl/customers'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['data'] as List;
    } else {
      throw Exception('Failed to load customers');
    }
  }
  
  // Transactions endpoints
  static Future<List<dynamic>> getTransactions() async {
    final response = await http.get(Uri.parse('$baseUrl/transactions'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['data'] as List;
    } else {
      throw Exception('Failed to load transactions');
    }
  }
  
  // Promos endpoints
  static Future<List<dynamic>> getPromos() async {
    final response = await http.get(Uri.parse('$baseUrl/promos'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['data'] as List;
    } else {
      throw Exception('Failed to load promos');
    }
  }
  
  // AI Recommendations endpoints
  static Future<List<dynamic>> getCustomerRecommendations(int customerId) async {
    final response = await http.get(Uri.parse('$baseUrl/recommendations/customer/$customerId'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['data'] as List;
    } else {
      throw Exception('Failed to load recommendations');
    }
  }
  
  static Future<List<dynamic>> getProductRecommendations(int productId) async {
    final response = await http.get(Uri.parse('$baseUrl/recommendations/product/$productId'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['data'] as List;
    } else {
      throw Exception('Failed to load recommendations');
    }
  }
  
  static Future<List<dynamic>> getHighMarginRecommendations() async {
    final response = await http.get(Uri.parse('$baseUrl/recommendations/high-margin'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['data'] as List;
    } else {
      throw Exception('Failed to load recommendations');
    }
  }
}