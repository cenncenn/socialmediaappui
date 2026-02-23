import 'package:flutter/material.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  // Example messages
  final List<Map<String, String>> messages = const [
    {
      "sender": "jessie",
      "message": "pupunta ka ba??",
      "avatar": "https://i.pravatar.cc/150?img=1"
    },
    {
      "sender": "dadap00",
      "message": "may groupings tayo bukas ha!",
      "avatar": "https://i.pravatar.cc/150?img=2"
    },
    {
      "sender": "sophialyn",
      "message": "Let’s catch up tomorrow!",
      "avatar": "https://i.pravatar.cc/150?img=3"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown[50], // soft brown background
      appBar: AppBar(
        title: const Text(
          "Inbox",
          style: TextStyle(color: Colors.brown),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.brown),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: messages.length,
        itemBuilder: (context, index) {
          final message = messages[index];
          return Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(message["avatar"]!),
              ),
              title: Text(
                message["sender"]!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
                ),
              ),
              subtitle: Text(
                message["message"]!,
                style: TextStyle(color: Colors.brown[400]), // corrected shade
              ),
              trailing: Icon(
                Icons.chevron_right,
                color: Colors.brown[300],
              ),
              onTap: () {
                // Open message detail or chat
              },
            ),
          );
        },
      ),
    );
  }
}