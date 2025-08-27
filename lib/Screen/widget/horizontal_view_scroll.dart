import 'package:flutter/material.dart';

class HorizontalViewScroll extends StatelessWidget {
  final List<dynamic> movies;

  const HorizontalViewScroll({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(movies.length, (index) {
          final movie = movies[index];
          NN

          return GestureDetector(
            onTap: () {
              // Handle tap
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius:
                        BorderRadius.circular(8), // Add rounded corners
                    child: posterPath != null
                        ? Image.network(
                            'https://image.tmdb.org/t/p/w500/$posterPath',
                            width: 150,
                            height: 200,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return _placeholderImage();
                            },
                          )
                        : _placeholderImage(),
                  ),
                  const SizedBox(height: 5),
                  SizedBox(
                    width: 150, // Ensure text doesn't overflow
                    child: Text(
                      movie['title'] ?? 'Unknown Title',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  // Default placeholder widget
  Widget _placeholderImage() {
    return Container(
      width: 150,
      height: 200,
      color: Colors.grey[300],
      child: const Center(
        child: Icon(
          Icons.image,
          size: 50,
          color: Colors.grey,
        ),
      ),
    );
  }
}
