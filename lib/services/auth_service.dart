import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class AuthService {
  static const String baseUrl = 'https://api.iway.com'; // Mock API URL
  static const String apiVersion = '/v1';

  Future<String?> _getAuthToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  Future<Map<String, dynamic>> login(
    String email,
    String password,
    UserType userType,
  ) async {
    try {
      // Mock API call - in real app, this would be an HTTP request
      await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

      // Mock response based on user type
      final mockUser = User(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        name: 'John Doe',
        email: email,
        phone: '+1234567890',
        userType: userType,
        createdAt: DateTime.now(),
        isPrimeMember: userType == UserType.b2c,
        coins: userType == UserType.b2c ? 100 : 0,
        walletBalance: userType == UserType.b2b ? 1000.0 : 0.0,
      );

      final mockToken = 'mock_token_${DateTime.now().millisecondsSinceEpoch}';

      return {
        'user': mockUser,
        'token': mockToken,
      };
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required UserType userType,
  }) async {
    try {
      // Mock API call
      await Future.delayed(const Duration(seconds: 1));

      final mockUser = User(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        name: name,
        email: email,
        phone: phone,
        userType: userType,
        createdAt: DateTime.now(),
        isPrimeMember: false,
        coins: userType == UserType.b2c ? 50 : 0,
        walletBalance: userType == UserType.b2b ? 500.0 : 0.0,
      );

      final mockToken = 'mock_token_${DateTime.now().millisecondsSinceEpoch}';

      return {
        'user': mockUser,
        'token': mockToken,
      };
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  Future<User> getCurrentUser() async {
    try {
      final token = await _getAuthToken();
      if (token == null) {
        throw Exception('No auth token found');
      }

      // Mock API call
      await Future.delayed(const Duration(milliseconds: 500));

      // Return mock user data
      return User(
        id: 'user_123',
        name: 'John Doe',
        email: 'john@example.com',
        phone: '+1234567890',
        userType: UserType.b2c,
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        isPrimeMember: true,
        coins: 150,
        walletBalance: 0.0,
      );
    } catch (e) {
      throw Exception('Failed to get current user: $e');
    }
  }

  Future<void> forgotPassword(String email) async {
    try {
      // Mock API call
      await Future.delayed(const Duration(seconds: 1));
      
      // In real app, this would send a password reset email
      print('Password reset email sent to: $email');
    } catch (e) {
      throw Exception('Failed to send password reset email: $e');
    }
  }

  Future<void> logout() async {
    try {
      final token = await _getAuthToken();
      if (token != null) {
        // Mock API call to invalidate token
        await Future.delayed(const Duration(milliseconds: 500));
      }
    } catch (e) {
      // Ignore logout errors
      print('Logout error: $e');
    }
  }

  Future<User> updateProfile({
    required String userId,
    String? name,
    String? phone,
    String? profileImage,
  }) async {
    try {
      // Mock API call
      await Future.delayed(const Duration(seconds: 1));

      // Get current user and update fields
      final currentUser = await getCurrentUser();
      
      return currentUser.copyWith(
        name: name ?? currentUser.name,
        phone: phone ?? currentUser.phone,
        profileImage: profileImage ?? currentUser.profileImage,
      );
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }

  Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      // Mock API call
      await Future.delayed(const Duration(seconds: 1));
      
      // In real app, this would validate current password and update
      return true;
    } catch (e) {
      throw Exception('Failed to change password: $e');
    }
  }

  Future<bool> deleteAccount() async {
    try {
      // Mock API call
      await Future.delayed(const Duration(seconds: 1));
      
      // Clear local data
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      
      return true;
    } catch (e) {
      throw Exception('Failed to delete account: $e');
    }
  }
}