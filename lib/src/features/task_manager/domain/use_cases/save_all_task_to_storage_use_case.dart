import 'package:task_manager_challenge/src/core/error/failure.dart';
import 'package:task_manager_challenge/src/core/utils/either.dart';
import 'package:task_manager_challenge/src/core/utils/use_case.dart';
import 'package:task_manager_challenge/src/features/task_manager/domain/entity/task/task_entity.dart';
import 'package:task_manager_challenge/src/features/task_manager/domain/repositories/task_manager_repository.dart';

class SaveAllTaskToStorageUseCase implements UseCase<void, List<TaskEntity>> {
  const SaveAllTaskToStorageUseCase(this._repository);
  final TaskManagerRepository _repository;

  @override
  Future<Either<Failure, void>> call(List<TaskEntity> param) {
    return _repository.saveAllTaskToStorage(param);
  }
}
