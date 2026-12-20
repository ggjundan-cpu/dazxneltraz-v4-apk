import 'dart:convert';
import 'package:http/http.dart' as http;
class Api {
  static String _baseUrl = ''; 
  static String get api {
    if (_baseUrl.isEmpty) {
      return 'http://38.17.125.133:2721';
    }
    return _baseUrl;
  }
  static Future<void> loadGh() async {
    try {
      final url = '';
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer ',
          'Accept': 'application/vnd.github.v3+json'
        },
      );     
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['x'] != null) {
          _baseUrl = data['x'];
        }
      }
    } catch (e) {
      print('$e');
    }
  }
}