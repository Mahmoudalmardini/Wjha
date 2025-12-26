import 'package:equatable/equatable.dart';

class PopularSearch extends Equatable {
  final String query;
  final int count;
  final String? category;

  const PopularSearch({
    required this.query,
    required this.count,
    this.category,
  });

  @override
  List<Object?> get props => [query, count, category];
}

class RecentSearch extends Equatable {
  final String query;
  final DateTime timestamp;
  final String? category;

  const RecentSearch({
    required this.query,
    required this.timestamp,
    this.category,
  });

  @override
  List<Object?> get props => [query, timestamp, category];
}

