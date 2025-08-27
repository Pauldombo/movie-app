import 'package:flutter/material.dart';
import 'package:movieapp/Screen/services/service.dart';
import 'package:movieapp/Screen/widget/horizontal_view_scroll.dart';
import 'package:movieapp/Screen/widget/movieslider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<dynamic> popularMovie = [];
  List<dynamic> topRatedMovie = [];
  List<dynamic> upcomingMovie = [];
  List<dynamic> filteredMovie = [];

  bool _isLoading = true;
  bool _searchbarempty = true;

  // Search bar widget
  Widget searchBar() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            spreadRadius: 2,
            offset: const Offset(0, 3),
            blurRadius: 2,
            color: Colors.grey.withOpacity(0.2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(4),
      child: const TextField(
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: 'Search Movie',
          prefixIcon: Icon(Icons.search),
        ),
      ),
    );
  }

  @override
  void initState() {
    fetchMovie();
    super.initState();
  }

  // Fetch movies from service
  fetchMovie() async {
    MovieService movieService = MovieService();
    popularMovie = await movieService.popularMovie();
    topRatedMovie = await movieService.topRatedMovie();
    upcomingMovie = await movieService.upcomingMovie();
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      // Wrap content in SafeArea
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 3),
            searchBar(),
            _isLoading
                ? const CircularProgressIndicator()
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'Top Rated Movie',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Movieslider(topRatedMovie: topRatedMovie),
                      const SizedBox(height: 20),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'Popular Movie',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                      HorizontalViewScroll(movies: popularMovie),
                      const SizedBox(height: 20),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'Upcoming Movie',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                      HorizontalViewScroll(movies: upcomingMovie),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
