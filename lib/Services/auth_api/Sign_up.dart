import 'dart:convert';
import 'package:flutter_application_1/Services/config.dart';
import 'package:http/http.dart' as http;
// Assurez-vous d'importer votre fichier Config

class SignupApi {
  static Future<Map<String, dynamic>> signup({
    required String name,
    required String prenom,
    required String email,
    required String password,
  }) async {
    final String url = '${Config.baseUrl}/auth/signup';
    final Map<String, String> signupData = {
      'name': name,
      'prenom': prenom,
      'email': email,
      'password': password,
    };

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode(signupData),
      ).timeout(
        const Duration(seconds: 30), // Timeout de 30 secondes
        onTimeout: () {
          throw Exception('Request timeout');
        },
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 201 || response.statusCode == 200) {
        final responseBody = json.decode(response.body);
        return {
          'success': true,
          'message': responseBody['message'] ?? 'User created successfully',
          'data': responseBody,
        };
      } else {
        // Gestion des erreurs HTTP
        String errorMessage = 'Signup failed';
        
        try {
          final errorResponse = json.decode(response.body);
          errorMessage = errorResponse['message'] ?? 
                        errorResponse['error'] ?? 
                        'Signup failed with status ${response.statusCode}';
        } catch (e) {
          // Si le JSON est invalide, utiliser le message par défaut
          errorMessage = 'Signup failed with status ${response.statusCode}';
        }
        
        return {
          'success': false,
          'message': errorMessage,
          'statusCode': response.statusCode,
        };
      }
    } on http.ClientException catch (e) {
      // Erreurs de réseau
      return {
        'success': false,
        'message': 'Network error: Please check your internet connection',
        'error': e.toString(),
      };
    } on FormatException catch (e) {
      // Erreurs de parsing JSON
      return {
        'success': false,
        'message': 'Invalid response format from server',
        'error': e.toString(),
      };
    } catch (e) {
      // Autres erreurs
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
        'error': e.toString(),
      };
    }
  }
}