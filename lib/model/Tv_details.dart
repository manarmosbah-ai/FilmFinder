import 'package:json_annotation/json_annotation.dart';

part 'Tv_details.g.dart';

@JsonSerializable()
class TvDetails {
  final bool adult;
  final String? backdrop_path;
  final List<CreatedBy>? created_by;
  final List<int>? episode_run_time;
  final String? first_air_date;
  final List<Genre>? genres;
  final String? homepage;
  final int id;
  final bool in_production;
  final List<String>? languages;
  final String? last_air_date;
  final LastEpisodeToAir? last_episode_to_air;
  final String? name;
  final String? next_episode_to_air;
  final List<Network>? networks;
  final int number_of_episodes;
  final int number_of_seasons;
  final List<String>? origin_country;
  final String? original_language;
  final String? original_name;
  final String? overview;
  final double popularity;
  final String? poster_path;
  final List<ProductionCompany>? production_companies;
  final List<ProductionCountry>? production_countries;
  final List<Season>? seasons;
  final List<SpokenLanguage>? spoken_languages;
  final String? status;
  final String? tagline;
  final String? type;
  final double vote_average;
  final int vote_count;

  TvDetails({
    required this.adult,
    this.backdrop_path,
    this.created_by,
    this.episode_run_time,
    this.first_air_date,
    this.genres,
    this.homepage,
    required this.id,
    required this.in_production,
    this.languages,
    this.last_air_date,
    this.last_episode_to_air,
    this.name,
    this.next_episode_to_air,
    this.networks,
    required this.number_of_episodes,
    required this.number_of_seasons,
    this.origin_country,
    this.original_language,
    this.original_name,
    this.overview,
    required this.popularity,
    this.poster_path,
    this.production_companies,
    this.production_countries,
    this.seasons,
    this.spoken_languages,
    this.status,
    this.tagline,
    this.type,
    required this.vote_average,
    required this.vote_count,
  });

  factory TvDetails.fromJson(Map<String, dynamic> json) =>
      _$TvDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$TvDetailsToJson(this);
}

@JsonSerializable()
class CreatedBy {
  final int id;
  final String? credit_id;
  final String? name;
  final int? gender;
  final String? profile_path;

  CreatedBy({
    required this.id,
    this.credit_id,
    this.name,
    this.gender,
    this.profile_path,
  });
  factory CreatedBy.fromJson(Map<String, dynamic> json) =>
      _$CreatedByFromJson(json);

  Map<String, dynamic> toJson() => _$CreatedByToJson(this);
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
class Network {
  final int id;
  final String? logo_path;
  final String name;
  final String? origin_country;

  Network({
    required this.id,
    this.logo_path,
    required this.name,
    this.origin_country,
  });

  factory Network.fromJson(Map<String, dynamic> json) =>
      _$NetworkFromJson(json);

  Map<String, dynamic> toJson() => _$NetworkToJson(this);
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

@JsonSerializable()
class Season {
  final String? air_date;
  final int episode_count;
  final int id;
  final String name;
  final String? overview;
  final String? poster_path;
  final int season_number;
  final double? vote_average;

  Season({
    this.air_date,
    required this.episode_count,
    required this.id,
    required this.name,
    this.overview,
    this.poster_path,
    required this.season_number,
    this.vote_average,
  });

  factory Season.fromJson(Map<String, dynamic> json) => _$SeasonFromJson(json);

  Map<String, dynamic> toJson() => _$SeasonToJson(this);
}

@JsonSerializable()
class LastEpisodeToAir {
  final int id;
  final String? name;
  final String? air_date;
  final int? episode_number;
  final String? production_code;
  final int? runtime;
  final int? season_number;
  final int? show_id;
  final String? still_path;

  LastEpisodeToAir({
    required this.id,
    this.name,
    this.air_date,
    this.episode_number,
    this.production_code,
    this.runtime,
    this.season_number,
    this.show_id,
    this.still_path,
  });

  factory LastEpisodeToAir.fromJson(Map<String, dynamic> json) =>
      _$LastEpisodeToAirFromJson(json);

  Map<String, dynamic> toJson() => _$LastEpisodeToAirToJson(this);
}
