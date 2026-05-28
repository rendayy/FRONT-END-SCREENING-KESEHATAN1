import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/questionnaire_provider.dart';
import '../../responses/providers/response_provider.dart';
import 'package:screening_kesehatan_android/widgets/common_widgets.dart';

class QuestionnaireDetailScreen extends StatefulWidget {
  final int questionnaireId;

  const QuestionnaireDetailScreen({Key? key, required this.questionnaireId})
    : super(key: key);

  @override
  State<QuestionnaireDetailScreen> createState() =>
      _QuestionnaireDetailScreenState();
}

class _QuestionnaireDetailScreenState extends State<QuestionnaireDetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<QuestionnaireProvider>().getQuestionnaireDetail(
        widget.questionnaireId,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        context.read<ResponseProvider>().clearAnswers();
        return true;
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Detail Kuesioner')),
        body: Consumer<QuestionnaireProvider>(
          builder: (context, questionnaireProvider, _) {
            if (questionnaireProvider.isLoading) {
              return const LoadingWidget(message: 'Memuat kuesioner...');
            }

            if (questionnaireProvider.errorMessage != null) {
              return AppErrorWidget(
                message: questionnaireProvider.errorMessage!,
                onRetry: () => questionnaireProvider.getQuestionnaireDetail(
                  widget.questionnaireId,
                ),
              );
            }

            final questionnaire = questionnaireProvider.selectedQuestionnaire;
            if (questionnaire == null) {
              return const EmptyWidget(message: 'Kuesioner tidak ditemukan');
            }

            return Consumer<ResponseProvider>(
              builder: (context, responseProvider, _) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        questionnaire['title'] ?? 'Kuesioner',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        questionnaire['description'] ?? '',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 24),
                      _buildQuestions(
                        context,
                        questionnaire['questions'] ?? [],
                        responseProvider,
                      ),
                      const SizedBox(height: 24),
                      if (responseProvider.errorMessage != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.red.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              responseProvider.errorMessage!,
                              style: const TextStyle(color: Colors.red),
                            ),
                          ),
                        ),
                      CustomButton(
                        label: 'Kirim Respons',
                        isLoading: responseProvider.isLoading,
                        onPressed: () async {
                          final authProvider = context.read<AuthProvider>();
                          final userId = authProvider.currentUser?['id'];

                          if (userId is! int) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'User belum login atau tidak valid',
                                ),
                              ),
                            );
                            return;
                          }

                          final riskLevel = _calculateRiskLevel(
                            questionnaire['questions'] ?? [],
                            responseProvider.responseAnswers,
                          );

                          final success = await responseProvider.submitResponse(
                            widget.questionnaireId,
                            userId: userId,
                          );

                          if (success && mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Respons berhasil dikirim!'),
                              ),
                            );
                            Navigator.of(context).pushReplacementNamed(
                              '/recommendations',
                              arguments: riskLevel,
                            );
                          }
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildQuestions(
    BuildContext context,
    List<dynamic> questions,
    ResponseProvider responseProvider,
  ) {
    if (questions.isEmpty) {
      return const EmptyWidget(message: 'Tidak ada pertanyaan');
    }

    return Column(
      children: List.generate(questions.length, (index) {
        final question = questions[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: _buildQuestion(context, question, index + 1, responseProvider),
        );
      }),
    );
  }

  Widget _buildQuestion(
    BuildContext context,
    Map<String, dynamic> question,
    int questionNumber,
    ResponseProvider responseProvider,
  ) {
    final questionId = question['id'] ?? questionNumber;
    final questionText =
        question['question'] ??
        question['text'] ??
        'Pertanyaan $questionNumber';
    final rawType = (question['type'] ?? 'text').toString();
    final questionType = rawType == 'single' ? 'multiple_choice' : rawType;
    final options = question['options'] as List<dynamic>? ?? [];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pertanyaan $questionNumber',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 8),
            Text(questionText, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 16),
            if (questionType == 'multiple_choice' && options.isNotEmpty)
              Column(
                children: List.generate(options.length, (index) {
                  final option = options[index];
                  final optionId = option is Map ? option['id'] : index;
                  final optionText = option is Map
                      ? (option['text'] ?? option['label'] ?? option.toString())
                      : option.toString();

                  return RadioListTile(
                    title: Text(optionText),
                    value: optionId,
                    groupValue: responseProvider.responseAnswers[questionId],
                    onChanged: (value) {
                      responseProvider.setAnswer(questionId, value);
                    },
                    contentPadding: EdgeInsets.zero,
                  );
                }),
              )
            else if (questionType == 'text')
              TextField(
                decoration: InputDecoration(
                  hintText: 'Masukkan jawaban Anda',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onChanged: (value) {
                  responseProvider.setAnswer(questionId, value);
                },
              )
            else if (questionType == 'scale')
              Slider(
                value: (responseProvider.responseAnswers[questionId] ?? 1)
                    .toDouble(),
                min: 1,
                max: 10,
                divisions: 9,
                label: (responseProvider.responseAnswers[questionId] ?? 1)
                    .toString(),
                onChanged: (value) {
                  responseProvider.setAnswer(questionId, value.toInt());
                },
              ),
          ],
        ),
      ),
    );
  }

  String _calculateRiskLevel(
    List<dynamic> questions,
    Map<int, dynamic> answers,
  ) {
    var totalScore = 0;

    for (final item in questions) {
      if (item is! Map) continue;
      final questionId = item['id'];
      if (questionId is! int) continue;

      final answer = answers[questionId];
      if (answer == null) continue;

      final questionType = (item['type'] ?? '').toString();
      final options = item['options'] as List<dynamic>? ?? [];

      if (answer is int) {
        final score = _findOptionScore(options, answer);
        if (score != null) {
          totalScore += score;
        }
      } else if (answer is num && questionType == 'scale') {
        totalScore += answer.toInt();
      }
    }

    return _mapRiskLevel(totalScore);
  }

  int? _findOptionScore(List<dynamic> options, int optionId) {
    for (final option in options) {
      if (option is! Map) continue;
      if (option['id'] == optionId && option['score'] is num) {
        return (option['score'] as num).toInt();
      }
    }
    return null;
  }

  String _mapRiskLevel(int score) {
    if (score >= 14) return 'high';
    if (score >= 7) return 'medium';
    return 'low';
  }
}
