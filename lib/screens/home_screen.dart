import 'package:find_movie/font_style/fonts.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider_managment/Trending provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 30),
          Text("Trending", style: STYLE.Lato_medium24),
          SizedBox(height: 30),

          /// ✅ هنا بقى نستخدم Consumer علشان نسمع للداتا
          Expanded(
            child: Consumer<Trendprovider>(
              builder: (context, provider, child) {
                final posters = provider.posters;

                if (posters.isEmpty) {
                  /// أول ما يفتح يجيب الداتا
                  provider.fetchTrendingPosters();
                  return Center(child: CircularProgressIndicator());
                }

                return ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: posters.length,
                  itemBuilder: (context, index) {
                    return Stack(
                      children: [
                        Container(
                          width: 350,
                          height: 520,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(50),
                            child: Image.network(
                              posters[index].poster,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.grey[300],
                                  child: Icon(
                                    Icons.image_not_supported,
                                    size: 50,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),

                        // ✅ الكونتينر الصغير فوق البوستر
                        Positioned(
                          top: 20,
                          right: 20,
                          child: Container(
                            width: 60,
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Color(0x26DADADA),
                            ),
                            child: Row(
                              children: [
                                Center(
                                  child: Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                  ),
                                ),
                                SizedBox(width: 5),
                                Center(
                                  child: Text(
                                    "${posters[index].vote.toInt()}",
                                    style: STYLE.Lato_regular16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // ✅ الاسم تحت البوستر
                        Positioned(
                          bottom: 10,
                          right: 30,
                          child: Container(
                            width: 300,
                            height: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Center(
                              child: Text(
                                posters[index].name,
                                style: STYLE.Lato_regular24,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(width: 20),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
