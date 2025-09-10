import 'package:json_annotation/json_annotation.dart';

part 'movie_details.g.dart';

@JsonSerializable()
class MovieDetails {
  final bool adult;
  final String? backdrop_path;
  final String? belongs_to_collection;
  final int budget;
  final List<Genre>? genres;
  final String? homepage;
  final int id;
  final String? imdb_id;
  final String? original_language;
  final String? original_title;
  final String? overview;
  final double popularity;
  final String? poster_path;
  final List<ProductionCompany>? production_companies;
  final List<ProductionCountry>? production_countries;
  final String? release_date;
  final int revenue;
  final int runtime;
  final List<SpokenLanguage>? spoken_languages;
  final String? status;
  final String? tagline;
  final String? title;
  final bool video;
  final double vote_average;
  final int vote_count;

  MovieDetails({
    required this.adult,
    this.backdrop_path,
    this.belongs_to_collection,
    required this.budget,
    this.genres,
    this.homepage,
    required this.id,
    this.imdb_id,
    this.original_language,
    this.original_title,
    this.overview,
    required this.popularity,
    this.poster_path,
    this.production_companies,
    this.production_countries,
    this.release_date,
    required this.revenue,
    required this.runtime,
    this.spoken_languages,
    this.status,
    this.tagline,
    this.title,
    required this.video,
    required this.vote_average,
    required this.vote_count,
  });
  factory MovieDetails.fromJson(Map<String, dynamic> json) =>
      _$MovieDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$MovieDetailsToJson(this);
}

@JsonSerializable()
class Genre {
  final int id;
  final String name;

  Genre({required this.id, required this.name});
  factory Genre.fromJson(Map<String, dynamic> json) => _$GenreFromJson(json);

  Map<String, dynamic> toJson() => _$GenreToJson(this);
}

@JsonSerializable()
class ProductionCompany {
  final int id;
  final String? logo_path;
  final String name;
  final String? origin_country;

  ProductionCompany({
    required this.id,
    this.logo_path,
    required this.name,
    this.origin_country,
  });

  factory ProductionCompany.fromJson(Map<String, dynamic> json) =>
      _$ProductionCompanyFromJson(json);

  Map<String, dynamic> toJson() => _$ProductionCompanyToJson(this);
}

@JsonSerializable()
class ProductionCountry {
  final String iso_3166_1;
  final String name;

  ProductionCountry({required this.iso_3166_1, required this.name});
  factory ProductionCountry.fromJson(Map<String, dynamic> json) =>
      _$ProductionCountryFromJson(json);

  Map<String, dynamic> toJson() => _$ProductionCountryToJson(this);
}

@JsonSerializable()
class SpokenLanguage {
  final String english_name;
  final String iso_639_1;
  final String name;

  SpokenLanguage({
    required this.english_name,
    required this.iso_639_1,
    required this.name,
  });
  factory SpokenLanguage.fromJson(Map<String, dynamic> json) =>
      _$SpokenLanguageFromJson(json);

  Map<String, dynamic> toJson() => _$SpokenLanguageToJson(this);
}
