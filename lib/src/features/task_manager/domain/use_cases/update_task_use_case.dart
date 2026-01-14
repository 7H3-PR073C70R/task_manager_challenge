import 'package:task_manager_challenge/src/core/error/failure.dart';
import 'package:task_manager_challenge/src/core/utils/either.dart';
import 'package:task_manager_challenge/src/core/utils/use_case.dart';
import 'package:task_manager_challenge/src/features/task_manager/domain/entity/task/create_task_entity.dart';
import 'package:task_manager_challenge/src/features/task_manager/domain/entity/task/task_entity.dart';
import 'package:task_manager_challenge/src/features/task_manager/domain/repositories/task_manager_repository.dart';

class UpdateTaskUseCase implements UseCase<TaskEntity, CreateTaskEntity> {
  const UpdateTaskUseCase(this._repository);
  final TaskManagerRepository _repository;

  @override
  Future<Either<Failure, TaskEntity>> call(CreateTaskEntity param) {
    return _repository.updateTask(param);
  }
}
