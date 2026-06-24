import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../screens/leave_review_screen.dart';

class MyJobsScreen extends StatefulWidget {
  final bool embedded;

  const MyJobsScreen({super.key, this.embedded = false});

  @override
  State<MyJobsScreen> createState() => _MyJobsScreenState();
}

class _MyJobsScreenState extends State<MyJobsScreen> {
  String _selectedTab = "Pending";

  final List<Map<String, String>> _allJobs = [
    {
      "title": "Kitchen sink leak",
      "client": "Mpho Tau",
      "location": "Block 9, Gaborone",
      "date": "12 Jun 2026",
      "price": "BWP 350",
      "status": "Pending",
    },
    {
      "title": "Bathroom plumbing",
      "client": "Lesego Kgosi",
      "location": "Mogoditshane",
      "date": "13 Jun 2026",
      "price": "BWP 400",
      "status": "Pending",
    },
    {
      "title": "Water heater install",
      "client": "Boipelo R.",
      "location": "Tlokweng",
      "date": "10 Jun 2026",
      "price": "BWP 600",
      "status": "Accepted",
    },
    {
      "title": "Drainage repair",
      "client": "Otto M.",
      "location": "Gaborone West",
      "date": "8 Jun 2026",
      "price": "BWP 450",
      "status": "In Progress",
    },
  ];

  final List<String> _tabs = const [
    "Pending",
    "Accepted",
    "In Progress",
    "Completed",
  ];

  int _countFor(String status) =>
      _allJobs.where((job) => job["status"] == status).length;

  List<Map<String, String>> get _filteredJobs =>
      _allJobs.where((job) => job["status"] == _selectedTab).toList();

  @override
  Widget build(BuildContext context) {
    final content = Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _tabs.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final String tab = _tabs[index];
                final bool selected = tab == _selectedTab;
                final int count = _countFor(tab);

                return GestureDetector(
                  onTap: () => setState(() => _selectedTab = tab),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: selected ? AppColors.primary : AppColors.onyxSurface,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: selected ? AppColors.primary : AppColors.onyxBorder,
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(
                          tab,
                          style: TextStyle(
                            color: selected ? AppColors.onyx : AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        if (count > 0) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: selected ? AppColors.onyx.withOpacity(0.2) : AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              "$count",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: selected ? AppColors.onyx : AppColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        Expanded(
          child: _filteredJobs.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.work_off_outlined, size: 64, color: AppColors.textMuted),
                      const SizedBox(height: 16),
                      Text(
                        "No ${_selectedTab.toLowerCase()} jobs",
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 16),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  itemCount: _filteredJobs.length,
                  itemBuilder: (context, index) {
                    final job = _filteredJobs[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.onyxSurface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.onyxBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  job["title"]!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                              Text(
                                job["price"]!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: AppColors.success,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Client: ${job["client"]}",
                            style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              const Icon(Icons.location_on_outlined, size: 16, color: AppColors.primary),
                              const SizedBox(width: 6),
                              Text(job["location"]!, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                              const SizedBox(width: 20),
                              const Icon(Icons.calendar_today_outlined, size: 16, color: AppColors.primary),
                              const SizedBox(width: 6),
                              Text(job["date"]!, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                            ],
                          ),
                          if (_selectedTab == "Pending") ...[
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.success,
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                    ),
                                    child: const Text("Accept & Quote"),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () {
                                      setState(() => _allJobs.remove(job));
                                    },
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: AppColors.error,
                                      side: const BorderSide(color: AppColors.error),
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                    ),
                                    child: const Text("Decline"),
                                  ),
                                ),
                              ],
                            ),
                          ],
                          if (_selectedTab == "Completed") ...[
                            const SizedBox(height: 20),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => LeaveReviewScreen(
                                        workerName: job["client"]!,
                                        serviceType: job["title"]!,
                                        revieweeIsClient: true,
                                      ),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.star_outline, size: 18),
                                label: const Text("Rate Client"),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.primary,
                                  side: const BorderSide(color: AppColors.primary),
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: widget.embedded
          ? AppBar(
              backgroundColor: AppColors.onyxSurface,
              elevation: 0,
              title: const Text("My Jobs", style: TextStyle(fontWeight: FontWeight.bold)),
              automaticallyImplyLeading: false,
            )
          : AppBar(
              backgroundColor: AppColors.onyxSurface,
              elevation: 0,
              title: const Text("My Jobs", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
      body: SafeArea(child: content),
    );
  }
}