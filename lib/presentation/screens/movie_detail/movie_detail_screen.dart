import 'package:flutter/material.dart';
import 'package:movieexplorer/data/model/cast_model.dart';
import 'package:movieexplorer/domain/entities/movie_entity.dart';
import 'package:movieexplorer/presentation/screens/booking/booking_screen.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../presentation/state/movie_provider.dart';
import '../../../presentation/widgets/movie/schedule_item.dart';

class MovieDetailScreen extends StatefulWidget {
  final String movieId;

  const MovieDetailScreen({
    Key? key,
    required this.movieId,
  }) : super(key: key);

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  final List<ScheduleItemData> _schedules = [
    ScheduleItemData(day: 'Fri', time: '09:40'),
    ScheduleItemData(day: 'Sat', time: '09:40'),
    ScheduleItemData(day: 'Sun', time: '09:40'),
    ScheduleItemData(day: 'Mon', time: '09:40'),
    ScheduleItemData(day: 'Tue', time: '09:40'),
    ScheduleItemData(day: 'Wed', time: '09:40'),
  ];

  int _selectedScheduleIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Consumer<MovieProvider>(
        builder: (context, provider, child) {
          final movie = provider.movies.firstWhere(
            (m) => m.id == widget.movieId,
            orElse: () => MovieEntity(
              id: widget.movieId,
              title: 'Movie Title',
              year: '2023',
              posterUrl: '',
              rating: 8.5,
              genre: 'Action, Sci-Fi',
              director: 'Director Name',
              plot: 'Movie plot description',
              cast: ['Actor 1', 'Actor 2'],
            ),
          );

          return CustomScrollView(
            slivers: [
              // App Bar with Back Button
              SliverAppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.share, color: Colors.white),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.bookmark_border, color: Colors.white),
                    onPressed: () {},
                  ),
                ],
              ),

              // Movie Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Movie Title
                      Text(
                        'MARVEL STUDIOS',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withOpacity(0.8),
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        movie.title.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: AppColors.primary,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text('Watch Trailer'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.white.withOpacity(0.3)),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.star, color: AppColors.gold, size: 20),
                                const SizedBox(width: 8),
                                Text(
                                  'IL 26',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),
                      Text(
                        'IN DETECTIVE COMICS, FEATURED IN THE #1 ANIME MOVIE REVIEW',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Movie Details
              SliverToBoxAdapter(
                child: Container(
                  margin: const EdgeInsets.only(top: 32),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Movie Info
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    movie.title,
                                    style: AppTextStyles.heading2,
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.primary,
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          'UA16+',
                                          style: AppTextStyles.caption.copyWith(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        'English',
                                        style: AppTextStyles.bodySmall,
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        '2 hr 18 min',
                                        style: AppTextStyles.bodySmall,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.favorite_border,
                              color: AppColors.primary,
                              size: 32,
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),

                        // Plot
                        Text(
                          movie.plot ?? 'No plot available.',
                          style: AppTextStyles.bodyMedium.copyWith(
                            height: 1.6,
                            color: AppColors.textSecondary,
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Cast Section
                        if (movie.cast != null && movie.cast!.isNotEmpty) ...[
                          Text(
                            'Cast',
                            style: AppTextStyles.heading4,
                          ),
                          const SizedBox(height: 16),
                          ...movie.cast!.take(4).map((actor) {
                            final cast = Cast.fromActorString('$actor as Character');
                            return _buildCastMember(cast.name, cast.character);
                          }).toList(),
                          const SizedBox(height: 32),
                        ],

                        // Schedule Section
                        Text(
                          'Schedule',
                          style: AppTextStyles.heading4,
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 100,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: _schedules.length,
                            separatorBuilder: (_, __) => const SizedBox(width: 12),
                            itemBuilder: (context, index) {
                              final schedule = _schedules[index];
                              return ScheduleItem(
                                day: schedule.day,
                                time: schedule.time,
                                isSelected: _selectedScheduleIndex == index,
                                onTap: () {
                                  setState(() {
                                    _selectedScheduleIndex = index;
                                  });
                                },
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Book Now Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => BookingScreen(
                                    movieId: movie.id,
                                    movieTitle: movie.title,
                                    moviePoster: movie.posterUrl ?? '',
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 18),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              'BOOK NOW',
                              style: AppTextStyles.buttonLarge.copyWith(
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Next Trailer
                        Center(
                          child: TextButton(
                            onPressed: () {},
                            child: Text(
                              'Next Trailer',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCastMember(String name, String role) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(25),
            ),
            child: const Icon(
              Icons.person,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  role,
                  style: AppTextStyles.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScheduleItemData {
  final String day;
  final String time;

  ScheduleItemData({required this.day, required this.time});
}