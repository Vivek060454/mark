import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_textfield.dart';

import 'package:flutter/material.dart';

import '../../../utils/navigation/navigation.dart';

class CreateOrderScreen extends StatefulWidget {
  const CreateOrderScreen({Key? key}) : super(key: key);

  @override
  State<CreateOrderScreen> createState() => _CreateOrderScreenState();
}

class _CreateOrderScreenState extends State<CreateOrderScreen> {
  List<String> channels = [];
  String? selectedChannel;
  final TextEditingController _outletNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchChannels();
  }

  Future<void> _fetchChannels() async {
    // Simulate an API call with a delay
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      channels = [
        'Supermarket',
        'Convenience',
        'On Premise',
        'E&D',
        'Grocery',
      ];
    });
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: MediaQuery.of(context).size.height / 2),
            Container(
              decoration: const BoxDecoration(
                  color: AppColors.lightShadeGreyColor,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30))),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const AppText(
                            text: 'Enter outlet name',
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textHintColor,
                          ),
                          AppText(
                            text: ' *',
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.red,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      CustomTextField(
                        controller: _outletNameController,
                        hintText: "Lorem ipsum dolor sit amet",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'This field is required';
                          }
                          // Check if value contains only alphanumeric characters
                          if (!RegExp(r'^[a-zA-Z0-9]+$').hasMatch(value)) {
                            return 'Only letters and numbers are allowed';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          const AppText(
                            text: 'Select channel',
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textHintColor,
                          ),
                          AppText(
                            text: ' *',
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.red,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      channels.isEmpty
                          ? const Center(child: CircularProgressIndicator())
                          : Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: channels
                                  .map(
                                    (channel) => _buildChannelButton(channel),
                                  )
                                  .toList(),
                            ),
                      const SizedBox(height: 40),
                      SizedBox(
                        width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 58.0),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.redColor,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                if (selectedChannel != null) {
                                  //TODO add capital letter
                                  String outletName = _outletNameController.text
                                      .toString()
                                      .toUpperCase();
                                  log('outletName${outletName}');
                                  Get.toNamed(
                                    Routes.mitTaskFormScreen,
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Please select a channel."),
                                    ),
                                  );
                                }
                              }
                            },
                            child: const Text(
                              "Move to tasks",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChannelButton(String channel) {
    final bool isSelected = channel == selectedChannel;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        foregroundColor:
            isSelected ? AppColors.white : AppColors.unselectedTextColor,
        backgroundColor:
            isSelected ? AppColors.tealColor : AppColors.outlineColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      onPressed: () {
        setState(() {
          selectedChannel = channel;
        });
      },
      child: Text(
        channel,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
