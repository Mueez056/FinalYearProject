import 'package:flutter/material.dart';
import '../dashboard.dart'
    show primaryTeal, darkGreen, backgroundColor, lightMint;
import 'doctorpage.dart';

class Department {
  final String name;
  final String description;
  final IconData icon;
  final List<Doctor> doctors;

  const Department({
    required this.name,
    required this.description,
    required this.icon,
    this.doctors = const [],
  });
}

class DepartmentPage extends StatelessWidget {
  final String hospitalName;
  final List<Department> departments;

  const DepartmentPage({
    super.key,
    required this.hospitalName,
    required this.departments,
  });

  void _onDepartmentSelected(BuildContext context, Department department) {
    // Departments whose doctors are not added yet
    if (department.doctors.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${department.name} doctors coming soon!'),
          backgroundColor: primaryTeal,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DoctorsPage(
          hospitalName: hospitalName,
          departmentName: department.name,
          doctors: department.doctors,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: darkGreen),
        title: const Text(
          'Select Department',
          style: TextStyle(
            color: primaryTeal,
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              hospitalName,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Choose the department you want to visit.',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF82938F),
              ),
            ),

            const SizedBox(height: 22),

            ...departments.map(
              (department) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _departmentCard(context, department),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // REUSABLE DEPARTMENT CARD
  Widget _departmentCard(BuildContext context, Department department) {
    return InkWell(
      onTap: () => _onDepartmentSelected(context, department),
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: const Color(0xFFDCEAE7),
          ),
        ),
        child: Row(
          children: [
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: lightMint,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                department.icon,
                color: primaryTeal,
                size: 26,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    department.name,
                    style: const TextStyle(
                      color: darkGreen,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    department.description,
                    style: const TextStyle(
                      color: Color(0xFF82938F),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: primaryTeal,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}