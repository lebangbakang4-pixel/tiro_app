import 'package:flutter/material.dart';
import '../theme/colors.dart';
import 'client_bookings.dart';
import '../screens/chat_screen.dart';

class WorkerProfile extends StatefulWidget {
  final String workerName;
  final String role;
  final double rating;
  final int reviews;

  const WorkerProfile({
    super.key,
    this.workerName = "Kgosi Modise",
    this.role = "Professional Plumber",
    this.rating = 4.8,
    this.reviews = 127,
  });

  @override
  State<WorkerProfile> createState() => _WorkerProfileState();
}

class _WorkerProfileState extends State<WorkerProfile> {
  bool _isVerified = true;

  @override
  Widget build(BuildContext context) {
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
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.primary.withOpacity(0.5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: AppColors.onyxSurface,
                    child: Text(
                      widget.workerName[0],
                      style: const TextStyle(fontSize: 40, color: AppColors.primary, fontWeight: FontWeight.bold),
                    ),
                  ),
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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                widget.workerName,
                                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                              ),
                              const SizedBox(width: 8),
                              if (_isVerified) const Icon(Icons.verified, color: AppColors.primary, size: 20),
                            ],
                          ),
                          Text(widget.role, style: const TextStyle(color: AppColors.textSecondary, fontSize: 16)),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.star, color: AppColors.primary, size: 18),
                            const SizedBox(width: 4),
                            Text(
                              widget.rating.toString(),
                              style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem(Icons.location_on_outlined, "Gaborone"),
                      _buildStatItem(Icons.work_outline, "8 Years"),
                      _buildStatItem(Icons.payments_outlined, "150/hr"),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const Text("About Me", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  const SizedBox(height: 12),
                  const Text(
                    "I am a certified professional plumber with over 8 years of experience in residential and commercial plumbing. I specialize in leak repairs, bathroom fittings, and solar water heater installations.",
                    style: TextStyle(color: AppColors.textSecondary, height: 1.5),
                  ),
                  const SizedBox(height: 32),
                  const Text("Skills", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: ["Pipe Repair", "Bathroom Fitting", "Water Heaters", "Drainage", "Emergency Services"]
                        .map((skill) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: AppColors.onyxSurface,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: AppColors.onyxBorder),
                              ),
                              child: Text(skill, style: const TextStyle(color: AppColors.textPrimary, fontSize: 13)),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Reviews", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                      Text("${widget.reviews} reviews", style: const TextStyle(color: AppColors.primary, fontSize: 14)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildReviewCard("Mpho Tau", 5, "Excellent service, very professional and arrived on time."),
                  _buildReviewCard("Lesego Kgosi", 4, "Good work on the kitchen sink. Highly recommended."),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
        decoration: BoxDecoration(
          color: AppColors.onyxSurface,
          border: Border(top: BorderSide(color: AppColors.onyxBorder)),
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ChatScreen(workerName: widget.workerName)),
                  );
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text("Message"),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookingScreen(workerName: widget.workerName),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text("Book Now"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary, size: 24),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildReviewCard(String name, int rating, String comment) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.onyxSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.onyxBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              Row(
                children: List.generate(5, (index) => Icon(
                  index < rating ? Icons.star : Icons.star_border,
                  color: AppColors.primary,
                  size: 14,
                )),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(comment, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
        ],
      ),
    );
  }
}
