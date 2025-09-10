import 'dart:async'; // ✅ مهم عشان نستخدم Timer
import 'package:find_movie/app_colors/colors.dart';
import 'package:find_movie/font_style/fonts.dart';


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider_managment/search_provider.dart';

class SearchScreen extends StatefulWidget {
  SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce; // ✅ ده المسؤول عن تأخير البحث

  @override
  void dispose() {
    _debounce?.cancel(); // ✅ لازم نلغي التايمر لما الصفحة تقفل
    _controller.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value, SearchProvider provider) {
    // لو فيه تايمر شغال نلغي
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    // نشغل تايمر جديد
    _debounce = Timer(const Duration(milliseconds: 500), () {
      provider.istyping = value.isNotEmpty;

      if (value.isNotEmpty) {
        provider.searchfun(value);
      } else {
        provider.Searchresult.clear(); // لو المستخدم مسح النص
        provider.notifyListeners();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Padding(
        padding: const EdgeInsets.only(top: 30.0, left: 6.0),
        child: Scaffold(

          body:SafeArea(child:  Consumer<SearchProvider>(
            builder: (context, provider, child) {
              return Column(
                children: [
                  SizedBox(height: 50),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20),
                    child: TextField(
                      style: TextStyle(color: Colors.white),
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: 'Search here....',
                        prefixIcon: Icon(Icons.search, color: Colors.white),
                        filled: true,
                        fillColor: Color(0xFF211F30),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onChanged: (value) => _onSearchChanged(value, provider),
                    ),
                  ),
                  SizedBox(height: 20),

                  // ✅ عرض النتائج لو المستخدم بيكتب
                  Expanded(
                    child:  ListView.separated(
                      scrollDirection: Axis.vertical,
                      itemBuilder: (context, index) {
                        final movie = provider.Searchresult[index];
                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1), // شفاف شوية
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 10,
                                offset: Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // الصورة
                              Container(
                                width: double.infinity,
                                height: 400,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  image: DecorationImage(
                                    image: NetworkImage(movie.poster_path),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),

                              // العنوان
                              Text(
                                movie.title,
                                style: STYLE.Lato_regular24,
                              ),
                              SizedBox(height: 30),

                              // الوصف
                              Text(
                                movie.overview,
                                style: STYLE.Lato_medium16,
                              ),
                              SizedBox(height: 30),
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => SizedBox(height: 20),
                      itemCount: provider.Searchresult.length,
                    ))]);

            },
          ),
        ),
      ),
    ));
  }
}
