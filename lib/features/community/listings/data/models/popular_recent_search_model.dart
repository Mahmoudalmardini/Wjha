import '../../domain/entities/popular_recent_search.dart';

class PopularSearchModel extends PopularSearch {
  const PopularSearchModel({
    required super.query,
    required super.count,
    super.category,
  });

  factory PopularSearchModel.fromJson(Map<String, dynamic> json) {
    // Parse int safely
    int parseInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      return int.tryParse(value.toString()) ?? 0;
    }

    return PopularSearchModel(
      query: json['query']?.toString() ?? json['search_term']?.toString() ?? '',
      count: parseInt(json['count'] ?? json['search_count']),
      category: json['category']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'query': query,
      'count': count,
      if (category != null) 'category': category,
    };
  }

  PopularSearch toEntity() {
    // Since PopularSearchModel extends PopularSearch, we can return this
    return this;
  }
}

class RecentSearchModel extends RecentSearch {
  const RecentSearchModel({
    required super.query,
    required super.timestamp,
    super.category,
  });

  factory RecentSearchModel.fromJson(Map<String, dynamic> json) {
    // Parse datetime with fallback
    DateTime parseDateTime(dynamic value) {
      if (value == null) return DateTime.now();
      try {
        return DateTime.parse(value.toString());
      } catch (e) {
        return DateTime.now();
      }
    }

    return RecentSearchModel(
      query: json['query']?.toString() ?? json['search_term']?.toString() ?? '',
      timestamp: parseDateTime(json['timestamp'] ?? json['searched_at'] ?? json['created_at']),
      category: json['category']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'query': query,
      'timestamp': timestamp.toIso8601String(),
      if (category != null) 'category': category,
    };
  }

  RecentSearch toEntity() {
    // Since RecentSearchModel extends RecentSearch, we can return this
    return this;
  }
}

