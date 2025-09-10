class ApiConstants {
  ApiConstants._();
  //trending end points url requirements
  static const String baseUrl = "https://api.themoviedb.org/3";

  // Bearer Token
  static const String accessToken =
      "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI0YzZlMTMxYzBiYmVmNzUyMjk2MTc2MDA3NzI3YTIzMSIsIm5iZiI6MTc1NzI1NTIyOC42MTYsInN1YiI6IjY4YmQ5NjNjNTc1YTFlZmRiNTliYzI0YSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.tDUGI3OvmDE3XGUQd-mlnORtExOCd-gVvB06A818BNQ";

  // ثابت للترندج اليومي
  static const String trendingAllDay =
      "$baseUrl/trending/all/day?language=en-US";

  // ثابت للترندج الأسبوعي
  static const String trendingAllWeek =
      "$baseUrl/trending/all/week?language=en-US";
  //------------------------------------------------------------------------------------------
  //search end points requirments
  static const String searchurl = "$baseUrl/search";
  //--------------------------------------------------------------------------
  //movie details

  static const String moviedetailsurl = "$baseUrl/movie";
  // https://api.themoviedb.org/3/movie/{movie_id}

  //-----------------------------------------------------
  //series details

  static const String seriesdetails = "$baseUrl/tv";

  // https://api.themoviedb.org/3/tv/{series_id}
}
