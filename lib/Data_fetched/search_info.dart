class Searchinfo {
  final String title;
  final String overview;
  final String poster_path;
  final String media_type;
  final bool video;
  final double vote_average;
  //final String name;
  Searchinfo({
    required this.title,
    required this.media_type,
    required this.overview,
    required this.poster_path,
    required this.video,
    required this.vote_average,
   // required this.name
  });
}
