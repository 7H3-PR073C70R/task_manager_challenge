import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task_manager_challenge/src/app/router/app_router.dart';
import 'package:task_manager_challenge/src/core/themes/app_theme.dart';
import 'package:task_manager_challenge/src/features/task_manager/presentation/blocs/comment/comment_bloc.dart';
import 'package:task_manager_challenge/src/features/task_manager/presentation/blocs/label/label_bloc.dart';
import 'package:task_manager_challenge/src/features/task_manager/presentation/blocs/task/task_bloc.dart';
import 'package:task_manager_challenge/src/l10n/arb/app_localizations.dart';
import 'package:task_manager_challenge/src/shared/widgets/dismiss_keyboard.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => TaskBloc(),
        ),
        BlocProvider(
          create: (_) => LabelBloc(),
        ),
        BlocProvider(
          create: (_) => CommentBloc(),
        ),
      ],
      child: DismissKeyboard(
        child: ScreenUtilInit(
          designSize: const Size(375, 812),
          builder: (context, _) => MaterialApp.router(
            theme: AppTheme.light,
            debugShowCheckedModeBanner: false,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: appRouter,
          ),
        ),
      ),
    );
  }
}
