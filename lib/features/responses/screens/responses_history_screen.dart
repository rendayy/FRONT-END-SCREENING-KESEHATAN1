import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/response_provider.dart';
import 'package:screening_kesehatan_android/widgets/common_widgets.dart';

class ResponsesHistoryScreen extends StatefulWidget {
  const ResponsesHistoryScreen({Key? key}) : super(key: key);

  @override
  State<ResponsesHistoryScreen> createState() => _ResponsesHistoryScreenState();
}

class _ResponsesHistoryScreenState extends State<ResponsesHistoryScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<ResponseProvider>().getResponses();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Respons')),
      body: Consumer<ResponseProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const LoadingWidget(message: 'Memuat riwayat respons...');
          }

          if (provider.errorMessage != null) {
            return AppErrorWidget(
              message: provider.errorMessage!,
              onRetry: () => provider.getResponses(),
            );
          }

          if (provider.responses.isEmpty) {
            return const EmptyWidget(
              message: 'Anda belum memiliki riwayat respons',
              icon: Icons.assignment_outlined,
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.responses.length,
            itemBuilder: (context, index) {
              final response = provider.responses[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: Icon(
                    Icons.assignment,
                    color: Theme.of(context).primaryColor,
                  ),
                  title: Text(
                    response['questionnaire']?['title'] ??
                        'Kuesioner #${response['id']}',
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(
                        'ID: ${response['id']}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      if (response['risk_level'] != null) ...[
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: _getRiskLevelColor(
                              response['risk_level'],
                            ).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'Level: ${response['risk_level']}',
                            style: TextStyle(
                              fontSize: 12,
                              color: _getRiskLevelColor(response['risk_level']),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.grey,
                  ),
                  onTap: () {
                    Navigator.of(
                      context,
                    ).pushNamed('/response-detail', arguments: response['id']);
                  },
                ),
              );
            },
          );
        },
      ),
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
