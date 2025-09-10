import 'package:flutter/material.dart';

import '../Data_fetched/search_info.dart';
import '../model/search_response.dart';
import '../network/api_result.dart';
import '../network/api_services.dart';

class SearchProvider extends ChangeNotifier  {

bool _istyping=false;



bool get istyping => _istyping;

set istyping(bool value) {
  _istyping = value;
  notifyListeners(); // ✅ أي تغيير يحدّث الواجهة
}


  List<Searchinfo> Searchresult = [];
Future<void> searchfun(String query) async {
  if (query.isEmpty) {
    Searchresult.clear();
    notifyListeners();
    return;
  }

  final result = await ApiService.instance.search(query);

  if (result is Success<SearchResponse>) {
    Searchresult = result.data.results
        .where((item) =>
    (item.title != null || item.original_title != null) &&
        item.poster_path != null)
        .map((item) => Searchinfo(
      title: item.title ?? item.original_title?? "No Title",
      media_type: item.media_type,
      overview: item.overview ?? "No description",
      poster_path:
      "https://image.tmdb.org/t/p/w500${item.poster_path!}",
      video: item.video ?? false,
      vote_average: item.vote_average ?? 0.0,
    ))
        .toList();

    print("✅ عدد النتائج: ${Searchresult.length}");
    notifyListeners();
  } else {
    Searchresult.clear();
    notifyListeners();
  }
}


}

























