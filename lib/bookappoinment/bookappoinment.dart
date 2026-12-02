import 'package:flutter/material.dart';
import '../dashboard.dart'
    show primaryTeal, darkGreen, backgroundColor, lightMint;
import 'departmentspage.dart';
import 'doctorpage.dart';

class Hospital {
  final String name;
  final String location;
  final List<Department> departments;

  const Hospital({
    required this.name,
    required this.location,
    this.departments = const [],
  });
}

class HospitalSelectionPage extends StatelessWidget {
  const HospitalSelectionPage({super.key});

  // The 5 hospitals shown to the patient
  static const List<Hospital> hospitals = [
    Hospital(
      name: 'Jinnah International Hospital',
      location: 'Abbottabad',
      departments: [
        Department(
          name: 'Orthopedics',
          description: 'Bone, joint, and spine deformity care.',
          icon: Icons.accessibility_new_rounded,
          doctors: [
            Doctor(
              name: 'Asst. Prof. Dr. Muhammad Basharat',
              designation: 'Assistant Professor / Orthopedic Surgeon',
              qualification: 'MBBS, FCPS (Orthopedic Surgery)',
              experience: '10 years experience',
              timing: 'Mon - Fri, 9:00 AM - 1:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Asst. Prof. Dr. Rehman Shinwari',
              designation: 'Consultant Orthopedic & Trauma Surgeon',
              qualification: 'MBBS, FCPS (Orthopedic Surgery)',
              experience: '7+ years experience',
              timing: 'Mon, Wed, Fri, 2:00 PM - 6:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Asst. Prof. Dr. Asadullah Burki',
              designation: 'Consultant Orthopedic Surgeon',
              qualification: 'MBBS, FCPS (Orthopedic Surgery), SCFHS Licensed',
              experience: '6–7+ years experience (post-fellowship)',
              timing: 'Tue, Thu, Sat, 10:00 AM - 2:00 PM',
              isAvailable: false,
            ),
            Doctor(
              name: 'Prof. Dr. Mian Amjad Ali',
              designation: 'Professor / Orthopedic Surgeon',
              qualification: 'MBBS, MD, PhD (Orthopedics & Traumatology)',
              experience: '18–20 years experience',
              timing: 'Mon - Sat, 4:00 PM - 8:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Shams ul Arfeen Rauf',
              designation: 'Orthopedic Surgeon',
              qualification:
                  'MBBS, FCPS (Orthopedic Surgery), International Fellowships',
              experience: '13–18 years experience',
              timing: 'Tue & Thu, 11:00 AM - 3:00 PM',
              isAvailable: false,
            ),
          ],
        ),
        Department(
          name: 'Neurosurgery',
          description: 'Brain, spine, and neurological surgical care.',
          icon: Icons.psychology_rounded,
          doctors: [
            Doctor(
              name: 'Asst. Prof. Dr. Waseef Ullah',
              designation: 'Assistant Professor / Head of Neurosurgery',
              qualification: 'MBBS, FCPS (Neurosurgery), AANS Member',
              experience: '8+ years experience',
              timing: 'Mon - Sat, 10:00 AM - 2:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Urology',
          description: 'Urological conditions and stone treatments.',
          icon: Icons.water_drop_outlined,
          doctors: [
            Doctor(
              name: 'Dr. Ehsan Ul Islam',
              designation: 'Senior Registrar, Department of Urology',
              qualification:
                  'MBBS, FCPS (Urology), MRCS (Ireland), CHPE, Fellowship in Stone & Endourology',
              experience: '8+ years experience',
              timing: 'Mon, Wed, Fri, 11:00 AM - 3:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'ENT (Ear, Nose & Throat)',
          description: 'Ear, nose, and throat services.',
          icon: Icons.hearing_rounded,
          doctors: [
            Doctor(
              name: 'Asst. Prof. Dr. Ahsan Qureshi',
              designation: 'Visiting ENT Surgeon',
              qualification: 'MBBS, FCPS',
              timing: 'Mon, Wed, Fri, 2:00 PM - 6:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Prof. Dr. Muhammad Younas',
              designation: 'Professor, ENT Faculty',
              timing: 'Mon - Thu, 9:00 AM - 1:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Naik Muhammad',
              designation: 'ENT Faculty',
              timing: 'Tue, Thu, Sat, 10:00 AM - 2:00 PM',
              isAvailable: false,
            ),
            Doctor(
              name: 'Dr. Haleema Nazneen',
              designation: 'ENT Faculty',
              timing: 'Mon - Sat, 4:00 PM - 8:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Ophthalmology (Eye)',
          description: 'Eye care and vision services.',
          icon: Icons.visibility_outlined,
          doctors: [
            Doctor(
              name: 'Prof. Dr. Muhammad Khalid Bin Saleem',
              designation: 'Head of Ophthalmology',
              experience: '25+ years experience',
              timing: 'Mon - Fri, 9:00 AM - 1:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Muhammad Amir Khan',
              designation: 'Consultant Ophthalmologist',
              qualification: 'MBBS, FCPS',
              timing: 'Mon, Wed, Fri, 3:00 PM - 7:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Zubairullah',
              designation: 'Ophthalmology Faculty',
              timing: 'Tue, Thu, 10:00 AM - 2:00 PM',
              isAvailable: false,
            ),
            Doctor(
              name: 'Dr. Zainab Faisal',
              designation: 'Ophthalmology Faculty',
              timing: 'Mon - Sat, 2:00 PM - 6:00 PM',
              isAvailable: true,
            ),
          ],
        ),
      ],
    ),
    Hospital(
      name: 'Al Rasheed Hospital',
      location: 'Abbottabad',
      departments: [
        Department(
          name: 'Urology & Nephrology',
          description:
              'Kidney care, dialysis services, stone procedures, and urological surgery.',
          icon: Icons.water_drop_outlined,
          doctors: [
            Doctor(
              name: 'Dr. Syed Rafi Ud Din Shah',
              designation: 'Urologist (Head of Urology Unit)',
              qualification:
                  'MBBS, FCPS (General Surgery), FCPS (Urology & Renal Transplant)',
              timing: 'Mon - Sat, 10:00 AM - 2:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. M. Usman Zia',
              designation: 'Consultant Nephrologist',
              timing: 'Mon, Tue, Fri, 2:00 PM - 8:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'General & Laparoscopic Surgery',
          description: 'General surgical and minimally invasive procedures.',
          icon: Icons.medical_services_outlined,
          doctors: [
            Doctor(
              name: 'Dr. Ismail Akbar',
              designation: 'Senior General & Laparoscopic Surgeon',
              experience: '25+ years experience',
              timing: 'Mon, Wed, Sat, 3:00 PM - 7:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Misbah Ullah',
              designation: 'General & Laparoscopic Surgeon',
              timing: 'Mon - Fri, 8:00 AM - 2:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Uzair Arif',
              designation: 'General, Laparoscopic & Bariatric Surgeon',
              timing: 'Friday, 8:00 AM - 8:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Syed Rafi Ud Din Shah',
              designation: 'General Surgeon & Urologist',
              qualification:
                  'MBBS, FCPS (General Surgery), FCPS (Urology & Renal Transplant)',
              timing: 'Mon - Sat, 10:00 AM - 2:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Gynecology & Obstetrics',
          description: 'Women\'s health, pregnancy, and labour care.',
          icon: Icons.pregnant_woman_rounded,
          doctors: [
            Doctor(
              name: 'Dr. Nafeesa Malik',
              designation: 'Obstetrician & Gynecologist',
              qualification:
                  'MRCOG (UK), MFSRH (UK), PG Diploma in Community Gynaecology (UK)',
              timing: 'Mon, Wed, Fri, 10:00 AM - 2:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Hajra Iqbal',
              designation: 'Obstetrician & Gynecologist',
              qualification: 'MBBS, FCPS (Obstetrics & Gynaecology)',
              timing: 'Daily, 9:00 AM - 1:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Hina Fayyaz',
              designation: 'Obstetrician & Gynecologist',
              qualification: 'MBBS, MCPS, CHPE',
              timing: 'Fri & Sat, 4:00 PM - 8:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Pediatrics & Neonatal Nursery',
          description: 'Child healthcare and newborn nursery services.',
          icon: Icons.child_care_rounded,
          doctors: [
            Doctor(
              name: 'Prof. Dr. Malik Mehmood Alam',
              designation: 'Professor, Pediatrics & NICU',
              qualification: 'DCH, FCPS (Pakistan), MRCPCH (UK), FRCPCH (UK)',
              timing: 'Daily, 10:00 AM - 1:30 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Ghulam Muhayudin Marwat',
              designation: 'Pediatrician',
              timing: 'Mon - Fri, 4:00 PM - 8:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Aamir Naseem',
              designation: 'Visiting Pediatrician',
              timing: 'Saturday, 10:00 AM - 2:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Orthopedics & Rheumatology',
          description: 'Bone, joint, and musculoskeletal care.',
          icon: Icons.accessibility_new_rounded,
          doctors: [
            Doctor(
              name: 'Asst. Prof. Dr. Muhammad Arshad',
              designation: 'Assistant Professor / Rheumatologist',
              qualification:
                  'MBBS, FCPS (Internal Medicine), FCPS (Rheumatology), SCE (Rheumatology), MRCP (UK)',
              experience: '16 years experience',
              timing: 'Every Monday, 6:00 PM - 9:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Neurology & Neurosurgery',
          description: 'Brain, spine, and nerve conditions.',
          icon: Icons.psychology_rounded,
          doctors: [
            Doctor(
              name: 'Asst. Prof. Dr. Zahid Hassan',
              designation: 'Assistant Professor / Neurologist',
              qualification:
                  'MBBS, FCPS (Neurology), Fellowship in Stroke & Vascular Neurology',
              timing: 'Mon - Fri, 5:00 PM - 8:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Asst. Prof. Dr. Ibrahim Mushtaq',
              designation: 'Assistant Professor / Neurosurgeon',
              qualification: 'MBBS, FCPS (Neurosurgery), CHPE',
              experience: '10 years experience',
              timing: 'Mon, Wed, Sat, 10:00 AM - 2:00 PM',
              isAvailable: true,
            ),
          ],
        ),
      ],
    ),
    Hospital(
      name: 'Al Falah International Hospital',
      location: 'Abbottabad',
      departments: [
        Department(
          name: 'General & Laparoscopic Surgery',
          description: 'General operations and procedures such as TURP.',
          icon: Icons.medical_services_outlined,
          doctors: [
            Doctor(
              name: 'Asst. Prof. Dr. Haris Ali Khan',
              designation: 'General & Laparoscopic Surgeon',
              qualification: 'MBBS, FCPS, MRCS (Edinburgh)',
              experience: '7+ years experience',
              timing: 'Mon - Fri, 10:00 AM - 2:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Zenab Noorain',
              designation: 'General Surgeon',
              qualification: 'MBBS, FCPS',
              experience: '8+ years experience',
              timing: 'Mon, Wed, Sat, 4:00 PM - 8:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Gynecology & Obstetrics',
          description: 'Women\'s health, maternity, and gynecological care.',
          icon: Icons.pregnant_woman_rounded,
          doctors: [
            Doctor(
              name: 'Dr. Tanzeela Tariq',
              designation: 'Classified Gynecologist & Obstetrician',
              timing: 'Mon - Sat, 9:30 AM - 1:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'General Medicine',
          description:
              'Diagnosis and management of acute and chronic illnesses.',
          icon: Icons.healing_rounded,
          doctors: [
            Doctor(
              name: 'Dr. Ehtesham',
              designation: 'Medicine Specialist',
              qualification: 'MBBS, FCPS (Medicine)',
              timing: 'Mon - Fri, 10:00 AM - 2:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Saeed',
              designation: 'General Physician / Medical Officer',
              qualification: 'MBBS',
              timing: 'Mon - Sat, 4:00 PM - 8:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Radiology & Diagnostics',
          description: 'Imaging and diagnostic testing services.',
          icon: Icons.monitor_heart_outlined,
        ),
        Department(
          name: 'Dermatology & Dentistry',
          description: 'Skin and dental care.',
          icon: Icons.face_retouching_natural_rounded,
        ),
      ],
    ),
    Hospital(
      name: 'Allied Specialist Hospital',
      location: 'Abbottabad',
      departments: [
        Department(
          name: 'General & Laparoscopic Surgery',
          description:
              'Gallbladder, appendix, hernia, cancer, and bariatric (weight-loss) surgery.',
          icon: Icons.medical_services_outlined,
          doctors: [
            Doctor(
              name: 'Asst. Prof. Dr. Nadir Saifullah Khan',
              designation:
                  'Consultant General, Advanced Laparoscopic & Bariatric Surgeon',
              timing: 'Mon - Sat, 4:00 PM - 8:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Faryal Saeed',
              designation: 'General & Breast Surgeon',
              qualification: 'MBBS, FCPS',
              timing: 'Mon - Fri, 3:00 PM - 8:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Cardiology',
          description: 'Heart and blood vessel care.',
          icon: Icons.favorite_outline_rounded,
        ),
        Department(
          name: 'Gastroenterology & Endoscopy',
          description: 'Stomach, liver, and digestive system care.',
          icon: Icons.restaurant_outlined,
          doctors: [
            Doctor(
              name: 'Dr. Zabih Ullah',
              designation: 'Consultant Gastroenterologist & Hepatologist',
              qualification: 'MBBS, FCPS (Gastroenterology)',
              timing: 'Mon - Sat, 3:00 PM - 7:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Orthopedics',
          description: 'Bone, joint, and spine care.',
          icon: Icons.accessibility_new_rounded,
        ),
        Department(
          name: 'Gynecology & Obstetrics',
          description: 'Women\'s health, pregnancy, and labour care.',
          icon: Icons.pregnant_woman_rounded,
          doctors: [
            Doctor(
              name: 'Assoc. Prof. Dr. Nadia Khan Jawad',
              designation: 'Consultant Gynecologist & Obstetrician',
              qualification: 'MBBS, FCPS',
              timing: 'Mon - Sat, 3:00 PM - 7:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Neurology',
          description: 'Brain, spine, and nerve conditions.',
          icon: Icons.psychology_rounded,
          doctors: [
            Doctor(
              name: 'Dr. Jawad Hussain',
              designation: 'Consultant Neurologist / Neuro-Physician',
              qualification: 'MBBS, FCPS (Neurology)',
              timing: 'Mon - Fri, 4:00 PM - 8:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Mubbashir Ali Baig',
              designation: 'Consultant Neurosurgeon',
              qualification: 'MBBS, MS (Neurosurgery)',
              experience: '10+ years experience',
              timing: 'Mon, Wed, Sat, 10:00 AM - 2:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Urology & Kidney Stone Care',
          description: 'Urological conditions and kidney stone treatment.',
          icon: Icons.water_drop_outlined,
        ),
        Department(
          name: 'Pediatrics & Neonatal Care',
          description: 'Child healthcare and newborn care.',
          icon: Icons.child_care_rounded,
        ),
        Department(
          name: 'ENT (Ear, Nose & Throat)',
          description: 'Ear, nose, and throat services.',
          icon: Icons.hearing_rounded,
        ),
        Department(
          name: 'Dermatology',
          description: 'Skin, hair, and nail care.',
          icon: Icons.face_retouching_natural_rounded,
        ),
        Department(
          name: 'Psychiatry & Mental Health',
          description: 'Mental health assessment and treatment.',
          icon: Icons.self_improvement_rounded,
        ),
        Department(
          name: 'Pulmonology',
          description: 'Lung and breathing conditions.',
          icon: Icons.air_rounded,
          doctors: [
            Doctor(
              name: 'Dr. Mohammad Yasin',
              designation: 'Consultant Pulmonologist & Chest Specialist',
              qualification: 'MBBS, MCPS, FCPS (Pulmonology)',
              experience: '25+ years experience',
              timing: 'Mon - Wed, 5:00 PM - 6:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Dental, Oral & Maxillofacial Surgery',
          description: 'Dental care and oral and jaw surgery.',
          icon: Icons.mood_rounded,
          doctors: [
            Doctor(
              name: 'Dr. Samavia Mazhar',
              designation: 'Dental Surgeon',
              timing: 'Mon - Sat, 10:00 AM - 2:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Fahad Ashfaq',
              designation: 'Dental Surgeon',
              timing: 'Mon - Sat, 2:00 PM - 10:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Physiotherapy',
          description: 'Physical therapy and rehabilitation.',
          icon: Icons.directions_run_rounded,
          doctors: [
            Doctor(
              name: 'Dr. Rasheed Ahmed',
              designation:
                  'Consultant Physiotherapist & Clinical Rehabilitationist',
              qualification: 'DPT, MS (Neuro-Musculoskeletal Physiotherapy)',
              experience: '12+ years experience',
              timing: 'Mon - Fri, 4:00 PM - 9:30 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Nutrition & Dietetics',
          description: 'Diet planning and nutritional counselling.',
          icon: Icons.apple_rounded,
          doctors: [
            Doctor(
              name: 'Dietitian Bisma',
              designation: 'Clinical Nutritionist & Dietitian',
              qualification: 'DDNS, Diploma',
              experience: '4+ years experience',
              timing: 'Mon - Thu & Sat, 1:00 PM - 4:00 PM',
              isAvailable: true,
            ),
          ],
        ),
      ],
    ),
    Hospital(
      name: 'Valley Medical Complex',
      location: 'Abbottabad',
      departments: [
        Department(
          name: 'Emergency & Trauma',
          description: 'Round-the-clock emergency and trauma care.',
          icon: Icons.emergency_outlined,
        ),
        Department(
          name: 'General Surgery',
          description: 'General surgical procedures and operations.',
          icon: Icons.medical_services_outlined,
          doctors: [
            Doctor(
              name: 'Prof. Dr. Ali Akbar',
              designation: 'General Surgeon',
              qualification: 'MBBS, FCPS',
              timing: 'Mon - Fri, 10:00 AM - 1:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Mohammad Akbar',
              designation: 'General Surgeon',
              qualification: 'MBBS, FCPS (Surgery)',
              experience: '30 years experience',
              timing: 'Mon - Fri, 1:00 PM - 2:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Internal Medicine',
          description:
              'Diagnosis and treatment of adult illnesses and chronic conditions.',
          icon: Icons.healing_rounded,
          doctors: [
            Doctor(
              name: 'Dr. Naeem Ullah Shams',
              designation: 'Nephrologist & Internal Medicine Specialist',
              timing: 'Mon - Fri, 5:00 PM - 8:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Rashid Ali',
              designation: 'Medical Specialist',
              timing: 'Mon - Sat, 10:00 AM - 2:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Atique Ur Rehman',
              designation: 'Medical Specialist',
              timing: 'Mon, Wed, Fri, 2:00 PM - 6:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Gynaecology & Obstetrics',
          description:
              'Women\'s health, pregnancy, delivery and modern maternity care.',
          icon: Icons.pregnant_woman_rounded,
          doctors: [
            Doctor(
              name: 'Dr. Nafeesa Malik',
              designation: 'Consultant Obstetrician & Gynaecologist',
              qualification: 'MBBS, DGO, MCPS, MRCOG (UK), MSRH (UK)',
              timing: 'Tue, Thu, Sat, 10:00 AM - 2:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Hina Fayyaz',
              designation: 'Consultant Obstetrician & Gynaecologist',
              qualification: 'MBBS, MCPS',
              timing: 'Mon, Wed, Fri, 3:00 PM - 7:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Paediatrics & Neonatology',
          description:
              'Care for newborns, infants and children, with a dedicated nursery.',
          icon: Icons.child_care_rounded,
          doctors: [
            Doctor(
              name: 'Dr. Malik Mahmood Alam',
              designation: 'Consultant Paediatrician & Neonatologist',
              qualification: 'MBBS, DCH, FCPS (Paeds), MRCP (UK), FRCP (UK)',
              timing: 'Mon - Fri, 3:00 PM - 6:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Orthopaedic Surgery',
          description:
              'Bones, joints and fractures, from trauma to joint replacement.',
          icon: Icons.accessibility_new_rounded,
          doctors: [
            Doctor(
              name: 'Asst. Prof. Dr. Muhammad Usman',
              designation: 'Orthopaedic Surgeon',
              qualification: 'MBBS, MS, Fellow Orthoplasty',
              timing: 'Mon - Sat, 10:00 AM - 2:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'ENT — Ear, Nose & Throat',
          description:
              'Medical and surgical care for ear, nose, throat and sinus problems.',
          icon: Icons.hearing_rounded,
        ),
        Department(
          name: 'Ophthalmology — Eye',
          description:
              'Complete eye care, cataract surgery and vision correction.',
          icon: Icons.visibility_outlined,
        ),
        Department(
          name: 'Cardiology',
          description:
              'Heart care, ECG and management of cardiac and blood-pressure conditions.',
          icon: Icons.favorite_outline_rounded,
          doctors: [
            Doctor(
              name: 'Dr. Muhammad Yousuf Daud',
              designation: 'Cardiologist',
              experience: '16+ years experience',
              timing: 'Mon - Sat, 4:00 PM - 8:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Neurology & Neurosurgery',
          description:
              'Care for the brain, spine and nervous system, medical and surgical.',
          icon: Icons.psychology_rounded,
          doctors: [
            Doctor(
              name: 'Dr. Atifa Gilani',
              designation: 'Neurologist',
              qualification: 'MBBS, FCPS (Neurology), SCE Neurology',
              timing: 'Mon, 4:00 PM - 7:30 PM; Tue - Fri, 5:00 PM - 7:30 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Gastroenterology',
          description:
              'Digestive health, stomach, liver and intestinal conditions.',
          icon: Icons.restaurant_outlined,
          doctors: [
            Doctor(
              name: 'Dr. Sultan Zeb Khan',
              designation: 'Gastroenterologist & Hepatologist',
              qualification: 'FCPS (Gastroenterology & Hepatology)',
              timing: 'Mon - Sat, 3:00 PM - 7:00 PM',
              isAvailable: true,
            ),
          ],
        ),
        Department(
          name: 'Dentistry',
          description:
              'Dental check-ups, fillings, extractions and oral surgery.',
          icon: Icons.mood_rounded,
        ),
        Department(
          name: 'Radiology & Imaging',
          description: 'X-ray, ultrasound, CT and other imaging services.',
          icon: Icons.monitor_heart_outlined,
        ),
        Department(
          name: 'Diagnostic Laboratory',
          description: 'Blood tests and laboratory diagnostic services.',
          icon: Icons.biotech_outlined,
        ),
        Department(
          name: 'Physiotherapy & Rehabilitation',
          description: 'Physical therapy and rehabilitation care.',
          icon: Icons.directions_run_rounded,
          doctors: [
            Doctor(
              name: 'Col. (R) Dr. Zahid Rustam',
              designation: 'Rehabilitation Medicine & Pain Management',
              qualification:
                  'MBBS, FCPS (Physical Medicine & Rehabilitation), Diploma in Clinical Neurology (UK)',
              experience: '25 years experience',
              timing: 'Mon - Fri, 11:00 AM - 3:00 PM',
              isAvailable: true,
            ),
            Doctor(
              name: 'Dr. Fizza Farooq Abbasi',
              designation: 'Physiotherapist',
              qualification: 'DPT',
              experience: '4 years experience',
              timing: 'Mon - Sat, 4:00 PM - 8:00 PM',
              isAvailable: true,
            ),
          ],
        ),
      ],
    ),
  ];

  void _onHospitalSelected(BuildContext context, Hospital hospital) {
    // Hospitals whose departments are not added yet
    if (hospital.departments.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${hospital.name} departments coming soon!'),
          backgroundColor: primaryTeal,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DepartmentPage(
          hospitalName: hospital.name,
          departments: hospital.departments,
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
          'Select Hospital',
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
            const Text(
              'Choose a hospital',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Select the hospital where you want to book your appointment.',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF82938F),
              ),
            ),

            const SizedBox(height: 22),

            ...hospitals.map(
              (hospital) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _hospitalCard(context, hospital),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // REUSABLE HOSPITAL CARD
  Widget _hospitalCard(BuildContext context, Hospital hospital) {
    return InkWell(
      onTap: () => _onHospitalSelected(context, hospital),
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
              child: const Icon(
                Icons.local_hospital_rounded,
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
                    hospital.name,
                    style: const TextStyle(
                      color: darkGreen,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: Color(0xFF82938F),
                        size: 14,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        hospital.location,
                        style: const TextStyle(
                          color: Color(0xFF82938F),
                          fontSize: 11,
                        ),
                      ),
                    ],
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