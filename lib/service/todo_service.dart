import 'dart:convert';

import 'package:http/http.dart' as http;

// All Api call
class TodoService{

  static Future<bool> deleteById(String id) async{
    // final url='http://10.0.2.2:5000/api/notes/$id';
    final url='https://todo.jpsofttechnologies.tech/api/notes/$id';
    final uri=Uri.parse(url);
    final response = await http.delete(uri);
    print(response);
    print(response.statusCode);
    return response.statusCode == 200;
  }

  static Future<List?> fetchTodos() async{
    // final url = 'http://10.0.2.2:5000/api/notes';
    final url = 'https://todo.jpsofttechnologies.tech/api/notes';
    final uri = Uri.parse(url);
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data;
    }
    else{
      return null;
    }
  }

  static Future<bool> updateTodo(String id, Map body) async{
    // final url='http://10.0.2.2:5000/api/notes/$id';
    final url='https://todo.jpsofttechnologies.tech/api/notes/$id';
    final uri=Uri.parse(url);
    final response = await http.put(
        uri,
        body: jsonEncode(body),
        headers: {
          'Content-Type': 'application/json'
        }
    );
    return response.statusCode == 200;
  }
  static Future<bool> addTodo(Map body) async{
    // final url='http://10.0.2.2:5000/api/notes/$id';
    final url='https://todo.jpsofttechnologies.tech/api/notes';
    final uri=Uri.parse(url);
    final response = await http.post(
        uri,
        body: jsonEncode(body),
        headers: {
          'Content-Type': 'application/json'
        }
    );
    return response.statusCode == 201;
  }
}