import 'package:task_manager_challenge/bootstrap.dart';
import 'package:task_manager_challenge/src/app/page/app.dart';
import 'package:task_manager_challenge/src/core/enums/enums.dart';

Future<void> main() {
  return bootstrap(
    builder: App.new,
    environment: Environment.development,
  );
}
