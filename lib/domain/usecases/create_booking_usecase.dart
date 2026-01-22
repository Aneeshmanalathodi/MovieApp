import 'package:movieexplorer/domain/repo/movie_repository.dart';

import '../entities/booking_entity.dart';

class CreateBookingUseCase {
  final MovieRepository repository;

  CreateBookingUseCase(this.repository);

  Future<void> call(BookingEntity booking) async {
    return await repository.createBooking(booking);
  }
}