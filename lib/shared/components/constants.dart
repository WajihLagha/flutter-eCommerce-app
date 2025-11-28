import 'package:flutter/material.dart';

// search:
//https://newsapi.org/v2/everything?q=tesla&apiKey=ffa77e76a2404a1d9951bd4410891f52

//get news
// https://newsapi.org/v2/top-headlines?country=tn&category=business&apiKey=ffa77e76a2404a1d9951bd4410891f52
String? token = '';


class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final TextEditingController locationController = TextEditingController();
  final TextEditingController skillController = TextEditingController();
  final TextEditingController linkedInController = TextEditingController();
  List<String> skills = [];
  String? selectedExperience;
  String? selectedJobType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Setup'),
        leading: const BackButton(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Location
            TextField(
              controller: locationController,
              decoration: InputDecoration(
                labelText: 'Location',
                prefixIcon: const Icon(Icons.location_on),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Add a Skill
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: skillController,
                    decoration: InputDecoration(
                      labelText: 'Add a Skill',
                      prefixIcon: const Icon(Icons.add),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    final skill = skillController.text.trim();
                    if (skill.isNotEmpty && !skills.contains(skill)) {
                      setState(() {
                        skills.add(skill);
                        skillController.clear();
                      });
                    }
                  },
                  child: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Skill Chips
            Wrap(
              spacing: 8,
              children: skills.map((skill) {
                return Chip(
                  label: Text(skill),
                  onDeleted: () {
                    setState(() => skills.remove(skill));
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // Experience Level
            DropdownButtonFormField<String>(
              value: selectedExperience,
              items: ['Beginner', 'Intermediate', 'Expert']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) => setState(() => selectedExperience = val),
              decoration: InputDecoration(
                labelText: 'Experience Level',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Job Type
            DropdownButtonFormField<String>(
              value: selectedJobType,
              items: ['Full-time', 'Part-time', 'Freelance', 'Internship']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) => setState(() => selectedJobType = val),
              decoration: InputDecoration(
                labelText: 'Preferred Job Type',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // LinkedIn URL
            TextField(
              controller: linkedInController,
              decoration: InputDecoration(
                labelText: 'LinkedIn Profile URL (Optional)',
                prefixIcon: const Icon(Icons.link),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // CV Upload (Dummy UI only)
            ElevatedButton.icon(
              onPressed: () {
                // upload logic later
              },
              icon: const Icon(Icons.upload_file),
              label: const Text('Upload Your CV (PDF Only)'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'resume.pdf',
              style: TextStyle(color: Colors.green),
            ),
            const SizedBox(height: 24),

            // Save Profile
            ElevatedButton(
              onPressed: () {
                // Save action here
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF009438),
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(50),
              ),
              child: const Text('Save Profile'),
            ),
            const SizedBox(height: 16),

            // Footer text
            const Center(
              child: Text(
                'We use this info to recommend better job offers.',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
