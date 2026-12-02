import 'package:finalyearproject/bookappoinment/detailspage.dart';
import 'package:flutter/material.dart';
import '../dashboard.dart'
    show primaryTeal, darkGreen, backgroundColor, lightMint;

const Color availableGreen = Color(0xFF2E9E5B);
const Color availableGreenBg = Color(0xFFE3F5EA);
const Color unavailableRed = Color(0xFFD64545);
const Color unavailableRedBg = Color(0xFFFCE8E8);

class Doctor {
  final String name;
  final String designation;
  final String qualification;
  final String experience;
  final String timing;
  final bool isAvailable;

  const Doctor({
    required this.name,
    required this.designation,
    this.qualification = '',
    this.experience = '',
    this.timing = '',
    this.isAvailable = true,
  });
}

class DoctorsPage extends StatelessWidget {
  final String hospitalName;
  final String departmentName;
  final List<Doctor> doctors;

  const DoctorsPage({
    super.key,
    required this.hospitalName,
    required this.departmentName,
    required this.doctors,
  });

  void _onDoctorSelected(BuildContext context, Doctor doctor) {
    // Doctor is not available, so booking is not allowed
    if (!doctor.isAvailable) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${doctor.name} is not available right now.'),
          backgroundColor: unavailableRed,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AppointmentFormPage(
          hospitalName: hospitalName,
          departmentName: departmentName,
          doctor: doctor,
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
          'Select Doctor',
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
              departmentName,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              hospitalName,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF82938F),
              ),
            ),

            const SizedBox(height: 22),

            ...doctors.map(
              (doctor) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _doctorCard(context, doctor),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // AVAILABLE / NOT AVAILABLE BADGE
  Widget _availabilityBadge(bool isAvailable) {
    final Color textColor = isAvailable ? availableGreen : unavailableRed;
    final Color bgColor = isAvailable ? availableGreenBg : unavailableRedBg;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 7,
            width: 7,
            decoration: BoxDecoration(
              color: textColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            isAvailable ? 'Available' : 'Not Available',
            style: TextStyle(
              color: textColor,
              fontSize: 10.5,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // REUSABLE DOCTOR CARD
  Widget _doctorCard(BuildContext context, Doctor doctor) {
    return InkWell(
      onTap: () => _onDoctorSelected(context, doctor),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: lightMint,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.person_rounded,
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
                    doctor.name,
                    style: const TextStyle(
                      color: darkGreen,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    doctor.designation,
                    style: const TextStyle(
                      color: primaryTeal,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (doctor.qualification.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      doctor.qualification,
                      style: const TextStyle(
                        color: Color(0xFF82938F),
                        fontSize: 11,
                      ),
                    ),
                  ],
                  if (doctor.experience.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      doctor.experience,
                      style: const TextStyle(
                        color: Color(0xFF82938F),
                        fontSize: 11,
                      ),
                    ),
                  ],
                  if (doctor.timing.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time_rounded,
                          color: Color(0xFF82938F),
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            doctor.timing,
                            style: const TextStyle(
                              color: darkGreen,
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 10),
                  _availabilityBadge(doctor.isAvailable),
                ],
              ),
            ),
            const SizedBox(width: 6),
            const Padding(
              padding: EdgeInsets.only(top: 12),
              child: Icon(
                Icons.chevron_right_rounded,
                color: primaryTeal,
                size: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }
}