import 'package:flutter/material.dart';
import 'package:fitconnect/presentation/themes.dart';

class AccountInformationScreen extends StatefulWidget {
  const AccountInformationScreen({Key? key}) : super(key: key);

  @override
  State<AccountInformationScreen> createState() => _AccountInformationScreenState();
}

class _AccountInformationScreenState extends State<AccountInformationScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isEditing = false;

  // Controllers for text fields
  final _firstNameController = TextEditingController(text: 'Nhat');
  final _lastNameController = TextEditingController(text: 'Tien');
  final _emailController = TextEditingController(text: 'user2@gmail.com');
  final _phoneController = TextEditingController(text: '+84 123 456 789');
  final _streetController = TextEditingController(text: '123 Nguyen Van Linh');
  final _cityController = TextEditingController(text: 'Da Nang');
  String _selectedGender = 'Male';

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _streetController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      // TODO: Implement save logic
      setState(() {
        _isEditing = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Information updated successfully')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account Information'),
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.save : Icons.edit),
            onPressed: () {
              if (_isEditing) {
                _handleSave();
              } else {
                setState(() {
                  _isEditing = true;
                });
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildInfoSection('Personal Information', [
                _buildTextField(
                  'First Name',
                  _firstNameController,
                  enabled: _isEditing,
                ),
                _buildTextField(
                  'Last Name',
                  _lastNameController,
                  enabled: _isEditing,
                ),
                _buildTextField(
                  'Email',
                  _emailController,
                  enabled: _isEditing,
                  keyboardType: TextInputType.emailAddress,
                ),
                _buildTextField(
                  'Phone Number',
                  _phoneController,
                  enabled: _isEditing,
                  keyboardType: TextInputType.phone,
                ),
                _buildGenderDropdown(),
              ]),
              const SizedBox(height: 24),
              _buildInfoSection('Address', [
                _buildTextField(
                  'Street',
                  _streetController,
                  enabled: _isEditing,
                ),
                _buildTextField(
                  'City',
                  _cityController,
                  enabled: _isEditing,
                ),
                _buildInfoRow('Country', 'Vietnam'),
              ]),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.heading2.copyWith(
            color: AppColors.primaryColor,
          ),
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: children,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    bool enabled = false,
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        enabled: enabled,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter $label';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildGenderDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<String>(
        value: _selectedGender,
        decoration: const InputDecoration(
          labelText: 'Gender',
          border: OutlineInputBorder(),
        ),
        items: ['Male', 'Female', 'Other']
            .map((gender) => DropdownMenuItem(
                  value: gender,
                  child: Text(gender),
                ))
            .toList(),
        onChanged: _isEditing
            ? (value) {
                setState(() {
                  _selectedGender = value!;
                });
              }
            : null,
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: AppTextStyles.body1Semibold.copyWith(
                color: Colors.grey[600],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.body1Regular,
            ),
          ),
        ],
      ),
    );
  }
}
