import 'dart:convert';

import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:new_project/Pages/OtpVerification.dart';

class PhoneNumberScreen extends StatefulWidget {
  @override
  _PhoneNumberScreenState createState() => _PhoneNumberScreenState();
}

class _PhoneNumberScreenState extends State<PhoneNumberScreen> {
  String countryCode = '+1';
  String countryName = 'USA';
  String phoneNumber = '';
  final TextEditingController phoneController = TextEditingController();

  Future<void> sendOTP(BuildContext context, String phone) async {
    try {
      // Send POST request to the server with phone number
      final response = await http.post(
        Uri.parse('replaceyoursendotphost'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"phone": phone}),
      );

      // Log the response status and body for debugging
      print("Response status: ${response.statusCode}");
      print("Response body: ${response.body}");

      // Check if the status code is 200 (OK)
      if (response.statusCode == 200) {
        // Try parsing the response as JSON
        try {
          final data = jsonDecode(response.body);
          print("Response: $data");

          // Check if the server indicates success
          if (data["success"]) {
            print("✅ OTP sent successfully!");
          } else {
            print("❌ Failed to send OTP: ${data["message"]}");
          }
        } catch (e) {
          print("❌ Error parsing JSON: $e");
        }
      } else {
        print("❌ Server error, status code: ${response.statusCode}");
      }
    } catch (e) {
      print("❌ Error: $e");
    }
  }

  void _showConfirmationDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Is this number correct?'),
          content: Text('$countryCode $phoneNumber'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Edit'),
            ),
            TextButton(
              onPressed: () async {
                print("Yes button clicked!");

                String fullPhoneNumber = '$countryCode$phoneNumber';

                try {
                  print("Before sendOTP");
                  await sendOTP(context, fullPhoneNumber);
                  print("After sendOTP - OTP sent successfully!");

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => OtpVerificationScreen(
                        phoneNumber: fullPhoneNumber,
                      ),
                    ),
                  );
                  print("Navigated to OTP screen!");
                } catch (e) {
                  print("Error: $e");
                }
              },
              child: Text('Yes'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Your phone number',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 5),
            Text(
                'Please confirm your country code and enter your phone number.'),
            SizedBox(height: 20),
            GestureDetector(
              onTap: () {
                showCountryPicker(
                  context: context,
                  showPhoneCode: true,
                  onSelect: (Country country) {
                    setState(() {
                      countryCode = '+${country.phoneCode}';
                      countryName = country.name;
                    });
                  },
                );
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('$countryName ($countryCode)'),
                    Icon(Icons.arrow_forward_ios, size: 16),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Text('Phone number', style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(
              keyboardType: TextInputType.phone,
              onChanged: (value) {
                setState(() {
                  phoneNumber = value;
                });
              },
              decoration: InputDecoration(
                prefixText: '$countryCode ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        child: Icon(Icons.arrow_forward, color: Colors.white),
        onPressed: () {
          if (phoneNumber.isNotEmpty) {
            _showConfirmationDialog();
          }
        },
      ),
    );
  }
}
