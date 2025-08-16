import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/news/news_bloc.dart';
import '../blocs/news/news_event.dart';
import '../blocs/news/news_state.dart';
import 'ArticleDetailScreen.dart';

class NewsScreen extends StatelessWidget {
  final TextEditingController _searchController = TextEditingController();

  NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("News App")),
      body: Column(
        children: [
          // Search Bar with Back Button
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                // Back Button
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () {
                    Navigator.pop(context); // go back
                  },
                ),

                // Search field
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: "Search news...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                // Search button
                ElevatedButton(
                  onPressed: () {
                    final query = _searchController.text.trim();
                    if (query.isNotEmpty) {
                      context.read<NewsBloc>().add(SearchNews(query));
                    }
                  },
                  child: const Text("Search"),
                ),
              ],
            ),
          ),

          // News List
          Expanded(
            child: BlocBuilder<NewsBloc, NewsState>(
              builder: (context, state) {
                if (state is NewsLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is NewsLoaded) {
                  if (state.articles.isEmpty) {
                    return const Center(child: Text("No news found."));
                  }
                  return ListView.builder(
                    itemCount: state.articles.length,
                    itemBuilder: (context, index) {
                      final article = state.articles[index];
                      return Card(
                        margin: const EdgeInsets.all(10),
                        child: ListTile(
                          title: Text(article.title),
                          subtitle: Text(article.description ?? ""),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ArticleDetailScreen(
                                  title: article.title,
                                  author: article.author ?? "Unknown",
                                  authorImage: "https://i.pravatar.cc/150?img=${index + 5}",
                                  content: article.content ?? article.description ?? "No content available",
                                  imageUrl: article.urlToImage ?? "https://picsum.photos/600/400",
                                  url: article.url ?? "",
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                } else if (state is NewsError) {
                  return Center(child: Text("Error: ${state.message}"));
                }
                return const Center(child: Text("Search for news above"));
              },
            ),
          ),
        ],
      ),
    );
  }
}
