import 'package:flutter/material.dart';

class FollowingScreen extends StatelessWidget {
  const FollowingScreen({super.key});

  // Example following list
  final List<Map<String, String>> followingUsers = const [
    {
      "name": "jessie",
      "username": "@jessvill",
      "avatar": "https://i.pravatar.cc/150?img=1"
    },
    {
      "name": "sophialyn",
      "username": "@siah.crz",
      "avatar": "https://i.pravatar.cc/150?img=2"
    },
    {
      "name": "dadap00",
      "username": "@dap0011",
      "avatar": "https://i.pravatar.cc/150?img=3"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown[50], // soft brown background
      appBar: AppBar(
        title: const Text(
          "Following",
          style: TextStyle(color: Colors.brown),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.brown),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: followingUsers.length,
        itemBuilder: (context, index) {
          final user = followingUsers[index];
          return Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(user["avatar"]!),
              ),
              title: Text(
                user["name"]!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
                ),
              ),
              subtitle: Text(
                user["username"]!,
                style: TextStyle(color: Colors.brown[400]),
              ),
              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {},
                child: const Text(
                  "Following",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}