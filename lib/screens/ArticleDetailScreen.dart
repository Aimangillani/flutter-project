import 'package:flutter/material.dart';
import 'WebViewScreen.dart';

class ArticleDetailScreen extends StatefulWidget {
  final String title;
  final String author;
  final String authorImage;
  final String content;
  final String imageUrl;
  final String url;

  const ArticleDetailScreen({
    super.key,
    required this.title,
    required this.author,
    required this.authorImage,
    required this.content,
    required this.imageUrl,
    required this.url,
  });

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  bool _showFullArticle = false; // toggle for showing snippet/full

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                widget.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Author Row
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(widget.authorImage),
                        radius: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        widget.author,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "~ Follow",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.blue.shade700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Article Content (snippet/full)
                  Text(
                    _showFullArticle
                        ? widget.content
                        : widget.content.length > 200
                        ? widget.content.substring(0, 200) + "..."
                        : widget.content,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ✅ Continue Reading Button → WebView
                  if (!_showFullArticle)
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          if (widget.url.isNotEmpty) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => WebViewScreen(url: widget.url),
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text("Continue Reading"),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
