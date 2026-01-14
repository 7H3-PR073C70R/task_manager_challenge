import 'package:task_manager_challenge/src/core/error/failure.dart';
import 'package:task_manager_challenge/src/core/utils/either.dart';
import 'package:task_manager_challenge/src/core/utils/use_case.dart';
import 'package:task_manager_challenge/src/features/task_manager/domain/entity/task/task_entity.dart';
import 'package:task_manager_challenge/src/features/task_manager/domain/repositories/task_manager_repository.dart';

class GetAllActiveTaskFromStorageUseCase
    implements UseCase<List<TaskEntity>, NoParams> {
  const GetAllActiveTaskFromStorageUseCase(this._repository);
  final TaskManagerRepository _repository;

  @override
  Future<Either<Failure, List<TaskEntity>>> call(NoParams param) {
    return _repository.getAllActiveTaskFromStorage();
  }
}
