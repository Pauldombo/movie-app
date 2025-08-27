import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class Movieslider extends StatelessWidget {
  final List<dynamic> topRatedMovie;
  const Movieslider({super.key, required this.topRatedMovie});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
        itemCount: topRatedMovie.length,
        itemBuilder: (context, index, realIndex) {
          final movie = topRatedMovie[index];
          return GestureDetector(
            onTap: () {},
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                'https://image.tmdb.org/t/p/w500/${movie['backdrop_path']}',
                fit: BoxFit.cover,
              ),
            ),
          );
        },
        options: CarouselOptions(
          height: 250,
          autoPlay: true,
          autoPlayCurve: Curves.fastOutSlowIn,
          autoPlayAnimationDuration: Duration(seconds: 1),
          enableInfiniteScroll: true,
          pageSnapping: true,
          enlargeCenterPage: true,
          viewportFraction: 0.8,
        ));
  }
}
