import 'package:click_and_fish/core/entities/feedback_request.dart';
import 'package:click_and_fish/features/publish/domain/repositories/publish_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';

class SubmitFeedback extends UseCase<Null, FeedbackRequest> {
  SubmitFeedback({required this.repository});

  final PublishRepository repository;

  @override
  Future<Either<Failure, Null>> call(FeedbackRequest params) async {
    return repository.submitFeedback(params);
  }
}
