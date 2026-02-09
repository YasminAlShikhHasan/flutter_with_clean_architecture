import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean/features/productes/presentation/bloc/cubit/pruduct_cubit_cubit.dart';
import 'package:flutter_clean/features/productes/presentation/pages/get_all_productes_page.dart';
import 'package:flutter_clean/injectable.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  // await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // create: (_) => di.sl<PruductCubit>(),
      create: (_)=> getIt<PruductCubit>(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: GetAllProductesPage(),
      ),
    );
  }
}
