import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/response_provider.dart';
import 'package:screening_kesehatan_android/widgets/common_widgets.dart';

class ResponseDetailScreen extends StatefulWidget {
  final int responseId;

  const ResponseDetailScreen({Key? key, required this.responseId})
    : super(key: key);

  @override
  State<ResponseDetailScreen> createState() => _ResponseDetailScreenState();
}

class _ResponseDetailScreenState extends State<ResponseDetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<ResponseProvider>().getResponseDetail(widget.responseId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Respons')),
      body: Consumer<ResponseProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const LoadingWidget(message: 'Memuat detail respons...');
          }

          if (provider.errorMessage != null) {
            return AppErrorWidget(
              message: provider.errorMessage!,
              onRetry: () => provider.getResponseDetail(widget.responseId),
            );
          }

          final response = provider.selectedResponse;
          if (response == null) {
            return const EmptyWidget(message: 'Respons tidak ditemukan');
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          response['questionnaire']?['title'] ?? 'Kuesioner',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 12),
                        _buildInfoRow('ID Respons', response['id'].toString()),
                        const SizedBox(height: 8),
                        _buildInfoRow('Tanggal', response['created_at'] ?? '-'),
                        if (response['risk_level'] != null) ...[
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Level Risiko'),
                              Chip(
                                label: Text(response['risk_level'].toString()),
                                backgroundColor: _getRiskLevelColor(
                                  response['risk_level'],
                                ).withOpacity(0.3),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Jawaban Anda',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                _buildAnswers(context, response),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(
                        '/recommendations',
                        arguments: widget.responseId,
                      );
                    },
                    child: const Text('Lihat Rekomendasi'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildAnswers(BuildContext context, Map<String, dynamic> response) {
    final answers = response['answers'];

    if (answers == null || (answers is List && answers.isEmpty)) {
      return const EmptyWidget(
        message: 'Tidak ada jawaban',
        icon: Icons.help_outline,
      );
    }

    List<dynamic> answersList;
    if (answers is List) {
      answersList = answers;
    } else if (answers is Map) {
      answersList = answers.entries
          .map((e) => {'question': e.key, 'answer': e.value})
          .toList();
    } else {
      return const EmptyWidget(message: 'Format jawaban tidak valid');
    }

    return Column(
      children: List.generate(answersList.length, (index) {
        final answer = answersList[index];
        String questionText = 'Pertanyaan';
        String answerText = '';

        if (answer is Map) {
          questionText = answer['question']?.toString() ?? 'Pertanyaan';
          answerText = answer['answer']?.toString() ?? '-';
        } else {
          answerText = answer.toString();
        }

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  questionText,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.grey),
                ),
                const SizedBox(height: 4),
                Text(
                  answerText,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Color _getRiskLevelColor(dynamic riskLevel) {
    final level = riskLevel?.toString().toLowerCase() ?? '';
    switch (level) {
      case 'high':
      case 'tinggi':
        return Colors.red;
      case 'medium':
      case 'sedang':
        return Colors.orange;
      case 'low':
      case 'rendah':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
