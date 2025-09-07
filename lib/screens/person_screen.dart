import 'package:flutter/material.dart';

class PersonScreen extends StatefulWidget {
  const PersonScreen({
    super.key 
  });

  @override
  State<PersonScreen> createState() => _PersonScreenState();
}

class _PersonScreenState extends State<PersonScreen> {
  final _firstNameController = TextEditingController();
  final _middleNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _dateController = TextEditingController(text: '11 - 06 - 2025');
  final _addressController = TextEditingController(text: 'Douala Sodiko');
  String _selectedSubDivision = 'Douala IV';
  
  // Validation state
  bool _firstNameError = false;
  bool _lastNameError = false;
  bool _addressError = false;
  
  // Track user input state for dynamic text coloring
  bool _firstNameHasInput = false;
  bool _middleNameHasInput = false;
  bool _lastNameHasInput = false;
  bool _addressHasInput = false;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // Form Content
          Expanded(
            child: Container(
              width: double.infinity,
              color: Colors.white,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    // First Name Field
                    _buildFormField(
                      'First Name',
                      _firstNameController,
                      'First Name',
                      key: const ValueKey('first_name'),
                      hasError: _firstNameError,
                      hasInput: _firstNameHasInput,
                    ),
                    const SizedBox(height: 20),
                    
                    // Middle Name Field
                    _buildFormField(
                      'Middle Name',
                      _middleNameController,
                      'Middle Name',
                      hasInput: _middleNameHasInput,
                    ),
                    const SizedBox(height: 20),
                    
                    // Last Name Field
                    _buildFormField(
                      'Last Name',
                      _lastNameController,
                      'Last Name',
                      hasError: _lastNameError,
                      hasInput: _lastNameHasInput,
                    ),
                    const SizedBox(height: 20),
                    
                    // Date of Birth Field
                    _buildDateField(),
                    const SizedBox(height: 40),
                    
                    // Location Information Section
                    _buildSectionHeader(
                      Icons.location_on_outlined,
                      'Location Information',
                      const Color(0xFF4F7EFF),
                    ),
                    const SizedBox(height: 25),
                    
                    // Address Field
                    _buildFormField(
                      'Address',
                      _addressController,
                      'Address',
                      prefilled: true,
                      hasError: _addressError,
                      hasInput: _addressHasInput,
                    ),
                    const SizedBox(height: 20),
                    
                    // Sub Division Dropdown
                    _buildDropdownField(),
                    const SizedBox(height: 40),
                    
                    // Submit Button
                    _buildSubmitButton(),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      
    );
  }

