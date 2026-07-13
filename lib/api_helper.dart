import 'dart:convert';
import 'package:http/http.dart' as http;
import 'plant_model.dart';

class ApiHelper {
  static const String _baseUrlLog = "https://6a5434e28547b9f7111c058d.mockapi.io/log";
  static const String _baseUrlPlantas = "https://6a5434e28547b9f7111c058d.mockapi.io/plantas";

  // Realiza el inicio de sesión enviando las credenciales al endpoint /log
  static Future<bool> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrlLog),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
      );

      // Si el servidor responde exitosamente (200 o 201), validamos el ingreso
      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      }
      return false;
    } catch (e) {
      return false; // Error de conexión o red
    }
  }

  // Descarga la lista completa de plantas desde el endpoint /plantas
  static Future<List<Plant>> fetchPlants() async {
    try {
      final response = await http.get(Uri.parse(_baseUrlPlantas));

      if (response.statusCode == 200) {
        // Deserializa el JSON binario crudo en una lista iterable
        final List<dynamic> decodedData = jsonDecode(response.body);
        return decodedData.map((json) => Plant.fromJson(json)).toList();
      } else {
        throw Exception("Error del servidor: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Fallo en la conexión de red: $e");
    }
  }
}
