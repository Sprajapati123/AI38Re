import 'package:ai38re/bloc/image/image_bloc.dart';
import 'package:ai38re/bloc/product/product_bloc.dart';
import 'package:ai38re/constants/colors.dart';
import 'package:ai38re/repo/image_repo.dart';
import 'package:ai38re/repo/image_repo_impl.dart';
import 'package:ai38re/repo/product_repo.dart';
import 'package:ai38re/repo/product_repo_impl.dart';
import 'package:ai38re/view/home_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ProductRepo>(create: (_) => ProductRepoImpl()),
        RepositoryProvider<ImageRepo>(create: (_) => ImageRepoImpl()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                ProductBloc(productRepo: context.read<ProductRepo>()),
          ),
          BlocProvider(
            create: (context) =>
                ImageBloc(imageRepo: context.read<ImageRepo>()),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(colorScheme: .fromSeed(seedColor: black)),
          home: HomeScreen(),
        ),
      ),
    );
  }
}
