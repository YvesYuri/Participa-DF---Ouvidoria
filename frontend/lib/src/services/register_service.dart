import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/register_model.dart';

class RegisterService {
  // static const String baseUrl = 'http://10.0.2.2:3000';
  // Flutter Web/Desktop:
  static const String baseUrl = 'http://localhost:3000';

  Future<void> create(RegisterModel register) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(register.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception('Erro ao cadastrar registro');
    }
  }

  Future<List<RegisterModel>> getAll() async {
    final response =
        await http.get(Uri.parse('$baseUrl/register'));

    if (response.statusCode != 200) {
      throw Exception('Erro ao buscar registros');
    }

    final List data = jsonDecode(response.body);
    return data.map((e) => RegisterModel.fromJson(e)).toList();
  }

  Future<RegisterModel> getById(String id) async {
    final response =
        await http.get(Uri.parse('$baseUrl/register/$id'));

    if (response.statusCode != 200) {
      throw Exception('Registro não encontrado');
    }

    return RegisterModel.fromJson(jsonDecode(response.body));
  }

  Future<void> delete(String id) async {
    final response =
        await http.delete(Uri.parse('$baseUrl/register/$id'));

    if (response.statusCode != 200) {
      throw Exception('Erro ao excluir registro');
    }
  }
}
