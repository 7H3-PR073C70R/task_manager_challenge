import 'package:task_manager_challenge/src/core/error/failure.dart';
import 'package:task_manager_challenge/src/core/utils/either.dart';
import 'package:task_manager_challenge/src/core/utils/use_case.dart';
import 'package:task_manager_challenge/src/features/task_manager/domain/repositories/task_manager_repository.dart';

class DeleteTaskLabelUseCase implements UseCase<void, String> {
  const DeleteTaskLabelUseCase(this._repository);
  final TaskManagerRepository _repository;

  @override
  Future<Either<Failure, void>> call(String param) {
    return _repository.deleteTaskLabel(param);
  }
}
