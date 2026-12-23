import 'dart:convert';
import 'package:aieque/DatabaseHelper.dart';
import 'package:aieque/user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';

// ======================== SPLASH CONTROLLER ========================
class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // This gives the splash screen some time to be visible
    await Future.delayed(const Duration(seconds: 3));

    final authController = Get.find<AuthController>();

    if (authController.currentUser.value != null) {
      Get.offAllNamed('/home');
    } else {
      Get.offAllNamed('/login');
    }
  }
}


// ======================== AUTH CONTROLLER ========================
class AuthController extends GetxController {
  var isLoading = false.obs;
  final DatabaseHelper _dbHelper = DatabaseHelper();
  final Rx<User?> currentUser = Rx<User?>(null);
  final RxString appVersion = "".obs;

  @override
  void onInit() {
    super.onInit();
    loadCurrentUser();
    loadAppVersion();
  }

  Future<void> loadCurrentUser() async {
    currentUser.value = await _dbHelper.getUser();
  }

  Future<void> loadAppVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    appVersion.value = packageInfo.version;
  }

  Future<void> signup({
    required String fullName,
    required String companyName,
    required String email,
    required String mobile,
    required String password,
  }) async {
    isLoading(true);
    final url = Uri.parse("http://68.183.92.8:3699/api/customer/signup");

    final body = {
      "full_name": fullName,
      "company_name": companyName,
      "email": email,
      "mobile": mobile,
      "password": password,
    };

    try {
      final response = await http.post(url, body: json.encode(body), headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      });

      final responseData = json.decode(response.body);

      isLoading(false);
      if (response.statusCode == 201) {
        Get.offAllNamed('/login');
        Get.snackbar("Success", responseData['message'] ?? "Signup Successful", backgroundColor: Colors.green, colorText: Colors.white);
      } else {
        Get.snackbar("Error", responseData['message'] ?? "An error occurred", backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e) {
      isLoading(false);
      print(e.toString());
      Get.snackbar("Error", "An error occurred. Please check the API endpoint and network connection.", backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  Future<void> login({required String email, required String password}) async {
    isLoading(true);
    final url = Uri.parse("http://68.183.92.8:3699/api/customer/login");

    final body = {"email": email, "password": password};

    try {
      final response = await http.post(url, body: json.encode(body), headers: {"Content-Type": "application/json"});

      final responseData = json.decode(response.body);

      isLoading(false);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final userData = responseData['data'];
        final userToSave = {
          'id': userData['id'],
          'full_name': userData['full_name'],
          'company_name': userData['company_name'],
          'email': userData['email'],
        };
        await _dbHelper.saveUser(userToSave);
        currentUser.value = User.fromMap(userToSave);
        Get.offAllNamed('/home');
        Get.snackbar("Success", responseData['message'] ?? "Login Successful", backgroundColor: Colors.green, colorText: Colors.white);
      } else {
        Get.snackbar("Error", responseData['message'] ?? "Login Failed", backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e) {
      isLoading(false);
      print(e.toString());
      Get.snackbar("Error", "An error occurred. Please check the API endpoint and network connection.", backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  Future<void> logout() async {
    await _dbHelper.deleteUser();
    currentUser.value = null;
    Get.offAllNamed('/login');
  }
}

// ======================== DASHBOARD CONTROLLER ========================
class DashboardController extends GetxController {
  var isLoading = true.obs;
  var dashboardData = {}.obs;
  var trademarks = <dynamic>[].obs;
  var countrySummary = <dynamic>[].obs;
  var searchQuery = ''.obs;

  // Computed property for filtered trademarks
  List<dynamic> get filteredTrademarks {
    if (searchQuery.value.isEmpty) {
      return trademarks;
    } else {
      return trademarks.where((trademark) {
        final query = searchQuery.value.toLowerCase();
        return trademark['name'].toLowerCase().contains(query) ||
               trademark['class_number'].toLowerCase().contains(query) ||
               trademark['country'].toLowerCase().contains(query) ||
               trademark['status'].toLowerCase().contains(query);
      }).toList();
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchAllData();
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  Future<void> fetchAllData() async {
    try {
      isLoading(true);
      await Future.wait([
        fetchDashboardData(),
        fetchTrademarkPortfolio(),
        fetchCountrySummary(),
      ]);
    } catch (e) {
      print("Error fetching data: $e");
    } finally {
      isLoading(false);
    }
  }

  Future<void> fetchDashboardData() async {
    try {
      final response = await http.get(Uri.parse("http://68.183.92.8:3699/api/trademark/dashboard"));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          dashboardData(data['data']['summary']);
        }
      } else {
        print("Server error (dashboard): ${response.statusCode}");
      }
    } catch (e) {
      print("Network error (dashboard): $e");
      rethrow;
    }
  }

  Future<void> fetchTrademarkPortfolio() async {
     try {
      final response = await http.get(Uri.parse("http://68.183.92.8:3699/api/trademark/portfolio"));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          trademarks(data['data']['trademarks']);
        }
      } else {
        print("Server error (portfolio): ${response.statusCode}");
      }
    } catch (e) {
      print("Network error (portfolio): $e");
      rethrow;
    }
  }

  Future<void> fetchCountrySummary() async {
    try {
      final response = await http.get(Uri.parse("http://68.183.92.8:3699/api/trademark/country-summary"));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          countrySummary(data['data']);
        }
      } else {
        print("Server error (country-summary): ${response.statusCode}");
      }
    } catch (e) {
      print("Network error (country-summary): $e");
      rethrow;
    }
  }
}
