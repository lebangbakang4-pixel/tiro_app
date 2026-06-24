import 'package:flutter/material.dart';
import '../theme/colors.dart';
import 'workers_profile_screen.dart';
import '../screens/notification_screen.dart';

class FindWorkersScreen extends StatefulWidget {
  const FindWorkersScreen({super.key});

  @override
  State<FindWorkersScreen> createState() => _FindWorkersScreenState();
}

class _FindWorkersScreenState extends State<FindWorkersScreen> {
  final TextEditingController _searchController = TextEditingController();
  String? _locationFilter;
  RangeValues _priceFilter = const RangeValues(0, 1000);

  static const List<String> _locations = [
    'Any location',
    'Gaborone',
    'Mogoditshane',
    'Tlokweng',
    'Francistown',
    'Maun',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openFilters() {
    String tempLocation = _locationFilter ?? 'Any location';
    RangeValues tempPrice = _priceFilter;

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.onyxSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Filter Workers", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  const SizedBox(height: 20),
                  const Text("Location", style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textSecondary, fontSize: 13)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _locations.map((loc) {
                      final selected = tempLocation == loc;
                      return GestureDetector(
                        onTap: () => setModalState(() => tempLocation = loc),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: selected ? AppColors.primary : AppColors.onyxRaised,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: selected ? AppColors.primary : AppColors.onyxBorder),
                          ),
                          child: Text(loc, style: TextStyle(color: selected ? AppColors.onyx : AppColors.textPrimary, fontSize: 13)),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    "Quote Price Range (BWP ${tempPrice.start.round()} - ${tempPrice.end.round()})",
                    style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textSecondary, fontSize: 13),
                  ),
                  RangeSlider(
                    values: tempPrice,
                    min: 0,
                    max: 2000,
                    divisions: 40,
                    activeColor: AppColors.primary,
                    inactiveColor: AppColors.onyxBorder,
                    labels: RangeLabels('${tempPrice.start.round()}', '${tempPrice.end.round()}'),
                    onChanged: (values) => setModalState(() => tempPrice = values),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _locationFilter = tempLocation == 'Any location' ? null : tempLocation;
                          _priceFilter = tempPrice;
                        });
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                      child: const Text("Apply Filters", style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  static const List<Map<String, Object>> _categories = [
    {'label': 'Plumbing', 'icon': Icons.plumbing_outlined, 'color': AppColors.primary},
    {'label': 'Electrical', 'icon': Icons.bolt_outlined, 'color': AppColors.warning},
    {'label': 'Cleaning', 'icon': Icons.cleaning_services_outlined, 'color': AppColors.accent},
    {'label': 'Painting', 'icon': Icons.format_paint_outlined, 'color': AppColors.primary},
    {'label': 'Carpentry', 'icon': Icons.handyman_outlined, 'color': AppColors.primary},
    {'label': 'Gardening', 'icon': Icons.grass_outlined, 'color': AppColors.success},
    {'label': 'Mechanics', 'icon': Icons.build_outlined, 'color': AppColors.error},
    {'label': 'Beauty', 'icon': Icons.spa_outlined, 'color': AppColors.accent},
    {'label': 'Tutoring', 'icon': Icons.local_library_outlined, 'color': AppColors.primary},
    {'label': 'Welders', 'icon': Icons.bolt_outlined, 'color': AppColors.warning},
    {'label': 'Bricklayers', 'icon': Icons.build_outlined, 'color': AppColors.error},
    {'label': 'Tilers', 'icon': Icons.bolt_outlined, 'color': AppColors.warning},
    {'label': 'Security Guards', 'icon': Icons.security_outlined, 'color': AppColors.error},
    {'label': 'Babysitters', 'icon': Icons.child_care_outlined, 'color': AppColors.success},
    {'label': 'Photographers', 'icon': Icons.photo_outlined, 'color': AppColors.accent},
    {'label': 'Event Decorators', 'icon': Icons.event_outlined, 'color': AppColors.primary},
  ];

  static const List<Map<String, String>> _popularWorkers = [
    {"name": "Kgosi Modise", "role": "Plumber", "rating": "4.8", "reviews": "127"},
    {"name": "Thato Serame", "role": "Electrician", "rating": "4.9", "reviews": "203"},
    {"name": "Lesego Moeng", "role": "Carpenter", "rating": "4.7", "reviews": "89"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            backgroundColor: AppColors.onyxSurface,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                padding: const EdgeInsets.fromLTRB(24, 60, 24, 20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.primary.withOpacity(0.7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text(
                      "Find Workers",
                      style: TextStyle(color: AppColors.onyx, fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, color: AppColors.onyx, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          "Gaborone, Botswana",
                          style: TextStyle(color: AppColors.onyx.withOpacity(0.7), fontSize: 14),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined, color: AppColors.onyx),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NotificationsScreen(
                        embedded: false,
                        audience: NotificationAudience.client,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(width: 12),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: AppColors.onyxSurface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.onyxBorder),
                          ),
                          child: TextField(
                            controller: _searchController,
                            style: const TextStyle(color: AppColors.textPrimary),
                            decoration: const InputDecoration(
                              hintText: 'Search for workers or services...',
                              hintStyle: TextStyle(color: AppColors.textMuted),
                              prefixIcon: Icon(Icons.search, color: AppColors.primary),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: _openFilters,
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: (_locationFilter != null) ? AppColors.primary : AppColors.onyxSurface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: (_locationFilter != null) ? AppColors.primary : AppColors.onyxBorder),
                          ),
                          child: Icon(Icons.tune, color: (_locationFilter != null) ? AppColors.onyx : AppColors.primary),
                        ),
                      ),
                    ],
                  ),
                  if (_locationFilter != null) ...[
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Chip(
                        label: Text("Location: $_locationFilter, BWP ${_priceFilter.start.round()}-${_priceFilter.end.round()}"),
                        backgroundColor: AppColors.onyxSurface,
                        side: BorderSide(color: AppColors.onyxBorder),
                        onDeleted: () => setState(() {
                          _locationFilter = null;
                          _priceFilter = const RangeValues(0, 1000);
                        }),
                      ),
                    ),
                  ],
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Featured Services",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CategoryWorkersScreen(categories: _categories),
                            ),
                          );
                        },
                        child: const Text("View All", style: TextStyle(color: AppColors.primary)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _categories.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 1,
                    ),
                    itemBuilder: (context, index) {
                      final category = _categories[index];
                      return InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CategoryWorkersScreen(
                                categories: _categories,
                                initialCategory: category['label'] as String,
                              ),
                            ),
                          );
                        },
                        child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.onyxSurface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.onyxBorder),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(category["icon"] as IconData, color: category["color"] as Color, size: 32),
                            const SizedBox(height: 8),
                            Text(
                              category["label"] as String,
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                            ),
                          ],
                        ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 32),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Popular Workers",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _popularWorkers.length,
                    itemBuilder: (context, index) {
                      final worker = _popularWorkers[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.onyxSurface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.onyxBorder),
                        ),
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => WorkerProfile(workerName: worker["name"]!)),
                            );
                          },
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 28,
                                backgroundColor: AppColors.primary.withOpacity(0.1),
                                child: Text(worker["name"]![0], style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      worker["name"]!,
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textPrimary),
                                    ),
                                    Text(worker["role"]!, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        const Icon(Icons.star, color: AppColors.primary, size: 14),
                                        const SizedBox(width: 4),
                                        Text(worker["rating"]!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary)),
                                        const SizedBox(width: 4),
                                        Text("(${worker["reviews"]})", style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right, color: AppColors.textMuted),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CategoryWorkersScreen extends StatefulWidget {
  final List<Map<String, Object>> categories;
  final String? initialCategory;

  const CategoryWorkersScreen({super.key, required this.categories, this.initialCategory});

  @override
  State<CategoryWorkersScreen> createState() => _CategoryWorkersScreenState();
}

