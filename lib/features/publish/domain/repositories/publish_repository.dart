import 'package:click_and_fish/core/entities/feedback_request.dart';
import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/entities/trip_type.dart';
import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:dartz/dartz.dart';

abstract class PublishRepository {
  Future<Either<Failure, Null>> markOptionalInformation();

  Future<Either<Failure, bool>> checkOptionalInformation();

  Future<Either<Failure, List<TripType>>> fetchFishingTypes();

  Future<Either<Failure, String>> submitTripForm(TripRequest request);

  Future<Either<Failure, Null>> submitFeedback(FeedbackRequest feedback);

  Future<Either<Failure, UserDetails>> retrieveUserDetails();
}
