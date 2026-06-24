import 'package:flutter/material.dart';
import '../theme/colors.dart';

class CreateJobPosting extends StatefulWidget {
  const CreateJobPosting({super.key});

  @override
  State<CreateJobPosting> createState() => _CreateJobPostingState();
}

class _CreateJobPostingState extends State<CreateJobPosting> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _budgetController = TextEditingController();

  String? selectedCategory;
  DateTime? _selectedDate;
  String? _selectedDuration;
  String? _selectedAgePreference;

  final List<String> categories = [
    'Plumbing',
    'Electrical',
    'Painting',
    'Carpentry',
    'Gardening',
    'Cleaning',
    'Mechanic',
    'Tutoring'
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.primary,
              onPrimary: AppColors.onyx,
              surface: AppColors.onyxSurface,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _submitJob() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Job posted successfully!'),
          backgroundColor: AppColors.success,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Post a New Job'),
        backgroundColor: AppColors.onyxSurface,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Job Details',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 24),

              DropdownButtonFormField<String>(
                value: selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  prefixIcon: Icon(Icons.category_outlined),
                ),
                dropdownColor: AppColors.onyxSurface,
                items: categories
                    .map((category) => DropdownMenuItem(
                          value: category,
                          child: Text(category, style: const TextStyle(color: AppColors.textPrimary)),
                        ))
                    .toList(),
                onChanged: (value) => setState(() => selectedCategory = value),
                validator: (value) => value == null ? 'Select a category' : null,
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _titleController,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: const InputDecoration(
                  labelText: 'Job Title',
                  prefixIcon: Icon(Icons.work_outline),
                  hintText: 'e.g., Fix leaking kitchen sink',
                ),
                validator: (value) => value == null || value.isEmpty ? 'Enter job title' : null,
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _descriptionController,
                maxLines: 4,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: const InputDecoration(
                  labelText: 'Description',
                  alignLabelWithHint: true,
                  prefixIcon: Icon(Icons.description_outlined),
                  hintText: 'Describe what needs to be done...',
                ),
                validator: (value) => value == null || value.isEmpty ? 'Enter description' : null,
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _locationController,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: const InputDecoration(
                  labelText: 'Location',
                  prefixIcon: Icon(Icons.location_on_outlined),
                  hintText: 'e.g., Gaborone Block 9',
                ),
                validator: (value) => value == null || value.isEmpty ? 'Enter location' : null,
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _budgetController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: const InputDecoration(
                  labelText: 'Budget (BWP)',
                  prefixIcon: Icon(Icons.payments_outlined),
                  hintText: '350',
                  prefixText: 'BWP ',
                  prefixStyle: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
                ),
                validator: (value) => value == null || value.isEmpty ? 'Enter budget' : null,
              ),

              const SizedBox(height: 24),
              const Text(
                'Preferences',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 16),

              TextFormField(
                readOnly: true,
                style: const TextStyle(color: AppColors.textPrimary),
                controller: TextEditingController(
                  text: _selectedDate == null
                      ? ''
                      : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                ),
                decoration: InputDecoration(
                  labelText: 'Preferred Date',
                  prefixIcon: const Icon(Icons.calendar_today_outlined),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.edit_calendar_outlined, color: AppColors.primary),
                    onPressed: () => _selectDate(context),
                  ),
                ),
                validator: (value) => _selectedDate == null ? 'Please select a date' : null,
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: _selectedDuration,
                decoration: const InputDecoration(
                  labelText: 'Duration',
                  prefixIcon: Icon(Icons.timer_outlined),
                ),
                dropdownColor: AppColors.onyxSurface,
                items: ['Hourly', 'Half Day', 'Full Day', 'Multiple Days']
                    .map((duration) => DropdownMenuItem(
                          value: duration,
                          child: Text(duration, style: const TextStyle(color: AppColors.textPrimary)),
                        ))
                    .toList(),
                onChanged: (value) => setState(() => _selectedDuration = value),
                validator: (value) => value == null ? 'Select duration' : null,
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: _selectedAgePreference,
                decoration: const InputDecoration(
                  labelText: 'Age Preference (Optional)',
                  prefixIcon: Icon(Icons.people_outline),
                ),
                dropdownColor: AppColors.onyxSurface,
                items: ['Any', '18-25', '26-35', '36-50', '50+']
                    .map((age) => DropdownMenuItem(
                          value: age,
                          child: Text(age, style: const TextStyle(color: AppColors.textPrimary)),
                        ))
                    .toList(),
                onChanged: (value) => setState(() => _selectedAgePreference = value),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitJob,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Post Job', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
