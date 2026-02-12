import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  print('Testing Login API...');
  print('URL: http://192.168.0.163:8000/api/login');
  print('NIP: 198501012010011001');
  print('Password: 12345');
  print('---');
  
  try {
    final response = await http.post(
      Uri.parse('http://192.168.0.163:8000/api/login'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'nip': '198501012010011001',
        'password': '12345',
      }),
    );

    print('Status Code: ${response.statusCode}');
    print('Response Body:');
    print(response.body);
    print('---');
    
    final data = jsonDecode(response.body);
    
    if (response.statusCode == 200 && data['success'] == true) {
      print('✅ LOGIN BERHASIL!');
      print('Token: ${data['data']['token']}');
      print('User: ${data['data']['user']['nama']}');
    } else {
      print('❌ LOGIN GAGAL!');
      print('Message: ${data['message']}');
    }
  } catch (e) {
    print('❌ ERROR: $e');
  }
}
