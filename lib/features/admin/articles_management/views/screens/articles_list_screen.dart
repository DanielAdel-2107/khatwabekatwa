import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/features/admin/articles_management/view_models/articles_management_cubit/articles_management_cubit.dart';
import 'package:khatwabekatwa/features/admin/articles_management/views/widgets/articles_list_body.dart';

class ArticlesListScreen extends StatelessWidget {
  const ArticlesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ArticlesManagementCubit()..getArticles(),
      child: const Scaffold(
        backgroundColor: Color(0xFFF8F9FB),
        body: ArticlesListBody(),
      ),
    );
  }
}
