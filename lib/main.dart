import 'package:flutter/material.dart'; // Library
import 'post_model.dart';               // Data

void main() => runApp(const PhotoVibeApp()); // Start

class PhotoVibeApp extends StatelessWidget { // Root
  const PhotoVibeApp({super.key});

  @override
  Widget build(BuildContext context) { // Context
    return MaterialApp(                // Framework
      debugShowCheckedModeBanner: false, // Clean
      theme: ThemeData(                  // Style
        brightness: Brightness.dark,     // Dark
        scaffoldBackgroundColor: const Color(0xFF0A0E14), // Navy
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0A0E14), // Header
          elevation: 0,                       // Flat
          centerTitle: true,                  // Centered
        ),
      ),
      home: const HomeScreen(),          // Home
    );
  }
}

class HomeScreen extends StatelessWidget { // Screen
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) { // Builder
    return Scaffold(                   // Layout
      appBar: AppBar(                  // Header
        leading: const Icon(Icons.grid_view_rounded, color: Colors.blueAccent), // Menu
        title: const Text(
          "VIBE",                      // Brand
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            letterSpacing: 4,          // Spacing
            color: Colors.blueAccent,  // Neon
          ),
        ),
        actions: [                     // Buttons
          IconButton(icon: const Icon(Icons.notifications_none_rounded), onPressed: () {}), // Alerts
        ],
      ),
      bottomNavigationBar: Container(  // Wrapper
        margin: const EdgeInsets.all(20), // Floating
        child: ClipRRect(              // Rounded
          borderRadius: BorderRadius.circular(30), // Curve
          child: BottomNavigationBar(  // Footer
            type: BottomNavigationBarType.fixed, // Stable
            backgroundColor: const Color(0xFF161B22), // Grey
            selectedItemColor: Colors.blueAccent, // Active
            unselectedItemColor: Colors.white24, // Inactive
            showSelectedLabels: false, // NoText
            showUnselectedLabels: false, // NoText
            items: const [             // Icons
              BottomNavigationBarItem(icon: Icon(Icons.explore_rounded), label: ""), // Explore
              BottomNavigationBarItem(icon: Icon(Icons.flash_on_rounded), label: ""), // Trending
              BottomNavigationBarItem(icon: Icon(Icons.add_circle_rounded, size: 40), label: ""), // Add
              BottomNavigationBarItem(icon: Icon(Icons.message_rounded), label: ""), // Chat
              BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: ""), // Account
            ],
          ),
        ),
      ),
      body: ListView.builder(          // Scroll
        itemCount: postsDataList.length + 1, // Quantity
        itemBuilder: (context, index) { // Generator
          if (index == 0) {            // Condition
            return Column(             // Stack
              crossAxisAlignment: CrossAxisAlignment.start, // Align
              children: [
                const Padding(         // Padding
                  padding: EdgeInsets.only(left: 20, top: 10), // Margin
                  child: Text("TRENDING", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.white54)), // Label
                ),
                SizedBox(              // Space
                  height: 120,         // Size
                  child: ListView.builder( // Stories
                    scrollDirection: Axis.horizontal, // Horizontal
                    itemCount: postsDataList.length, // Total
                    itemBuilder: (context, i) => _buildStoryItem(postsDataList[i]), // Story
                  ),
                ),
              ],
            );
          }
          return PostCard(post: postsDataList[index - 1]); // Card
        },
      ),
    );
  }

  Widget _buildStoryItem(PostData post) { // Squircle
    return Column(                     // Vertical
      children: [
        Container(                     // Border
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8), // Gap
          height: 70,                  // Height
          width: 70,                   // Width
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20), // SquareCurve
            border: Border.all(color: Colors.blueAccent, width: 2), // Ring
            image: DecorationImage(
              image: NetworkImage(post.profileImg), // Face
              fit: BoxFit.cover,       // Fill
            ),
          ),
        ),
        Text(post.username.split(' ')[0], style: const TextStyle(fontSize: 11, color: Colors.white70)), // Name
      ],
    );
  }
}

class PostCard extends StatefulWidget { // Changeable
  final PostData post;                 // Data
  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState(); // State
}

class _PostCardState extends State<PostCard> { // Logic
  bool isStarred = false;              // Memory

  @override
  Widget build(BuildContext context) { // Renderer
    return Container(                  // Card
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10), // OuterGap
      decoration: BoxDecoration(
        color: const Color(0xFF161B22), // CardColor
        borderRadius: BorderRadius.circular(25), // Rounded
      ),
      child: Column(                   // Content
        crossAxisAlignment: CrossAxisAlignment.start, // Align
        children: [
          ListTile(                    // UserRow
            leading: ClipRRect(        // RoundImage
              borderRadius: BorderRadius.circular(12), // Squircle
              child: Image.network(widget.post.profileImg, width: 42, height: 42, fit: BoxFit.cover), // Avatar
            ),
            title: Text(widget.post.username, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)), // Name
            trailing: const Icon(Icons.more_horiz_rounded, color: Colors.white38), // Menu
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12), // Padding
            child: ClipRRect(                   // ImageRound
              borderRadius: BorderRadius.circular(20), // Curve
              child: Image.network(      // Picture
                widget.post.postImg,     // URL
                width: double.infinity,  // Wide
                height: 320,             // Height
                fit: BoxFit.cover,       // Aspect
              ),
            ),
          ),
          Padding(                     // Actions
            padding: const EdgeInsets.all(15), // InnerGap
            child: Row(                // Buttons
              children: [
                GestureDetector(       // Interaction
                  onTap: () => setState(() => isStarred = !isStarred), // Toggle
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), // Capsule
                    decoration: BoxDecoration(
                      color: isStarred ? Colors.amber.withOpacity(0.1) : Colors.transparent, // Highlight
                      borderRadius: BorderRadius.circular(15), // Shape
                      border: Border.all(color: isStarred ? Colors.amber : Colors.white10), // Border
                    ),
                    child: Row(          // StarGroup
                      children: [
                        Icon(
                          isStarred ? Icons.star_rounded : Icons.star_outline_rounded, // StarIcon
                          color: isStarred ? Colors.amber : Colors.white54, // Color
                          size: 20,
                        ),
                        const SizedBox(width: 5), // Gap
                        Text(
                          isStarred ? "Starred" : widget.post.likes, // TextToggle
                          style: TextStyle(color: isStarred ? Colors.amber : Colors.white54, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 20), // Spacer
                const Icon(Icons.chat_bubble_outline_rounded, color: Colors.white54, size: 20), // Comment
                const Spacer(),        // Expand
                const Icon(Icons.send_rounded, color: Colors.white54, size: 20), // Share
              ],
            ),
          ),
          Padding(                     // TextSection
            padding: const EdgeInsets.only(left: 15, right: 15, bottom: 20), // Margin
            child: Text(
              widget.post.caption,
              style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4), // Text
            ),
          ),
        ],
      ),
    );
  }
}