class _CategoryWorkersScreenState extends State<CategoryWorkersScreen> {
  late String _selected = widget.initialCategory ?? widget.categories.first['label'] as String;

  // Placeholder worker pool per category — wire this up to real data later.
  static const List<Map<String, String>> _workerPool = [
    {"name": "Kgosi Modise", "role": "Plumber", "rating": "4.8", "reviews": "127", "category": "Plumbing"},
    {"name": "Thato Serame", "role": "Electrician", "rating": "4.9", "reviews": "203", "category": "Electrical"},
    {"name": "Lesego Moeng", "role": "Carpenter", "rating": "4.7", "reviews": "89", "category": "Carpentry"},
    {"name": "Naledi Phiri", "role": "Cleaner", "rating": "4.6", "reviews": "64", "category": "Cleaning"},
    {"name": "Tumelo Kgosi", "role": "Painter", "rating": "4.5", "reviews": "41", "category": "Painting"},
    {"name": "Boipelo Ramotswe", "role": "Gardener", "rating": "4.7", "reviews": "58", "category": "Gardening"},
  ];

  List<Map<String, String>> get _filtered =>
      _workerPool.where((w) => w["category"] == _selected).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.onyxSurface,
        elevation: 0,
        title: const Text("Service Categories", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 56,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              scrollDirection: Axis.horizontal,
              itemCount: widget.categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final category = widget.categories[index];
                final label = category['label'] as String;
                final selected = label == _selected;
                return GestureDetector(
                  onTap: () => setState(() => _selected = label),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: selected ? AppColors.primary : AppColors.onyxSurface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: selected ? AppColors.primary : AppColors.onyxBorder),
                    ),
                    child: Row(
                      children: [
                        Icon(category['icon'] as IconData, size: 16, color: selected ? AppColors.onyx : category['color'] as Color),
                        const SizedBox(width: 6),
                        Text(label, style: TextStyle(color: selected ? AppColors.onyx : AppColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 13)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: _filtered.isEmpty
                ? Center(
                    child: Text(
                      "No workers found under $_selected yet.",
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) {
                      final worker = _filtered[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.onyxSurface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.onyxBorder),
                        ),
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => WorkerProfile(workerName: worker["name"]!)),
                            );
                          },
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 28,
                                backgroundColor: AppColors.primary.withOpacity(0.1),
                                child: Text(worker["name"]![0], style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(worker["name"]!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textPrimary)),
                                    Text(worker["role"]!, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        const Icon(Icons.star, color: AppColors.primary, size: 14),
                                        const SizedBox(width: 4),
                                        Text(worker["rating"]!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary)),
                                        const SizedBox(width: 4),
                                        Text("(${worker["reviews"]})", style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right, color: AppColors.textMuted),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}