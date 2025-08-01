import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:new_project/Pages/chat.dart';
import 'package:permission_handler/permission_handler.dart';

class ChatPage extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatPage> {
  List<Contact> _contacts = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _getContacts();
  }

  Future<void> _getContacts() async {
    if (await Permission.contacts.request().isGranted) {
      List<Contact> contacts =
          await FlutterContacts.getContacts(withProperties: true);
      setState(() {
        _contacts = contacts;
        _isLoading = false;
      });
    } else {
      print("Permission denied");
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text('Chats'),
          bottom: TabBar(
            tabs: [
              Tab(text: 'Chats'),
              Tab(text: 'Calls'),
              Tab(text: 'Groups'),
            ],
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.menu),
              onPressed: () {
                // Open menu
              },
            ),
          ],
        ),
        body: TabBarView(
          children: [
            _isLoading
                ? Center(child: CircularProgressIndicator())
                : _buildContactsList(),
            Center(child: Text('Calls Page')),
            Center(child: Text('Groups Page')),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          child: Icon(Icons.edit),
          onPressed: () {
            // Start new chat
          },
        ),
      ),
    );
  }

  Widget _buildContactsList() {
    return ListView.builder(
      itemCount: _contacts.length,
      itemBuilder: (context, index) {
        Contact contact = _contacts[index];
        return ListTile(
          leading: CircleAvatar(
            child: contact.photo != null
                ? ClipOval(
                    child: Image.memory(contact.photo!, fit: BoxFit.cover),
                  )
                : Text(contact.displayName.isNotEmpty
                    ? contact.displayName[0]
                    : '?'),
          ),
          title: Text(contact.displayName),
          subtitle: Text("Tap to chat"),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatScreen(
                    userId: "yourUserId", receiverId: "receiver_user_id"),
              ),
            );
          },
        );
      },
    );
  }
}
