// lib/profile_screen.dart
import 'package:flutter/material.dart';

import '../api_service.dart';
import '../widgets/custom_text_form_field.dart'; // Assuming you want to use the custom field

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _contactController = TextEditingController(); // Assuming contact is editable

  bool _isLoading = false;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }

  Future<void> _fetchProfile() async {
    setState(() {
      _isLoading = true;
    });
    try {
      final apiService = ApiService();
      final profileData = await apiService.fetchProfile();
      _nameController.text = profileData['name'] ?? '';
      _emailController.text = profileData['email'] ?? '';
      _contactController.text = profileData['contact'] ?? ''; // Assuming contact field
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to fetch profile: ${e.toString()}')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _saveProfile() async {
    if (_formKey.currentState!.validate()) {
       setState(() {
        _isSaving = true; // Set saving state
      });
      try {
        final apiService = ApiService();
        final updatedProfileData = {
          'name': _nameController.text,
          'email': _emailController.text,
          'contact': _contactController.text, // Assuming contact field
          // Add other fields if editable
        };
        await apiService.updateProfile(updatedProfileData);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated successfully!')),
        );
      } catch (e) {
         ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update profile: ${e.toString()}')),
        );
      } finally {
        setState(() {
          _isSaving = false; // Set saving state
        });
      }
    }
  }


  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator()) // Show loading indicator while fetching
          : Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      CustomTextFormField( // Use CustomTextFormField
                        controller: _nameController,
                        labelText: 'Name',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16.0),
                      CustomTextFormField( // Use CustomTextFormField
                        controller: _emailController,
                        labelText: 'Email',
                        keyboardType: TextInputType.emailAddress,
                        // Email might not be editable or require special validation
                        // validator: (value) { ... },
                         enabled: false, // Assuming email is not editable
                      ),
                      const SizedBox(height: 16.0),
                       CustomTextFormField( // Use CustomTextFormField
                        controller: _contactController,
                        labelText: 'Contact',
                         keyboardType: TextInputType.phone,
                         validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your contact number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 32.0),
                      ElevatedButton(
                        onPressed: _isSaving ? null : _saveProfile, // Disable button when saving
                        child: _isSaving
                            ? const CircularProgressIndicator(color: Colors.white) // Show saving indicator
                            : const Text('Save Profile'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}