import 'dart:convert';
import 'package:http/http.dart' as http;

class TelegramService {
  static Future<void> sendTelegramMessage(
      String receiverId, String message) async {
    final url = Uri.parse(
        "replaceyoursendmsghost"); // Ensure this matches your FastAPI endpoint

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"receiver_id": receiverId, "message": message}),
      );

      print("Response Status: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode != 200) {
        print("Error: ${response.body}");
      }
    } catch (e) {
      print("Exception: $e");
    }
  }
}
