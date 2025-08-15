import 'dart:math';
import 'package:flutter/material.dart';

class StoriesPage extends StatefulWidget {
  const StoriesPage({super.key});
  @override
  State<StoriesPage> createState() => _StoriesPageState();
}

class _StoriesPageState extends State<StoriesPage> {
  final PageController _controller = PageController(viewportFraction: 0.75);
  double _currentPage = 0.0;

  final List<Map<String, String>> categories = const [
    {"title": "The Lost Alien", "image": "assets/lost_alien.png"},
    {"title": "Fantasy", "count": "94 books", "image": "assets/fantasy.jpg"},
    {
      "title": "Adventure",
      "count": "78 books",
      "image": "assets/adventure.jpg"
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() => _currentPage = _controller.page ?? 0.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Stack(
      children: [
        // Background circles (same as your current design)
        Positioned(
          top: -w * 0.65,
          left: -w * 0.9,
          right: -w * 0.01,
          child: _circle(w, const [Colors.blue, Colors.blue]),
        ),
        Positioned(
          top: -w * 0.65,
          left: -w * 0.1,
          right: -w * 0.9,
          child: _circle(w, const [Colors.blue, Colors.blue]),
        ),
        Positioned(
          top: -w * 0.65,
          left: -w * 0.1,
          right: -w * 0.1,
          child: _circle(w, const [Colors.blue, Colors.blue]),
        ),
        Positioned(
          top: -w * 0.7,
          left: -w * 0.1,
          right: -w * 0.1,
          child: _circle(
              w, const [Color.fromARGB(255, 183, 134, 61), Colors.orange]),
        ),
        Positioned(
          top: -w * 0.7,
          left: -w * 0.9,
          right: -w * 0.01,
          child: _circle(w, const [Colors.orange, Colors.orange]),
        ),
        Positioned(
          top: -w * 0.7,
          left: -w * 0.1,
          right: -w * 0.9,
          child: _circle(
              w, const [Color.fromARGB(255, 183, 134, 61), Colors.orange]),
        ),
        Positioned(
          top: -w * 0.7,
          left: -w * 0.1,
          right: -w * 0.1,
          child: _circle(
              w, const [Color.fromARGB(255, 183, 134, 61), Colors.orange]),
        ),

        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search bar
                Container(
                  height: 70,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F1F1),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      const Icon(Icons.search, size: 35),
                      Expanded(
                        child: TextField(
                          decoration: const InputDecoration(
                            hintText: "Search story...",
                            hintStyle: TextStyle(
                              fontSize: 20,
                              color: Colors.grey,
                              fontWeight: FontWeight.w400,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.mic,
                              size: 30, color: Colors.white),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 70),

                // Carousel
                SizedBox(
                  height: 500,
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final scale =
                          max(0.85, 1 - (_currentPage - index).abs() * 0.15);
                      final category = categories[index];
                      return Transform.scale(
                        scale: scale,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(40),
                            image: DecorationImage(
                              image: AssetImage(category["image"]!),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40),
                              gradient: LinearGradient(
                                colors: [
                                  Colors.black.withOpacity(0.3),
                                  Colors.black.withOpacity(0.3),
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                            padding: const EdgeInsets.all(30),
                            alignment: Alignment.topLeft,
                            child: Text(
                              category["title"]!,
                              style: const TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),

        // Positioned(
        //   top: -w * 0.7,
        //   left: -w * 0.1,
        //   right: -w * 0.1,
        //   child: _circle(
        //       w, const [Color.fromARGB(255, 183, 134, 61), Colors.orange]),
        // ),
        Positioned(
          bottom: -w * 0.95,
          left: -w * 0.8,
          right: -w * 0.01,
          child: _circle(w, const [Colors.orange, Colors.orange]),
        ),
        Positioned(
          bottom: -w * 0.95,
          left: -w * 0.2,
          right: -w * 0.9,
          child: _circle(w, const [Colors.orange, Colors.orange]),
        ),
        Positioned(
          bottom: -w * 0.95,
          left: -w * 0.1,
          right: -w * 0.1,
          child: _circle(w, const [Colors.orange, Colors.orange]),
        ),
        Positioned(
          bottom: -w * 1,
          left: -w * 0.8,
          right: -w * 0.01,
          child: _circle(w, const [Colors.blue, Colors.blue]),
        ),
        Positioned(
          bottom: -w * 1,
          left: -w * 0.2,
          right: -w * 0.9,
          child: _circle(w, const [Colors.blue, Colors.blue]),
        ),
        Positioned(
          bottom: -w * 1,
          left: -w * 0.1,
          right: -w * 0.1,
          child: _circle(w, const [Colors.blue, Colors.blue]),
        ),
      ],
    );
  }

  Widget _circle(double w, List<Color> colors) {
    return Container(
      width: w * 1.2,
      height: w * 1.2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
    );
  }
}
