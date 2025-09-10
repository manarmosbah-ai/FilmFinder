import 'package:find_movie/Data_fetched/trend_info.dart';
import 'package:find_movie/network/api_result.dart';
import 'package:find_movie/network/api_services.dart';

import '../model/trending_media.dart';

List<Trendmovie> posters = [];
Future<List<Trendmovie>> fetchTrendingPosters() async {
  posters.clear();
  final result = await ApiService.instance.Trending();

  if (result is Success<TrendingMedia>) {
    for (var item in result.data.results) {
      if ((item.name ?? item.title) != null &&
          item.posterPath != null &&
          item.voteAverage != null) {
        posters.add(
          Trendmovie(
            name: item.name ?? item.title!,
            poster: "https://image.tmdb.org/t/p/w500${item.posterPath}",
            vote: item.voteAverage!,
          ),
        );
      }
    }
    return posters; // هترجع ليست من البوسترات
  } else if (result is Failure<TrendingMedia>) {
    // ممكن ترجعي ليست فاضية أو رسالة الخطأ
    //print(result.e);
    return [];
  } else {
    return [];
  }
}
