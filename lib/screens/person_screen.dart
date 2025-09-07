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
  final _subDivisionController = TextEditingController(text: 'Douala IV');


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
                    ),
                    const SizedBox(height: 20),
                    
                    // Middle Name Field
                    _buildFormField(
                      'Middle Name',
                      _middleNameController,
                      'Middle Name',
                    ),
                    const SizedBox(height: 20),
                    
                    // Last Name Field
                    _buildFormField(
                      'Last Name',
                      _lastNameController,
                      'Last Name',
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
                    ),
                    const SizedBox(height: 20),
                    
                    // Sub Division Dropdown
                    _buildDropdownField(),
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
    bool prefilled = false,
  }) {
    return Column(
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
              color: Colors.grey.shade200,
              width: 1,
            ),
          ),
          child: TextFormField(
            controller: controller,
            style: TextStyle(
              fontSize: 16,
              color: prefilled ? Colors.black87 : Colors.grey.shade400,
              fontWeight: FontWeight.w400,
            ),
            decoration: InputDecoration(
              hintText: placeholder,
              hintStyle: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade400,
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
          'date of brith',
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
            initialValue: 'Douala IV',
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
            ],
            onChanged: (value) {
              // Handle dropdown change
            },
          ),
        ),
      ],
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
      setState(() {
        _dateController.text = 
            '${picked.day.toString().padLeft(2, '0')} - ${picked.month.toString().padLeft(2, '0')} - ${picked.year}';
      });
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _middleNameController.dispose();
    _lastNameController.dispose();
    _dateController.dispose();
    _addressController.dispose();
    _subDivisionController.dispose();
    super.dispose();
  }
}