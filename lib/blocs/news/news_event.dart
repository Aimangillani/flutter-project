// news_event.dart
import 'package:equatable/equatable.dart';

abstract class NewsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchNews extends NewsEvent {}

class SearchNews extends NewsEvent {
  final String query;
  SearchNews(this.query);

  @override
  List<Object?> get props => [query];
}
