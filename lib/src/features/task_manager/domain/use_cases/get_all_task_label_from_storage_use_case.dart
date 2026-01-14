import 'package:task_manager_challenge/src/core/error/failure.dart';
import 'package:task_manager_challenge/src/core/utils/either.dart';
import 'package:task_manager_challenge/src/core/utils/use_case.dart';
import 'package:task_manager_challenge/src/features/task_manager/domain/entity/label/task_label_entity.dart';
import 'package:task_manager_challenge/src/features/task_manager/domain/repositories/task_manager_repository.dart';

class GetAllTaskLabelFromStorageUseCase
    implements UseCase<List<TaskLabelEntity>, NoParams> {
  const GetAllTaskLabelFromStorageUseCase(this._repository);
  final TaskManagerRepository _repository;

  @override
  Future<Either<Failure, List<TaskLabelEntity>>> call(
    NoParams param,
  ) {
    return _repository.getAllTaskLabelFromStorage();
  }
}
