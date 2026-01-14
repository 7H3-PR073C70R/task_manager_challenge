import 'package:task_manager_challenge/src/core/error/failure.dart';
import 'package:task_manager_challenge/src/core/utils/either.dart';
import 'package:task_manager_challenge/src/core/utils/use_case.dart';
import 'package:task_manager_challenge/src/features/task_manager/domain/entity/label/create_task_label_entity.dart';
import 'package:task_manager_challenge/src/features/task_manager/domain/entity/label/task_label_entity.dart';
import 'package:task_manager_challenge/src/features/task_manager/domain/repositories/task_manager_repository.dart';

class UpdateTaskLabelUseCase
    implements UseCase<TaskLabelEntity, CreateTaskLabelEntity> {
  const UpdateTaskLabelUseCase(this._repository);
  final TaskManagerRepository _repository;

  @override
  Future<Either<Failure, TaskLabelEntity>> call(CreateTaskLabelEntity param) {
    return _repository.updateTaskLabel(param);
  }
}
