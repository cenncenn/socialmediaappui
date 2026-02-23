import 'package:flutter/material.dart'; // Flutter UI package, may widgets gaya ng Scaffold, Column, Text, etc.
import 'package:video_player/video_player.dart'; // Para sa pag-play ng videos sa app
import 'following_screen.dart'; // Import ng screen para sa "Following"
import 'inbox_screen.dart'; // Import ng screen para sa "Inbox"
import 'profile_screen.dart'; // Import ng screen para sa "Profile"

// ---------------- HomeScreen Widget ----------------
// Main screen ng app na nagpapakita ng feed
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Sample posts data (dummy data para sa UI)
  final List<Map<String, dynamic>> posts = const [
    {
      "username": "cenncenn",
      "content": "Feeling sleepy 😴",
      "type": "text", // Text post
    },
    {
      "username": "dapdap",
      "content": "assets/images/katseye.jpg", // Path ng image asset
      "type": "image", // Image post
      "caption": "magtatake ng temporary hiatus si manon :((", // Caption ng post
    },
    {
      "username": "micarabo",
      "content": "assets/images/hamham.jpg",
      "type": "image",
      "caption": "My cute hamster",
    },
    {
      "username": "theyaaa",
      "content": "Learning Flutter is fun!",
      "type": "text",
    },
    {
      "username": "ashley_magabilinz",
      "content": "assets/videos/dog.mp4", // Video asset
      "type": "video", // Video post
      "caption": "nagagawa ng ai haha!",
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown[50], // Light brown background ng buong screen
      appBar: AppBar(
        backgroundColor: Colors.white, // White na appbar
        elevation: 0, // Walang shadow
        centerTitle: true, // Title naka-center
        title: const Text(
          "Threads", // Pangalan ng app sa taas
          style: TextStyle(
              color: Colors.brown, fontWeight: FontWeight.bold, fontSize: 22),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.brown), // Menu icon
            onPressed: () => _showMenu(context), // Tawagin ang bottom sheet menu
          ),
        ],
      ),
      body: Column(
        children: [
          // ---------------- What's on your mind input field ----------------
          Padding(
            padding: const EdgeInsets.all(12), // Padding sa paligid ng field
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10), // Padding sa loob ng field
              decoration: BoxDecoration(
                color: Colors.white, // White background
                borderRadius: BorderRadius.circular(12), // Rounded corners
                border: Border.all(color: Colors.brown.shade200), // Light brown border
              ),
              child: Row(
                children: const [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.brown,
                    child: Icon(Icons.person, color: Colors.white, size: 18), // Avatar icon
                  ),
                  SizedBox(width: 12), // Space sa pagitan ng avatar at text
                  Expanded(
                    child: Text(
                      "What's on your mind?", // Placeholder text
                      style: TextStyle(color: Colors.grey), // Grey text
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ---------------- Story Highlights Row ----------------
          SizedBox(
            height: 90, // Height ng story row
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: List.generate(
                6, // Gumawa ng 6 stories
                    (index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Stack(
                    children: [
                      // Outer gradient ring para ipakita may story
                      Container(
                        padding: const EdgeInsets.all(3), // Thickness ng ring
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Colors.brown, Colors.orangeAccent], // Gradient ng story ring
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.brown[200], // Avatar background
                          child: const Icon(Icons.person, color: Colors.white, size: 30), // Avatar icon
                        ),
                      ),
                      // '+' icon sa bottom right ng avatar
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          height: 18,
                          width: 18,
                          decoration: BoxDecoration(
                            color: Colors.brown,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2), // White border
                          ),
                          child: const Icon(Icons.add, color: Colors.white, size: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ---------------- Posts List ----------------
          Expanded(
            child: ListView.builder(
              itemCount: posts.length, // Bilang ng posts
              itemBuilder: (context, index) {
                return PostCard(post: posts[index]); // Ipakita bawat post gamit ang PostCard
              },
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- Bottom Sheet Menu for navigation ----------------
  void _showMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Column(
          mainAxisSize: MainAxisSize.min, // Minimum height lang
          children: [
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              onTap: () {
                Navigator.pop(context); // Isara ang sheet
                Navigator.pushReplacement( // Palitan ang screen ng Home
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text("Following"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FollowingScreen()), // Go to FollowingScreen
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.chat),
              title: const Text("Inbox"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const InboxScreen()), // Go to InboxScreen
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfileScreen()), // Go to ProfileScreen
                );
              },
            ),
          ],
        );
      },
    );
  }
}

// ---------------- PostCard Widget ----------------
// Nagrerepresenta ng bawat post (avatar, username, content, caption, reactions)
class PostCard extends StatelessWidget {
  final Map<String, dynamic> post;
  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), // Margin ng card
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), // Rounded corners
      elevation: 1, // Shadow
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row para sa avatar at username
            Row(
              children: [
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.brown,
                      child: const Icon(Icons.person, color: Colors.white), // Avatar
                    ),
                    // '+' icon sa avatar
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        height: 16,
                        width: 16,
                        decoration: BoxDecoration(
                          color: Colors.brown,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(Icons.add, color: Colors.white, size: 12),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 12), // Space sa pagitan ng avatar at username
                Text(post["username"],
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)), // Username
                const Spacer(),
                Icon(Icons.more_horiz, color: Colors.brown[400]), // Options button
              ],
            ),
            const SizedBox(height: 8),

            // ---------------- Post content ----------------
            if (post["type"] == "text")
              Text(post["content"], style: const TextStyle(fontSize: 14)), // Text post
            if (post["type"] == "image")
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(post["content"]), // Image post
                ),
              ),
            if (post["type"] == "video") VideoPost(url: post["content"]), // Video post
            if (post.containsKey("caption"))
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  post["caption"] ?? "",
                  style: TextStyle(color: Colors.brown[400], fontSize: 13), // Caption text
                ),
              ),

            const SizedBox(height: 12),

            // ---------------- Reaction buttons ----------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  children: const [
                    Icon(Icons.favorite_border, size: 20),
                    SizedBox(width: 6),
                    Text("12"), // Likes count
                  ],
                ),
                Row(
                  children: const [
                    Icon(Icons.chat_bubble_outline, size: 20),
                    SizedBox(width: 6),
                    Text("4"), // Comments count
                  ],
                ),
                Row(
                  children: const [
                    Icon(Icons.repeat, size: 20),
                    SizedBox(width: 6),
                    Text("2"), // Shares count
                  ],
                ),
                Row(
                  children: const [
                    Icon(Icons.share, size: 20),
                    SizedBox(width: 6),
                    Text("Share"), // Share button
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- VideoPost Widget ----------------
// Widget na ginagamit para mag-play ng video sa feed.
// StatefulWidget ang ginagamit kasi kailangan natin i-update ang UI kapag nag-play/pause ang video.
class VideoPost extends StatefulWidget {
  final String url; // Dito nilalagay ang path ng video o URL
  const VideoPost({super.key, required this.url}); // Constructor na required ang URL

  @override
  State<VideoPost> createState() => _VideoPostState();
// Gumagawa ng State object na magha-handle ng actual video logic at UI updates
}

class _VideoPostState extends State<VideoPost> {
  late VideoPlayerController controller;
  // Controller ng video na ginagamit para mag-play, pause, at i-track ang video status

  @override
  void initState() {
    super.initState();
    controller = VideoPlayerController.asset(widget.url)
    // Ini-initialize ang video gamit ang asset path (pwede rin network)
      ..initialize().then((_) => setState(() {}));
    // Kapag na-load na ang video, tatawag ng setState para i-refresh ang UI
  }

  @override
  void dispose() {
    controller.dispose();
    // I-free ang memory at resources ng video controller kapag na-dispose na ang widget
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!controller.value.isInitialized) {
      // Kapag hindi pa ready ang video, magpapakita ng loading indicator
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        AspectRatio(
          aspectRatio: controller.value.aspectRatio,
          // Sinisigurado na tama ang video ratio (hindi distorted)
          child: VideoPlayer(controller),
          // Ipinapakita ang video gamit ang VideoPlayer widget
        ),
        IconButton(
          icon: Icon(
              controller.value.isPlaying ? Icons.pause : Icons.play_arrow),
          // Nagbabago ang icon depende kung nagpe-play o paused ang video
          onPressed: () {
            setState(() {
              controller.value.isPlaying
                  ? controller.pause() // Kung nagpe-play, i-pause
                  : controller.play(); // Kung paused, i-play
              // Tinatawag ang setState para mag-update ang UI icon
            });
          },
        ),
      ],
    );
  }
}