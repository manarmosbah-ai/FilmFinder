import 'package:flutter/material.dart';

import '../Data_fetched/trend_info.dart';
import '../model/trending_media.dart';
import '../network/api_result.dart';
import '../network/api_services.dart';

class Trendprovider extends ChangeNotifier {


  List<Trendmovie> posters = [];

  Future<void> fetchTrendingPosters() async {
    posters.clear();
    final result = await ApiService.instance.Trending();

    if (result is Success<TrendingMedia>) {
      posters = result.data.results.where((item) =>

      (item.name ?? item.title) != null &&
          item.posterPath != null &&
          item.voteAverage != null).map((item) =>


          Trendmovie(
            name: item.name ?? item.title!,
            poster: "https://image.tmdb.org/t/p/w500${item.posterPath}",
            vote: item.voteAverage!,
          )

      ).toList();

      notifyListeners();
    }
    else if (result is Failure<TrendingMedia>) {
      posters = [];
      notifyListeners(); // ✅ حتى لو فشل، لازم أحدث الواجهة
    }

  }



}