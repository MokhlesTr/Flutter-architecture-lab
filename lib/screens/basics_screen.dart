import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:poly_flutter/screens/detail_screen.dart';

class BasicsScreen extends StatelessWidget {
  const BasicsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _Header(
                    title: "Welcome to Flutter basics",
                    subtitle: "A React Native Dev's Guide",
                  ),
                  const SizedBox(height: 30),
                  
                  // Category: Lists
                  _CategoryTitle(title: "FlatList -> ListView", icon: Icons.list),
                  _buildScrollableTile(
                    context,
                    title: "Vertical ListView",
                    subtitle: "Click to see code",
                    example: Container(
                      height: 100,
                      child: ListView.builder(
                        itemCount: 5,
                        itemBuilder: (context, index) {
                          return ListTile(
                            leading: CircleAvatar(child: Text("${index + 1}")),
                            title: Text("Item ${index + 1}"),
                          );
                        },
                      ),
                    ),
                    code: '''
ListView.builder(
  itemCount: 5,
  itemBuilder: (context, index) {
    return ListTile(
      leading: CircleAvatar(child: Text("\${index + 1}")),
      title: Text("Item \${index + 1}"),
    );
  },
)'''
                  ),
                  
                  _buildScrollableTile(
                    context,
                    title: "Horizontal ListView",
                    subtitle: "Click to see code",
                    example: Container(
                      height: 60,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 10,
                        itemBuilder: (context, index) {
                          return Container(
                            margin: const EdgeInsets.only(right: 10),
                            width: 60,
                            decoration: BoxDecoration(
                              color: Colors.blueAccent.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(child: Text("#\$index")),
                          );
                        },
                      ),
                    ),
                    code: '''
ListView.builder(
  scrollDirection: Axis.horizontal,
  itemCount: 10,
  itemBuilder: (context, index) {
    return Container(
      width: 60,
      margin: const EdgeInsets.only(right: 10),
      color: Colors.blue[100],
      child: Center(child: Text("#\$index")),
    );
  },
)'''
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Category: UI Elements
                  _CategoryTitle(title: "Buttons & Text", icon: Icons.smart_button),
                  _buildScrollableTile(
                    context,
                    title: "Buttons & Typography",
                    subtitle: "Elevated, Text, and Outlined",
                    example: Column(
                      children: [
                        ElevatedButton(onPressed: () {}, child: const Text("Elevated Button")),
                        const SizedBox(height: 10),
                        OutlinedButton(onPressed: () {}, child: const Text("Outlined Button")),
                        const SizedBox(height: 10),
                        TextButton(onPressed: () {}, child: const Text("Text Button")),
                      ],
                    ),
                    code: '''
Column(
  children: [
    ElevatedButton(
      onPressed: () {}, 
      child: Text("Elevated Button")
    ),
    OutlinedButton(
      onPressed: () {}, 
      child: Text("Outlined Button")
    ),
    TextButton(
      onPressed: () {}, 
      child: Text("Text Button")
    ),
  ],
)'''
                  ),

                  const SizedBox(height: 30),

                  // Category: Styles
                  _CategoryTitle(title: "Cards, Shadows & Blur", icon: Icons.style),
                  _buildScrollableTile(
                    context,
                    title: "Premium Card",
                    subtitle: "Shadows, Radius and Padding",
                    example: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            spreadRadius: 2,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: const Column(
                        children: [
                          Icon(Icons.auto_awesome, color: Colors.amber, size: 40),
                          SizedBox(height: 10),
                          Text("Golden Card", style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    code: '''
Container(
  padding: EdgeInsets.all(20),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.1),
        blurRadius: 20,
        spreadRadius: 2,
        offset: Offset(0, 10),
      ),
    ],
  ),
  child: Column(
    children: [
      Icon(Icons.auto_awesome, color: Colors.amber),
      Text("Golden Card"),
    ],
  ),
)'''
                  ),

                  _buildScrollableTile(
                    context,
                    title: "Glassmorphism / Blur",
                    subtitle: "BackdropFilter example",
                    example: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 100,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(colors: [Colors.orange, Colors.purple]),
                          ),
                        ),
                        ClipRect(
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: Colors.white.withOpacity(0.3)),
                              ),
                              child: const Text(
                                "Blurred Text",
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    code: '''
Stack(
  children: [
    // Background gradient
    Container(height: 100, decoration: BoxDecoration(gradient: ...)),
    
    // Blur layer
    ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
        child: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Text("Blurred Text"),
        ),
      ),
    ),
  ],
)'''
                  ),

                  const SizedBox(height: 30),

                  // Category: Icons
                  _CategoryTitle(title: "Icons", icon: Icons.category),
                  _buildScrollableTile(
                    context,
                    title: "Standard Icons",
                    subtitle: "Size, Color and Variations",
                    example: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Icon(Icons.favorite, color: Colors.red, size: 30),
                        Icon(Icons.star, color: Colors.amber, size: 30),
                        Icon(Icons.settings, color: Colors.blueGrey, size: 30),
                        Icon(Icons.camera_alt, color: Colors.blue, size: 30),
                      ],
                    ),
                    code: '''
Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
    Icon(Icons.favorite, color: Colors.red, size: 30),
    Icon(Icons.star, color: Colors.amber, size: 30),
    Icon(Icons.settings, color: Colors.blueGrey, size: 30),
    Icon(Icons.camera_alt, color: Colors.blue, size: 30),
  ],
)'''
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 200.0,
      floating: false,
      pinned: true,
      backgroundColor: Colors.white,
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF6200EE), Color(0xFF03DAC6)],
            ),
          ),
          child: const Center(
            child: Icon(
              Icons.flutter_dash,
              size: 80,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildScrollableTile(BuildContext context, {
    required String title,
    required String subtitle,
    required Widget example,
    required String code,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              title: title,
              example: example,
              code: code,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(top: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
              ],
            ),
            const SizedBox(height: 15),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FB),
                borderRadius: BorderRadius.circular(16),
              ),
              child: IgnorePointer(child: example), // Preview only
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String title;
  final String subtitle;

  const _Header({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF000000),
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[600],
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }
}

class _CategoryTitle extends StatelessWidget {
  final String title;
  final IconData icon;

  const _CategoryTitle({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.blueAccent),
          const SizedBox(width: 8),
          Text(
            title.toUpperCase(),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              color: Colors.blueAccent,
            ),
          ),
        ],
      ),
    );
  }
}
