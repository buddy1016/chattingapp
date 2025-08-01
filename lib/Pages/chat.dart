import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:web_socket_channel/io.dart';

class ChatScreen extends StatefulWidget {
  final String userId = '@replace your userid';
  final String receiverId = '@receiverid replace';

  ChatScreen({userId, receiverId});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final _channel = IOWebSocketChannel.connect('replace this with your hodstid');

  void _sendMessage() {
    if (_controller.text.isNotEmpty) {
      _channel.sink.add(jsonEncode({
        'sender': widget.userId,
        'receiver': widget.receiverId,
        'message': _controller.text
      }));
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text("Chat with ${widget.receiverId}")),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder(
              stream: _channel.stream,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  final data = jsonDecode(snapshot.data as String);
                  return ListTile(
                    title: Text(data['sender']),
                    subtitle: Text(data['message']),
                  );
                }
                return Center(child: Text("No messages"));
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(controller: _controller),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _channel.sink.close();
    super.dispose();
  }
}
