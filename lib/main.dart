import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:knovator_task/app/data/datasources/post_local_ds.dart';
import 'package:knovator_task/app/data/datasources/post_remote_ds.dart';
import 'package:knovator_task/app/data/repository/post_repository_impl.dart';
import 'package:knovator_task/app/presentation/bloc/post_bloc.dart';
import 'package:knovator_task/app/presentation/pages/post_list_page.dart';



void main() {
  final repo = PostRepositoryImpl(PostLocalDataSource(), PostRemoteDataSource());

  runApp(
    BlocProvider(
      create: (_) => PostBloc(repo)..add(LoadPosts()),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const PostListPage(),
    );
  }
}