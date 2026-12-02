import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'bookappoinment/bookappoinment.dart';

const Color primaryTeal = Color(0xFF347B74);
const Color darkGreen = Color(0xFF173E3B);
const Color backgroundColor = Color(0xFFF4F8F7);
const Color lightMint = Color(0xFFE5F3F0);

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  final User? currentUser = FirebaseAuth.instance.currentUser;

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: primaryTeal,
      ),
    );
  }

  void openHospitalList() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const HospitalSelectionPage(),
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
        automaticallyImplyLeading: false,
        title: const Text(
          'CareQueue',
          style: TextStyle(
            color: primaryTeal,
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => showMessage('Notifications coming soon!'),
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: darkGreen,
              size: 27,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: currentUser == null
          ? const Center(child: Text('Please sign in again.'))
          : FutureBuilder<DocumentSnapshot>(
              future: FirebaseFirestore.instance
                  .collection('patients')
                  .doc(currentUser!.uid)
                  .get(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: primaryTeal,
                    ),
                  );
                }

                String patientName = 'Patient';

                if (snapshot.hasData && snapshot.data!.exists) {
                  final data =
                      snapshot.data!.data() as Map<String, dynamic>;

                  patientName = data['fullName'] ?? 'Patient';
                }

                return _buildDashboard(patientName);
              },
            ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });

          if (index == 1) {
            showMessage('Appointments section coming soon!');
          } else if (index == 2) {
            showMessage('Your tokens will appear here.');
          } else if (index == 3) {
            showMessage('Profile section coming soon!');
          }
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: primaryTeal,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 11,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined),
            label: 'Appointments',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.confirmation_number_outlined),
            label: 'My Token',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildDashboard(String patientName) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // WELCOME SECTION
          Text(
            'Hello, ${patientName.split(' ').first}!',
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: darkGreen,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Welcome to CareQueue. Your healthcare journey starts here.',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF82938F),
            ),
          ),

          const SizedBox(height: 22),

          // QUICK BOOKING BANNER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: darkGreen,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Your Health Matters',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Book your hospital appointment easily and save time.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 15),
                      ElevatedButton(
                        onPressed: () {
                          openHospitalList();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: darkGreen,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Book Appointment',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.medical_services_outlined,
                  size: 65,
                  color: Color(0xFF8DC9BD),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          // QUICK ACTIONS
          const Text(
            'Quick Services',
            style: TextStyle(
              color: darkGreen,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: _serviceCard(
                  icon: Icons.calendar_month_rounded,
                  title: 'Book Appointment',
                  subtitle: 'Choose a doctor',
                  onTap: () {
                    openHospitalList();
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _serviceCard(
                  icon: Icons.confirmation_number_rounded,
                  title: 'My Token',
                  subtitle: 'Track your queue',
                  onTap: () {
                    showMessage('Your token details will appear here.');
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _serviceCard(
                  icon: Icons.qr_code_scanner_rounded,
                  title: 'Check In',
                  subtitle: 'Scan your QR code',
                  onTap: () {
                    showMessage('Check-in feature coming soon!');
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _serviceCard(
                  icon: Icons.notifications_active_rounded,
                  title: 'Notifications',
                  subtitle: 'Arrival time alerts',
                  onTap: () {
                    showMessage('Notifications coming soon!');
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          // UPCOMING APPOINTMENT
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Upcoming Appointment',
                style: TextStyle(
                  color: darkGreen,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {
                  showMessage('No appointments to display yet.');
                },
                child: const Text(
                  'View All',
                  style: TextStyle(
                    color: primaryTeal,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFDCEAE7),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: lightMint,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.medical_services_outlined,
                        color: primaryTeal,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'No appointment booked',
                            style: TextStyle(
                              color: darkGreen,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Your upcoming visits will appear here.',
                            style: TextStyle(
                              color: Color(0xFF82938F),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                const Divider(color: Color(0xFFE5EFEC)),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      color: primaryTeal,
                      size: 17,
                    ),
                    const SizedBox(width: 7),
                    const Expanded(
                      child: Text(
                        'Book an appointment to get started.',
                        style: TextStyle(
                          color: Color(0xFF82938F),
                          fontSize: 11,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        openHospitalList();
                      },
                      child: const Text(
                        'Book Now',
                        style: TextStyle(
                          color: primaryTeal,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          // HELP SECTION
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: lightMint,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.support_agent_rounded,
                  color: primaryTeal,
                  size: 30,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Need Assistance?',
                        style: TextStyle(
                          color: darkGreen,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'We are here to help you with your hospital visits.',
                        style: TextStyle(
                          color: Color(0xFF82938F),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // REUSABLE SERVICE CARD
  Widget _serviceCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: lightMint,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: primaryTeal,
                size: 23,
              ),
            ),
            const SizedBox(height: 13),
            Text(
              title,
              style: const TextStyle(
                color: darkGreen,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: const TextStyle(
                color: Color(0xFF82938F),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}