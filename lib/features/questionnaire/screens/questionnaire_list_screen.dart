import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/questionnaire_provider.dart';
import 'package:screening_kesehatan_android/widgets/common_widgets.dart';

class QuestionnaireListScreen extends StatefulWidget {
  const QuestionnaireListScreen({Key? key}) : super(key: key);

  @override
  State<QuestionnaireListScreen> createState() =>
      _QuestionnaireListScreenState();
}

class _QuestionnaireListScreenState extends State<QuestionnaireListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<QuestionnaireProvider>().getQuestionnaires();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kuesioner')),
      body: Consumer<QuestionnaireProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const LoadingWidget(message: 'Memuat kuesioner...');
          }

          if (provider.errorMessage != null) {
            return AppErrorWidget(
              message: provider.errorMessage!,
              onRetry: () => provider.getQuestionnaires(),
            );
          }

          if (provider.questionnaires.isEmpty) {
            return const EmptyWidget(
              message: 'Tidak ada kuesioner tersedia',
              icon: Icons.description_outlined,
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.questionnaires.length,
            itemBuilder: (context, index) {
              final questionnaire = provider.questionnaires[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(questionnaire['title'] ?? 'Kuesioner'),
                  subtitle: Text(
                    questionnaire['description'] ?? 'Tidak ada deskripsi',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.of(context).pushNamed(
                      '/questionnaire-detail',
                      arguments: questionnaire['id'],
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
