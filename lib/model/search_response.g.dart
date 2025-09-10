// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchResponse _$SearchResponseFromJson(Map<String, dynamic> json) =>
    SearchResponse(
      page: (json['page'] as num).toInt(),
      results: (json['results'] as List<dynamic>)
          .map((e) => SearchResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      total_pages: (json['total_pages'] as num).toInt(),
      total_results: (json['total_results'] as num).toInt(),
    );

Map<String, dynamic> _$SearchResponseToJson(SearchResponse instance) =>
    <String, dynamic>{
      'page': instance.page,
      'results': instance.results,
      'total_pages': instance.total_pages,
      'total_results': instance.total_results,
    };

SearchResult _$SearchResultFromJson(Map<String, dynamic> json) => SearchResult(
  adult: json['adult'] as bool,
  backdrop_path: json['backdrop_path'] as String?,
  id: (json['id'] as num).toInt(),
  title: json['title'] as String?,
  original_language: json['original_language'] as String?,
  original_title: json['original_title'] as String?,
  overview: json['overview'] as String?,
  poster_path: json['poster_path'] as String?,
  media_type: json['media_type'] as String,
  genre_ids: (json['genre_ids'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  popularity: (json['popularity'] as num).toDouble(),
  release_date: json['release_date'] as String?,
  video: json['video'] as bool,
  vote_average: (json['vote_average'] as num).toDouble(),
  vote_count: (json['vote_count'] as num).toInt(),
);

Map<String, dynamic> _$SearchResultToJson(SearchResult instance) =>
    <String, dynamic>{
      'adult': instance.adult,
      'backdrop_path': instance.backdrop_path,
      'id': instance.id,
      'title': instance.title,
      'original_language': instance.original_language,
      'original_title': instance.original_title,
      'overview': instance.overview,
      'poster_path': instance.poster_path,
      'media_type': instance.media_type,
      'genre_ids': instance.genre_ids,
      'popularity': instance.popularity,
      'release_date': instance.release_date,
      'video': instance.video,
      'vote_average': instance.vote_average,
      'vote_count': instance.vote_count,
    };
