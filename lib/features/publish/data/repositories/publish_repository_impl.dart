import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/models/feedback_request_model.dart';
import 'package:click_and_fish/core/models/trip_request_model.dart';
import 'package:click_and_fish/core/models/trip_type_model.dart';
import 'package:click_and_fish/core/models/user_details_model.dart';
import 'package:click_and_fish/features/publish/data/data_sources/publish_local_data_source.dart';
import 'package:click_and_fish/features/publish/data/data_sources/publish_remote_data_source.dart';
import 'package:click_and_fish/features/publish/domain/repositories/publish_repository.dart';
import 'package:dartz/dartz.dart';

class PublishRepositoryImpl implements PublishRepository {
  final PublishRemoteDataSource remoteDataSource;
  final PublishLocalDataSource localDataSource;

  PublishRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, Null>> markOptionalInformation() async {
    try {
      await localDataSource.markOptionalInformation();

      return Right(null);
    } on Exception catch (_) {
      return Left(LocalDBFailure());
    }
  }

  @override
  Future<Either<Failure, bool>> checkOptionalInformation() async {
    try {
      final result = await localDataSource.checkOptionalInformation();

      return Right(result);
    } on Exception catch (_) {
      return Left(LocalDBFailure());
    }
  }

  @override
  Future<Either<Failure, List<TripTypeModel>>> fetchFishingTypes() async {
    try {
      final result = await remoteDataSource.fetchFishingTypes();

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, String>> submitTripForm(TripRequestModel request) async {
    try {
      final id = await remoteDataSource.submitTripForm(request);

      return Right(id);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Null>> submitFeedback(FeedbackRequestModel feedback) async {
    try {
      await remoteDataSource.submitFeedback(feedback);

      return Right(null);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, UserDetailsModel>> retrieveUserDetails() async {
    try {
      final response = await remoteDataSource.retrieveUserDetails();

      return Right(response);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }
}
