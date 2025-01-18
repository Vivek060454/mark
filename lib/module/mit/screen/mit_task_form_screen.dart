import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/widgets/app_text.dart';

import '../../../utils/strings_utils.dart';

class TaskFormScreen extends StatefulWidget {
  const TaskFormScreen({super.key});

  @override
  TaskFormScreenState createState() => TaskFormScreenState();
}

class TaskFormScreenState extends State<TaskFormScreen> {
  List<Task> tasks = [
    Task(
        id: 1,
        description:
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
        color: AppColors.orangeColorLight),
    Task(
        id: 2,
        description: "Lorem ipsum dolor sit amet, consectetur adipi",
        color:AppColors.orangeColorDark),
    Task(
        id: 3,
        description:
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor",
        color: AppColors.tealColor),
  ];

  bool isValid = false;

  void validateForm() {
    setState(() {
      isValid = tasks.any((task) => task.isImageUploaded && task.answer != null);
    });
  }

  void onSubmit() {
    if (!isValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text(
                "Please upload an image and select Yes/No for at least one task.")),
      );
      return;
    }

    // Proceed with submission logic
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Form submitted successfully!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.orangeColor),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                children: [
                  Image.asset(
                    'assets/icons/map.png',
                  ),
                  const SizedBox(width: 4),
                  const AppText(
                    text: "AFR",
                    fontSize: 18,
                    fontFamily: AppString.tcccFontFamilyName,
                  ),
                ],
              ),
            ),
            const Spacer(),
            Badge.count(
              count: 1,
              child: CircleAvatar(
                backgroundColor: AppColors.orangeColor.withOpacity(0.5),
                child: const Icon(Icons.person),
                // Replace with actual image asset
                radius: 20,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: const AppText(
                    text: 'Lorem ipsum dolor sit amet,',
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                    fontFamily: AppString.tcccFontFamilyName,
                    color: AppColors.blackTextColor,
                  ),
                ),
                const SizedBox(width: 8),
                Image.asset(
                  'assets/icons/edit.png',
                ),
              ],
            ),
            const SizedBox(height: 2),

            const AppText(
              text: 'Supermarket',
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.black1TextColor,
            ),
            const SizedBox(height: 2),

            const Divider(thickness: 0.5,),
            Row(
              children: [
                const AppText(
                 text:  "You have ",
                      fontSize: 24, fontWeight: FontWeight.w600, color: AppColors.blackTextColor,
                ),Text(
                  "total ${tasks.length} tasks",
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.w600, color: AppColors.redColor),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  return TaskCard(
                    task: task,
                    onAnswerChanged: (value) {
                      setState(() {
                        task.answer = value;
                        validateForm();
                      });
                    },
                    onImageUploaded: (imagePath) {
                      setState(() {
                        task.isImageUploaded = true;
                        task.imagePath = imagePath;
                        validateForm();
                      });
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: isValid ? onSubmit : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Mark as complete",
                  style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}

class Task {
  final int id;
  final String description;
  final Color color;
  bool? answer;
  bool isImageUploaded;
  String? imagePath;

  Task({
    required this.id,
    required this.description,
    required this.color,
    this.answer,
    this.isImageUploaded = false,
    this.imagePath
  });
}


class TaskCard extends StatelessWidget {
  final Task task;
  final ValueChanged<bool?> onAnswerChanged;
  final ValueChanged<String> onImageUploaded;

  const TaskCard({
    super.key,
    required this.task,
    required this.onAnswerChanged,
    required this.onImageUploaded,
  });

  Future<void> _takePhoto(BuildContext context) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      onImageUploaded(pickedFile.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: task.color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: IntrinsicHeight( // Add this to ensure proper height constraints
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch, // Change this to stretch
          children: [
            // Left section: Task text details
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Task ${task.id}",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      task.description,
                      style: const TextStyle(fontSize: 14, color: Colors.white),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Radio<bool>(
                          value: true,
                          groupValue: task.answer,
                          onChanged: onAnswerChanged,
                          activeColor: Colors.white,
                        ),
                        const Text("Yes",
                            style: TextStyle(color: Colors.white, fontSize: 14)),
                        Radio<bool>(
                          value: false,
                          groupValue: task.answer,
                          onChanged: onAnswerChanged,
                          activeColor: Colors.white,
                        ),
                        const Text("No",
                            style: TextStyle(color: Colors.white, fontSize: 14)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Right section: Image upload button
            Expanded(
              flex: 1,
              child: GestureDetector(
                onTap: () => _takePhoto(context),
                child: Container(
                  height: double.infinity, // Add this to fill available height
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(16),
                      bottomRight: Radius.circular(16),
                    ),
                    image: task.imagePath != null
                        ? DecorationImage(
                      image: FileImage(File(task.imagePath!)),
                      fit: BoxFit.cover,
                    )
                        : const DecorationImage(
                      image: AssetImage(IconsAsset.imagePlaceholder),
                      fit: BoxFit.cover,
                    ),
                    color: Colors.black.withOpacity(0.2),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

