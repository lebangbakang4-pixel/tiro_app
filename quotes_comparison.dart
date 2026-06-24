import 'package:flutter/material.dart';
import '../theme/colors.dart';

class QuotesComparison extends StatefulWidget {
  const QuotesComparison({super.key});

  @override
  State<QuotesComparison> createState() => _QuotesComparisonState();
}

class _QuotesComparisonState extends State<QuotesComparison> {
  int? selectedQuote;

  final List<Map<String, dynamic>> quotes = [
    {
      'worker': 'John Plumbing',
      'rating': 4.8,
      'price': 500,
      'eta': '1 day',
      'experience': '5 years',
    },
    {
      'worker': 'Mike Services',
      'rating': 4.5,
      'price': 450,
      'eta': '2 days',
      'experience': '3 years',
    },
    {
      'worker': 'Sarah Repairs',
      'rating': 4.9,
      'price': 650,
      'eta': 'Same day',
      'experience': '8 years',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.onyxSurface,
        elevation: 0,
        title: const Text('Compare Quotes', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: quotes.length,
        itemBuilder: (context, index) {
          final quote = quotes[index];
          final isSelected = selectedQuote == index;

          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: AppColors.onyxSurface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.onyxBorder,
                width: isSelected ? 2 : 1,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      )
                    ]
                  : [],
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => setState(() => selectedQuote = index),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: AppColors.primary.withOpacity(0.1),
                          child: Text(
                            quote['worker'][0],
                            style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                quote['worker'],
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.star, color: AppColors.warning, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    quote['rating'].toString(),
                                    style: const TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Text(
                          'BWP ${quote['price']}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        _buildInfoItem(Icons.access_time, 'ETA', quote['eta']),
                        const SizedBox(width: 24),
                        _buildInfoItem(Icons.work_outline, 'Experience', quote['experience']),
                      ],
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Selected ${quote['worker']} for your job!')),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isSelected ? AppColors.primary : AppColors.onyxBorder,
                          foregroundColor: isSelected ? AppColors.onyx : AppColors.textPrimary,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Select Worker', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.textSecondary),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 10)),
            Text(value, style: const TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }
}
