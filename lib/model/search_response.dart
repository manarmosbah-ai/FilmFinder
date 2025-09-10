import 'package:json_annotation/json_annotation.dart';

part 'search_response.g.dart';

@JsonSerializable()
class SearchResponse {
  final int page;
  final List<SearchResult> results;
  final int total_pages;
  final int total_results;

  SearchResponse({
    required this.page,
    required this.results,
    required this.total_pages,
    required this.total_results,
  });
  factory SearchResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SearchResponseToJson(this);
}

@JsonSerializable()
class SearchResult {
  final bool adult;
  final String? backdrop_path;
  final int id;
  final String? title;
  final String? original_language;
  final String? original_title;
  final String? overview;
  final String? poster_path;
  final String media_type;
  final List<int>? genre_ids;
  final double popularity;
  final String? release_date;
  final bool video;
  final double vote_average;
  final int vote_count;

  SearchResult({
    required this.adult,
    this.backdrop_path,
    required this.id,
    this.title,
    this.original_language,
    this.original_title,
    this.overview,
    this.poster_path,
    required this.media_type,
    this.genre_ids,
    required this.popularity,
    this.release_date,
    required this.video,
    required this.vote_average,
    required this.vote_count,
  });
  factory SearchResult.fromJson(Map<String, dynamic> json) =>
      _$SearchResultFromJson(json);

  Map<String, dynamic> toJson() => _$SearchResultToJson(this);
}
