// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trending_media.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrendingMedia _$SearchResponseFromJson(Map<String, dynamic> json) =>
    TrendingMedia(
      page: (json['page'] as num).toInt(),
      results: (json['results'] as List<dynamic>)
          .map((e) => SearchResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalPages: (json['total_pages'] as num).toInt(),
      totalResults: (json['total_results'] as num).toInt(),
    );

Map<String, dynamic> _$SearchResponseToJson(TrendingMedia instance) =>
    <String, dynamic>{
      'page': instance.page,
      'results': instance.results,
      'total_pages': instance.totalPages,
      'total_results': instance.totalResults,
    };

SearchResult _$SearchResultFromJson(Map<String, dynamic> json) => SearchResult(
  id: (json['id'] as num).toInt(),
  adult: json['adult'] as bool?,
  overview: json['overview'] as String?,
  popularity: (json['popularity'] as num?)?.toDouble(),
  title: json['title'] as String?,
  originalTitle: json['original_title'] as String?,
  releaseDate: json['release_date'] as String?,
  video: json['video'] as bool?,
  name: json['name'] as String?,
  originalName: json['original_name'] as String?,
  firstAirDate: json['first_air_date'] as String?,
  knownForDepartment: json['knownForDepartment'] as String?,
  profilePath: json['profile_path'] as String?,
  posterPath: json['poster_path'] as String?,
  backdropPath: json['backdrop_path'] as String?,
  originalLanguage: json['original_language'] as String?,
  genreIds: (json['genre_ids'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  voteAverage: (json['vote_average'] as num?)?.toDouble(),
  voteCount: (json['vote_count'] as num?)?.toInt(),
  mediaType: json['media_type'] as String,
);

Map<String, dynamic> _$SearchResultToJson(SearchResult instance) =>
    <String, dynamic>{
      'id': instance.id,
      'adult': instance.adult,
      'overview': instance.overview,
      'popularity': instance.popularity,
      'title': instance.title,
      'original_title': instance.originalTitle,
      'release_date': instance.releaseDate,
      'video': instance.video,
      'name': instance.name,
      'original_name': instance.originalName,
      'first_air_date': instance.firstAirDate,
      'knownForDepartment': instance.knownForDepartment,
      'profile_path': instance.profilePath,
      'poster_path': instance.posterPath,
      'backdrop_path': instance.backdropPath,
      'original_language': instance.originalLanguage,
      'genre_ids': instance.genreIds,
      'vote_average': instance.voteAverage,
      'vote_count': instance.voteCount,
      'media_type': instance.mediaType,
    };
