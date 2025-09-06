import 'dart:convert';
import 'package:flutter_application_1/Services/config.dart';
import 'package:flutter_application_1/Services/token.dart';
import 'package:http/http.dart' as http;
// Assurez-vous d'importer votre fichier Config et la fonction saveToken

class LoginApi {
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final String url = '${Config.baseUrl}/auth/login';
    final Map<String, String> loginData = {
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
        body: json.encode(loginData),
      ).timeout(
        const Duration(seconds: 30), // Timeout de 30 secondes
        onTimeout: () {
          throw Exception('Request timeout');
        },
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        try {
          final responseData = json.decode(response.body);
          
          // Vérifiez si la réponse contient les données de succès
          bool isSuccessful = false;
          
          // Vérification du statusCode dans le body (si présent)
          if (responseData.containsKey('statusCode')) {
            isSuccessful = responseData['statusCode'] >= 200 && responseData['statusCode'] < 300;
          } else {
            // Si pas de statusCode dans le body, utiliser le statusCode HTTP
            isSuccessful = true;
          }
          
          if (isSuccessful) {
            // Sauvegarder le token d'accès si présent
            if (responseData.containsKey('accessToken') && responseData['accessToken'] != null) {
              try {
                await saveToken(responseData['accessToken']);
              } catch (tokenError) {
                print('Error saving token: $tokenError');
                return {
                  'success': false,
                  'message': 'Login successful but failed to save token',
                  'error': tokenError.toString(),
                };
              }
            }
            
            return {
              'success': true,
              'message': responseData['message'] ?? 'Login successful',
              'data': responseData,
            };
          } else {
            // Échec selon le statusCode dans le body
            return {
              'success': false,
              'message': responseData['message'] ?? 'Login failed',
              'statusCode': responseData['statusCode'],
            };
          }
        } catch (jsonError) {
          // Erreur de parsing JSON
          return {
            'success': false,
            'message': 'Invalid response format from server',
            'error': jsonError.toString(),
          };
        }
      } else {
        // Gestion des erreurs HTTP (400, 401, 500, etc.)
        String errorMessage = 'Login failed';
        
        try {
          final errorResponse = json.decode(response.body);
          errorMessage = errorResponse['message'] ?? 
                        errorResponse['error'] ?? 
                        'Login failed with status ${response.statusCode}';
        } catch (e) {
          // Si le JSON est invalide, utiliser un message basé sur le status code
          switch (response.statusCode) {
            case 400:
              errorMessage = 'Invalid email or password format';
              break;
            case 401:
              errorMessage = 'Invalid credentials';
              break;
            case 404:
              errorMessage = 'User not found';
              break;
            case 500:
              errorMessage = 'Server error, please try again later';
              break;
            default:
              errorMessage = 'Login failed with status ${response.statusCode}';
          }
        }
        
        return {
          'success': false,
          'message': errorMessage,
          'statusCode': response.statusCode,
        };
      }
    } on http.ClientException catch (e) {
      // Erreurs de réseau
      print('Network error: $e');
      return {
        'success': false,
        'message': 'Network error: Please check your internet connection',
        'error': e.toString(),
      };
    } on FormatException catch (e) {
      // Erreurs de parsing JSON
      print('JSON parsing error: $e');
      return {
        'success': false,
        'message': 'Invalid response format from server',
        'error': e.toString(),
      };
    } catch (e) {
      // Autres erreurs
      print('Unexpected error: $e');
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
        'error': e.toString(),
      };
    }
  }
}