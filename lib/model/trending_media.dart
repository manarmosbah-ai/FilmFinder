import 'package:json_annotation/json_annotation.dart';

part 'trending_media.g.dart';

@JsonSerializable()
class TrendingMedia {
  final int page;

  final List<SearchResult> results;

  @JsonKey(name: 'total_pages')
  final int totalPages;

  @JsonKey(name: 'total_results')
  final int totalResults;

  TrendingMedia({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory TrendingMedia.fromJson(Map<String, dynamic> json) =>
      _$SearchResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SearchResponseToJson(this);
}

@JsonSerializable()
class SearchResult {
  final int id;

  /// shared
  final bool? adult;
  final String? overview;
  final double? popularity;

  /// movie fields
  final String? title;

  @JsonKey(name: 'original_title')
  final String? originalTitle;

  @JsonKey(name: 'release_date')
  final String? releaseDate;

  final bool? video;

  /// tv fields
  final String? name;

  @JsonKey(name: 'original_name')
  final String? originalName;

  @JsonKey(name: 'first_air_date')
  final String? firstAirDate;

  /// person fields
  final String? knownForDepartment;

  @JsonKey(name: 'profile_path')
  final String? profilePath;

  /// shared image fields
  @JsonKey(name: 'poster_path')
  final String? posterPath;

  @JsonKey(name: 'backdrop_path')
  final String? backdropPath;

  /// language + genre
  @JsonKey(name: 'original_language')
  final String? originalLanguage;

  @JsonKey(name: 'genre_ids')
  final List<int>? genreIds;

  /// votes
  @JsonKey(name: 'vote_average')
  final double? voteAverage;

  @JsonKey(name: 'vote_count')
  final int? voteCount;

  /// type
  @JsonKey(name: 'media_type')
  final String mediaType;

  SearchResult({
    required this.id,
    this.adult,
    this.overview,
    this.popularity,
    this.title,
    this.originalTitle,
    this.releaseDate,
    this.video,
    this.name,
    this.originalName,
    this.firstAirDate,
    this.knownForDepartment,
    this.profilePath,
    this.posterPath,
    this.backdropPath,
    this.originalLanguage,
    this.genreIds,
    this.voteAverage,
    this.voteCount,
    required this.mediaType,
  });

  factory SearchResult.fromJson(Map<String, dynamic> json) =>
      _$SearchResultFromJson(json);

  Map<String, dynamic> toJson() => _$SearchResultToJson(this);
}
