import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/screens/onboarding_screen.dart';
import 'blocs/news/news_bloc.dart';
import 'blocs/news/news_event.dart';
import 'repositories/news_repository.dart';

void main() {
  final newsRepository = NewsRepository();

  runApp(
    MyApp(newsRepository: newsRepository),
  );
}

class MyApp extends StatelessWidget {
  final NewsRepository newsRepository;

  const MyApp({Key? key, required this.newsRepository}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NewsBloc(newsRepository: newsRepository)
        ..add(FetchNews()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: OnboardingScreen(),
      ),
    );
  }
}
