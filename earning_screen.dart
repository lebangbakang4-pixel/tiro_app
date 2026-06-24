import 'package:flutter/material.dart';
import '../theme/colors.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  final List<Map<String, Object>> _monthlyData = const [
    {"month": "Jan", "value": 2800, "label": "BWP2.8K"},
    {"month": "Feb", "value": 3200, "label": "BWP3.2K"},
    {"month": "Mar", "value": 2900, "label": "BWP2.9K"},
    {"month": "Apr", "value": 3800, "label": "BWP3.8K"},
    {"month": "May", "value": 3600, "label": "BWP3.6K"},
    {"month": "Jun", "value": 4200, "label": "BWP4.2K"},
  ];

  final List<Map<String, String>> _recentPayments = const [
    {"title": "Kitchen sink repair", "client": "Mpho Tau", "date": "10 Jun", "amount": "BWP 350", "status": "Paid"},
    {"title": "Water heater", "client": "Neo Segwabe", "date": "8 Jun", "amount": "BWP 800", "status": "Paid"},
    {"title": "Tap repair", "client": "Boitumelo Sefako", "date": "5 Jun", "amount": "BWP 200", "status": "Paid"},
    {"title": "Pipe replacement", "client": "Kago Letsholo", "date": "2 Jun", "amount": "BWP 600", "status": "Paid"},
  ];

  @override
  Widget build(BuildContext context) {
    final double maxValue = _monthlyData
        .map((m) => m["value"] as int)
        .reduce((a, b) => a > b ? a : b)
        .toDouble();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: AppColors.onyxSurface,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                padding: const EdgeInsets.fromLTRB(24, 60, 24, 20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryDark],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text("Total Earnings", style: TextStyle(color: Colors.white, fontSize: 16)),
                    const SizedBox(height: 4),
                    const Text(
                      "BWP 4,200",
                      style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.trending_up, color: Colors.white, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          "+12% vs last month",
                          style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _buildStatItem("12", "Jobs Done", AppColors.primary),
                      const SizedBox(width: 12),
                      _buildStatItem("BWP 350", "Avg/Job", AppColors.success),
                      const SizedBox(width: 12),
                      _buildStatItem("BWP 28K", "This Year", AppColors.accent),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const Text("Monthly Overview", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  const SizedBox(height: 24),
                  Container(
                    height: 180,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.onyxSurface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.onyxBorder),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: _monthlyData.map((data) {
                        final bool isCurrent = data["month"] == "Jun";
                        final double barHeight = (data["value"] as int) / maxValue * 100;
                        return Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                height: barHeight,
                                margin: const EdgeInsets.symmetric(horizontal: 6),
                                decoration: BoxDecoration(
                                  color: isCurrent ? AppColors.primary : AppColors.primary.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                data["month"] as String,
                                style: TextStyle(
                                  color: isCurrent ? AppColors.primary : AppColors.textSecondary,
                                  fontSize: 12,
                                  fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text("Recent Payments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  const SizedBox(height: 16),
                  ..._recentPayments.map((payment) => _buildPaymentCard(payment)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.onyxSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.onyxBorder),
        ),
        child: Column(
          children: [
            Text(value, style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentCard(Map<String, String> payment) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.onyxSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.onyxBorder),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.payments_outlined, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(payment["title"]!, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
                Text("${payment["client"]} • ${payment["date"]}", style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(payment["amount"]!, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text("Paid", style: TextStyle(color: AppColors.success, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