  Widget _buildSectionHeader(IconData icon, String title, Color color) {
    return Row(
      children: [
        Icon(
          icon,
          color: color,
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildFormField(
    String label,
    TextEditingController controller,
    String placeholder, {
    Key? key,
    bool prefilled = false,
    bool hasError = false,
    bool hasInput = false,
  }) {
    return Column(
      key: key,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF8F9FA),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: hasError ? Colors.red : Colors.grey.shade200,
              width: hasError ? 2 : 1,
            ),
          ),
          child: TextFormField(
            controller: controller,
            style: TextStyle(
              fontSize: 16,
              color: hasInput ? Colors.black87 : Colors.grey.shade400,
              fontWeight: FontWeight.w400,
            ),
            onChanged: (value) {
              // Optimize setState calls - only update when necessary
              final hasContent = value.trim().isNotEmpty;
              bool needsUpdate = false;
              
              if (controller == _firstNameController) {
                if (_firstNameHasInput != hasContent || (_firstNameError && hasContent)) {
                  needsUpdate = true;
                }
              } else if (controller == _middleNameController) {
                if (_middleNameHasInput != hasContent) {
                  needsUpdate = true;
                }
              } else if (controller == _lastNameController) {
                if (_lastNameHasInput != hasContent || (_lastNameError && hasContent)) {
                  needsUpdate = true;
                }
              } else if (controller == _addressController) {
                if (_addressHasInput != hasContent || (_addressError && hasContent)) {
                  needsUpdate = true;
                }
              }
              
              if (needsUpdate) {
                setState(() {
                  if (controller == _firstNameController) {
                    _firstNameHasInput = hasContent;
                    if (_firstNameError && hasContent) {
                      _firstNameError = false;
                    }
                  } else if (controller == _middleNameController) {
                    _middleNameHasInput = hasContent;
                  } else if (controller == _lastNameController) {
                    _lastNameHasInput = hasContent;
                    if (_lastNameError && hasContent) {
                      _lastNameError = false;
                    }
                  } else if (controller == _addressController) {
                    _addressHasInput = hasContent;
                    if (_addressError && hasContent) {
                      _addressError = false;
                    }
                  }
                });
              }
            },
            decoration: InputDecoration(
              hintText: placeholder,
              hintStyle: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
                fontWeight: FontWeight.w400,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: InputBorder.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Date of Birth',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF8F9FA),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey.shade200,
              width: 1,
            ),
          ),
          child: TextFormField(
            controller: _dateController,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
              fontWeight: FontWeight.w400,
            ),
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: InputBorder.none,
              suffixIcon: Icon(
                Icons.calendar_month_outlined,
                color: Colors.grey,
                size: 20,
              ),
            ),
            readOnly: true,
            onTap: () {
              // Handle date picker
              _selectDate();
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Sub Division',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF8F9FA),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey.shade200,
              width: 1,
            ),
          ),
          child: DropdownButtonFormField<String>(
            initialValue: _selectedSubDivision,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
              fontWeight: FontWeight.w400,
            ),
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: InputBorder.none,
            ),
            icon: const Icon(
              Icons.keyboard_arrow_down,
              color: Colors.grey,
            ),
            items: const [
              DropdownMenuItem(
                value: 'Douala IV',
                child: Text('Douala IV'),
              ),
              DropdownMenuItem(
                value: 'Douala I',
                child: Text('Douala I'),
              ),
              DropdownMenuItem(
                value: 'Douala II',
                child: Text('Douala II'),
              ),
              DropdownMenuItem(
                value: 'Douala III',
                child: Text('Douala III'),
              ),
              DropdownMenuItem(
                value: 'Douala V',
                child: Text('Douala V'),
              ),
            ],
            onChanged: (value) {
              if (value != null && value != _selectedSubDivision) {
                setState(() {
                  _selectedSubDivision = value;
                });
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          _submitForm();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF4F7EFF),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'Submit',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  bool _validateForm() {
    // Check validation without setState first
    final firstNameEmpty = _firstNameController.text.trim().isEmpty;
    final lastNameEmpty = _lastNameController.text.trim().isEmpty;
    final addressEmpty = _addressController.text.trim().isEmpty;
    
    final bool isValid = !firstNameEmpty && !lastNameEmpty && !addressEmpty;
    
    // Only setState if error states need to change
    if (_firstNameError != firstNameEmpty || 
        _lastNameError != lastNameEmpty || 
        _addressError != addressEmpty) {
      setState(() {
        _firstNameError = firstNameEmpty;
        _lastNameError = lastNameEmpty;
        _addressError = addressEmpty;
      });
    }
    
    return isValid;
  }

  void _submitForm() {
    if (_validateForm()) {
      // Form is valid, proceed with submission
      _resetForm();
    } else {
      // Form has errors, show error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all required fields'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  void _resetForm() {
    setState(() {
      _firstNameController.clear();
      _middleNameController.clear();
      _lastNameController.clear();
      _dateController.text = '11 - 06 - 2025';
      _addressController.text = 'Douala Sodiko';
      _selectedSubDivision = 'Douala IV';
      
      // Clear error states
      _firstNameError = false;
      _lastNameError = false;
      _addressError = false;
      
      // Clear input states
      _firstNameHasInput = false;
      _middleNameHasInput = false;
      _lastNameHasInput = false;
      _addressHasInput = false;
    });
    
    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Form submitted and reset successfully!'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1990, 6, 11),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      final newDateText = '${picked.day.toString().padLeft(2, '0')} - ${picked.month.toString().padLeft(2, '0')} - ${picked.year}';
      // Only update if date actually changed
      if (_dateController.text != newDateText) {
        setState(() {
          _dateController.text = newDateText;
        });
      }
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _middleNameController.dispose();
    _lastNameController.dispose();
    _dateController.dispose();
    _addressController.dispose();
    super.dispose();
  }
}