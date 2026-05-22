import 'package:flutter/material.dart';
import 'dart:ui';

import 'main_screen.dart'; // عدل المسار لو مختلف

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isEditing = false;

  // المتغيرات اللي هتحفظ البيانات
  String? fullName;
  String? phone;
  String? email;
  String? dob;
  String? gender;
  String? city;

  // Controllers
  final fullNameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final dobCtrl = TextEditingController();
  final genderCtrl = TextEditingController();
  final cityCtrl = TextEditingController();

  void toggleEdit() {
    if (isEditing) {
      setState(() {
        fullName = fullNameCtrl.text.isEmpty ? null : fullNameCtrl.text;
        phone = phoneCtrl.text.isEmpty ? null : phoneCtrl.text;
        email = emailCtrl.text.isEmpty ? null : emailCtrl.text;
        dob = dobCtrl.text.isEmpty ? null : dobCtrl.text;
        gender = genderCtrl.text.isEmpty ? null : genderCtrl.text;
        city = cityCtrl.text.isEmpty ? null : cityCtrl.text;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("تم حفظ البيانات بنجاح"),
        ),
      );
    } else {
      fullNameCtrl.text = fullName ?? "";
      phoneCtrl.text = phone ?? "";
      emailCtrl.text = email ?? "";
      dobCtrl.text = dob ?? "";
      genderCtrl.text = gender ?? "";
      cityCtrl.text = city ?? "";
    }

    setState(() => isEditing = !isEditing);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
            size: 26,
          ),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const MainScreen(),
              ),
            );
          },
        ),
        title: const Text(
          "My Profile",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 22,
          ),
        ),
        actions: [
          TextButton.icon(
            onPressed: toggleEdit,
            icon: Icon(
              isEditing ? Icons.save : Icons.edit,
              color: Colors.black,
            ),
            label: Text(
              isEditing ? "Save" : "Edit",
              style: const TextStyle(
                color: Colors.black,
                fontSize: 17,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          // الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/13.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // المحتوى
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 20),

                // Avatar
                Center(
                  child: Stack(
                    children: [
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey[200],
                          border: Border.all(
                            color: Colors.white,
                            width: 6,
                          ),
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 65,
                          color: Colors.grey,
                        ),
                      ),
                      Positioned(
                        bottom: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 8,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.camera_alt,
                            size: 22,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                Text(
                  fullName ?? "No name yet",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                const Text(
                  "Member since 2025",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 40),

                // Personal Info
                _buildGlassSection(
                  title: "PERSONAL INFO",
                  children: [
                    _buildField(
                      "Full name",
                      Icons.person_outline,
                      fullName,
                      fullNameCtrl,
                      "Enter your full name",
                    ),
                    _buildField(
                      "Phone number",
                      Icons.phone_outlined,
                      phone,
                      phoneCtrl,
                      "Enter phone number",
                    ),
                    _buildField(
                      "Email",
                      Icons.email_outlined,
                      email,
                      emailCtrl,
                      "Enter your email",
                    ),
                    _buildField(
                      "Date of birth",
                      Icons.calendar_today_outlined,
                      dob,
                      dobCtrl,
                      "Select date",
                    ),
                    _buildField(
                      "Gender",
                      Icons.male,
                      gender,
                      genderCtrl,
                      "Enter gender",
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Address
                _buildGlassSection(
                  title: "ADDRESS",
                  children: [
                    _buildField(
                      "City",
                      Icons.location_on_outlined,
                      city,
                      cityCtrl,
                      "Enter your city",
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // Logout Button
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.grey.shade300,
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      "Log Out",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                        color: Colors.redAccent,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassSection({
    required String title,
    required List<Widget> children,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 12,
          sigmaY: 12,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.75),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: Colors.grey.withOpacity(0.3),
            ),
          ),
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 12),
              ...children,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(
    String label,
    IconData icon,
    String? value,
    TextEditingController controller,
    String hint,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
                isEditing
                    ? TextField(
                        controller: controller,
                        style: const TextStyle(
                          fontSize: 17,
                          color: Colors.black,
                        ),
                        decoration: InputDecoration(
                          hintText: hint,
                          hintStyle: TextStyle(
                            color: Colors.grey[400],
                          ),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      )
                    : Text(
                        value ?? "Not set",
                        style: TextStyle(
                          fontSize: 17,
                          color: value == null
                              ? Colors.grey
                              : Colors.black87,
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}