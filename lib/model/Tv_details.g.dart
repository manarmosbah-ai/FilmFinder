// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Tv_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TvDetails _$TvDetailsFromJson(Map<String, dynamic> json) => TvDetails(
  adult: json['adult'] as bool,
  backdrop_path: json['backdrop_path'] as String?,
  created_by: (json['created_by'] as List<dynamic>?)
      ?.map((e) => CreatedBy.fromJson(e as Map<String, dynamic>))
      .toList(),
  episode_run_time: (json['episode_run_time'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  first_air_date: json['first_air_date'] as String?,
  genres: (json['genres'] as List<dynamic>?)
      ?.map((e) => Genre.fromJson(e as Map<String, dynamic>))
      .toList(),
  homepage: json['homepage'] as String?,
  id: (json['id'] as num).toInt(),
  in_production: json['in_production'] as bool,
  languages: (json['languages'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  last_air_date: json['last_air_date'] as String?,
  last_episode_to_air: json['last_episode_to_air'] == null
      ? null
      : LastEpisodeToAir.fromJson(
          json['last_episode_to_air'] as Map<String, dynamic>,
        ),
  name: json['name'] as String?,
  next_episode_to_air: json['next_episode_to_air'] as String?,
  networks: (json['networks'] as List<dynamic>?)
      ?.map((e) => Network.fromJson(e as Map<String, dynamic>))
      .toList(),
  number_of_episodes: (json['number_of_episodes'] as num).toInt(),
  number_of_seasons: (json['number_of_seasons'] as num).toInt(),
  origin_country: (json['origin_country'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  original_language: json['original_language'] as String?,
  original_name: json['original_name'] as String?,
  overview: json['overview'] as String?,
  popularity: (json['popularity'] as num).toDouble(),
  poster_path: json['poster_path'] as String?,
  production_companies: (json['production_companies'] as List<dynamic>?)
      ?.map((e) => ProductionCompany.fromJson(e as Map<String, dynamic>))
      .toList(),
  production_countries: (json['production_countries'] as List<dynamic>?)
      ?.map((e) => ProductionCountry.fromJson(e as Map<String, dynamic>))
      .toList(),
  seasons: (json['seasons'] as List<dynamic>?)
      ?.map((e) => Season.fromJson(e as Map<String, dynamic>))
      .toList(),
  spoken_languages: (json['spoken_languages'] as List<dynamic>?)
      ?.map((e) => SpokenLanguage.fromJson(e as Map<String, dynamic>))
      .toList(),
  status: json['status'] as String?,
  tagline: json['tagline'] as String?,
  type: json['type'] as String?,
  vote_average: (json['vote_average'] as num).toDouble(),
  vote_count: (json['vote_count'] as num).toInt(),
);

Map<String, dynamic> _$TvDetailsToJson(TvDetails instance) => <String, dynamic>{
  'adult': instance.adult,
  'backdrop_path': instance.backdrop_path,
  'created_by': instance.created_by,
  'episode_run_time': instance.episode_run_time,
  'first_air_date': instance.first_air_date,
  'genres': instance.genres,
  'homepage': instance.homepage,
  'id': instance.id,
  'in_production': instance.in_production,
  'languages': instance.languages,
  'last_air_date': instance.last_air_date,
  'last_episode_to_air': instance.last_episode_to_air,
  'name': instance.name,
  'next_episode_to_air': instance.next_episode_to_air,
  'networks': instance.networks,
  'number_of_episodes': instance.number_of_episodes,
  'number_of_seasons': instance.number_of_seasons,
  'origin_country': instance.origin_country,
  'original_language': instance.original_language,
  'original_name': instance.original_name,
  'overview': instance.overview,
  'popularity': instance.popularity,
  'poster_path': instance.poster_path,
  'production_companies': instance.production_companies,
  'production_countries': instance.production_countries,
  'seasons': instance.seasons,
  'spoken_languages': instance.spoken_languages,
  'status': instance.status,
  'tagline': instance.tagline,
  'type': instance.type,
  'vote_average': instance.vote_average,
  'vote_count': instance.vote_count,
};

CreatedBy _$CreatedByFromJson(Map<String, dynamic> json) => CreatedBy(
  id: (json['id'] as num).toInt(),
  credit_id: json['credit_id'] as String?,
  name: json['name'] as String?,
  gender: (json['gender'] as num?)?.toInt(),
  profile_path: json['profile_path'] as String?,
);

Map<String, dynamic> _$CreatedByToJson(CreatedBy instance) => <String, dynamic>{
  'id': instance.id,
  'credit_id': instance.credit_id,
  'name': instance.name,
  'gender': instance.gender,
  'profile_path': instance.profile_path,
};

Genre _$GenreFromJson(Map<String, dynamic> json) =>
    Genre(id: (json['id'] as num).toInt(), name: json['name'] as String);

Map<String, dynamic> _$GenreToJson(Genre instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

Network _$NetworkFromJson(Map<String, dynamic> json) => Network(
  id: (json['id'] as num).toInt(),
  logo_path: json['logo_path'] as String?,
  name: json['name'] as String,
  origin_country: json['origin_country'] as String?,
);

Map<String, dynamic> _$NetworkToJson(Network instance) => <String, dynamic>{
  'id': instance.id,
  'logo_path': instance.logo_path,
  'name': instance.name,
  'origin_country': instance.origin_country,
};

ProductionCompany _$ProductionCompanyFromJson(Map<String, dynamic> json) =>
    ProductionCompany(
      id: (json['id'] as num).toInt(),
      logo_path: json['logo_path'] as String?,
      name: json['name'] as String,
      origin_country: json['origin_country'] as String?,
    );

Map<String, dynamic> _$ProductionCompanyToJson(ProductionCompany instance) =>
    <String, dynamic>{
      'id': instance.id,
      'logo_path': instance.logo_path,
      'name': instance.name,
      'origin_country': instance.origin_country,
    };

ProductionCountry _$ProductionCountryFromJson(Map<String, dynamic> json) =>
    ProductionCountry(
      iso_3166_1: json['iso_3166_1'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$ProductionCountryToJson(ProductionCountry instance) =>
    <String, dynamic>{'iso_3166_1': instance.iso_3166_1, 'name': instance.name};

SpokenLanguage _$SpokenLanguageFromJson(Map<String, dynamic> json) =>
    SpokenLanguage(
      english_name: json['english_name'] as String,
      iso_639_1: json['iso_639_1'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$SpokenLanguageToJson(SpokenLanguage instance) =>
    <String, dynamic>{
      'english_name': instance.english_name,
      'iso_639_1': instance.iso_639_1,
      'name': instance.name,
    };

Season _$SeasonFromJson(Map<String, dynamic> json) => Season(
  air_date: json['air_date'] as String?,
  episode_count: (json['episode_count'] as num).toInt(),
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  overview: json['overview'] as String?,
  poster_path: json['poster_path'] as String?,
  season_number: (json['season_number'] as num).toInt(),
  vote_average: (json['vote_average'] as num?)?.toDouble(),
);

Map<String, dynamic> _$SeasonToJson(Season instance) => <String, dynamic>{
  'air_date': instance.air_date,
  'episode_count': instance.episode_count,
  'id': instance.id,
  'name': instance.name,
  'overview': instance.overview,
  'poster_path': instance.poster_path,
  'season_number': instance.season_number,
  'vote_average': instance.vote_average,
};

LastEpisodeToAir _$LastEpisodeToAirFromJson(Map<String, dynamic> json) =>
    LastEpisodeToAir(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String?,
      air_date: json['air_date'] as String?,
      episode_number: (json['episode_number'] as num?)?.toInt(),
      production_code: json['production_code'] as String?,
      runtime: (json['runtime'] as num?)?.toInt(),
      season_number: (json['season_number'] as num?)?.toInt(),
      show_id: (json['show_id'] as num?)?.toInt(),
      still_path: json['still_path'] as String?,
    );

Map<String, dynamic> _$LastEpisodeToAirToJson(LastEpisodeToAir instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'air_date': instance.air_date,
      'episode_number': instance.episode_number,
      'production_code': instance.production_code,
      'runtime': instance.runtime,
      'season_number': instance.season_number,
      'show_id': instance.show_id,
      'still_path': instance.still_path,
    };
