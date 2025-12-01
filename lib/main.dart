import 'package:auth_flow_clean_architecture/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:auth_flow_clean_architecture/router.dart';
import 'package:flutter/material.dart';

import 'package:auth_flow_clean_architecture/core/dependency injection/injection_container.dart' as di;
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return BlocProvider(
      create: (_)=>di.sl<AuthBloc>(),
      child: Builder(builder: (context){
        final authBloc = context.read<AuthBloc>();
        final appRouter = AppRouter(authBloc: authBloc);

        return MaterialApp.router(
          title: "Auth Clean Architecture App",
          routerConfig: appRouter.router,
          debugShowCheckedModeBanner: false,
        );
      }),
    );
  }
}

