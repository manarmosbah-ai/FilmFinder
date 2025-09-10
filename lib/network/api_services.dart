import 'package:dio/dio.dart';

import 'package:find_movie/model/trending_media.dart';

import 'package:find_movie/network/api_exceptons.dart';
import 'package:find_movie/network/api_result.dart';
import 'package:find_movie/network/dio_config.dart';

import '../model/Tv_details.dart';
import '../model/movie_details.dart';
import '../model/search_response.dart';

class ApiService {
  ApiService._();

  static final ApiService instance = ApiService._();
  //---------------------------------------------------------------------------------------
  Future<ApiResult<SearchResponse>> search(String Query) async {
    var dio = DioConfig.getDio();
    try {
      Response response = await dio.get(
        '/search/multi',
        queryParameters: {
          'query': '$Query',
          'language': 'en-US',
          'page': 1,
          'include_adult': false,
        },
      );
      if (response.statusCode == 200) {
        return ApiResult.success(SearchResponse.fromJson(response.data));
      } else {
        return ApiResult.failure(
          ApiException(
            message: response.statusMessage ?? 'Failed to fetch products',
            code: response.statusCode,
          ),
        );
      }
    } on DioException catch (e) {
      print('Error fetching products: ${e.message}');
      return ApiResult.failure(FromDioerror(e));
    }
  }

  //-----------------------------------------------------------------------------------------------------------
  Future<ApiResult<TrendingMedia>> Trending() async {
    var dio = DioConfig.getDio();
    try {
      Response response = await dio.get("/trending/all/day");
      if (response.statusCode == 200) {
        return ApiResult.success(TrendingMedia.fromJson(response.data));
      } else {
        return ApiResult.failure(
          ApiException(
            message: response.statusMessage ?? 'Failed to fetch products',
            code: response.statusCode,
          ),
        );
      }
    } on DioException catch (e) {
      print('Error fetching products: ${e.message}');
      return ApiResult.failure(FromDioerror(e));
    }
  }

  //-----------------------------------------------------------------------------------------------------------

  Future<ApiResult<MovieDetails>> fetchmoviedetails(int selectedMovieId) async {
    var dio = DioConfig.getDio();
    try {
      Response response = await dio.get("/movie/$selectedMovieId");
      if (response.statusCode == 200) {
        return ApiResult.success(MovieDetails.fromJson(response.data));
      } else {
        return ApiResult.failure(
          ApiException(
            message: response.statusMessage ?? 'Failed to fetch products',
            code: response.statusCode,
          ),
        );
      }
    } on DioException catch (e) {
      print('Error fetching products: ${e.message}');
      return ApiResult.failure(FromDioerror(e));
    }
  }
}

//----------------------------------------------------------------------------------------------------
Future<ApiResult<TvDetails>> fetchTvdetails(int selectedTvId) async {
  var dio = DioConfig.getDio();
  try {
    Response response = await dio.get("/tv/$selectedTvId");
    if (response.statusCode == 200) {
      return ApiResult.success(TvDetails.fromJson(response.data));
    } else {
      return ApiResult.failure(
        ApiException(
          message: response.statusMessage ?? 'Failed to fetch products',
          code: response.statusCode,
        ),
      );
    }
  } on DioException catch (e) {
    print('Error fetching products: ${e.message}');
    return ApiResult.failure(FromDioerror(e));
  }
}
