import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:new_project/Pages/ProfileInfoPage.dart';
import 'package:pinput/pinput.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String phoneNumber;

  OtpVerificationScreen({required this.phoneNumber});

  @override
  _OtpVerificationScreenState createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  int _secondsRemaining = 180;
  String phoneNumber = 'replaceyournumber';
  String enteredOTP = "";

  Future<void> verifyOTP(
      BuildContext context, String phoneNumber, String enteredOTP) async {
    final response = await http.post(
      Uri.parse('replaceyouverifyotphost'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(
          {'phone': phoneNumber, 'otp': enteredOTP}), // Sending correct data
    );

    final data = jsonDecode(response.body);
    if (data['success']) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('✅ OTP Verified!')),
      );
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ProfileInfoScreen())); // Go to next page
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('❌ Invalid OTP! Try Again.')),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    Future.delayed(Duration(seconds: 1), () {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
        _startTimer();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.sms, size: 60, color: Colors.blue),
            SizedBox(height: 20),
            Text('Enter code',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text('We’ve sent an SMS with an activation code to your phone',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey)),
            SizedBox(height: 5),
            Text('+${widget.phoneNumber}',
                style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Pinput(
              length: 6,
              showCursor: true,
              onChanged: (value) {
                setState(() {
                  enteredOTP = value; // Store OTP
                });
              },
              onCompleted: (pin) {
                print("Entered OTP: $pin");
              },
            ),
            SizedBox(height: 20),
            Text(
              _secondsRemaining > 0
                  ? "You can request a voice call in ${_secondsRemaining ~/ 60}:${_secondsRemaining % 60}"
                  : "Request a voice call now",
              style: TextStyle(color: Colors.grey),
            ),
            ElevatedButton(
              onPressed: () {
                verifyOTP(context, phoneNumber,
                    enteredOTP); // Call function to verify OTP
              },
              child: Text("Verify OTP"),
            )
          ],
        ),
      ),
    );
  }
}
