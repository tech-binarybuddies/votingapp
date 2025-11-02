import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CivicConnect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          primary: const Color(0xFF2E7D32),
          secondary: const Color(0xFF4CAF50),
          tertiary: const Color(0xFF81C784),
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF2E7D32),
          unselectedItemColor: Colors.grey[600],
          elevation: 8,
        ),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide(color: Color(0xFF2E7D32), width: 2),
          ),
        ),
      ),
      home: const OnboardingScreen(),
    );
  }
}

// Onboarding Screen
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final List<String> interests = [
    'Education',
    'Healthcare',
    'Environment',
    'Social Justice',
    'Economy'
  ];
  final List<bool> selected = List.generate(5, (index) => false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Select your interests',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: List.generate(interests.length, (index) {
                  return ChoiceChip(
                    label: Text(interests[index]),
                    selected: selected[index],
                    selectedColor: const Color(0xFF2E7D32),
                    onSelected: (selected) {
                      setState(() {
                        this.selected[index] = selected;
                      });
                    },
                  );
                }),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const HomeScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E7D32),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Get Started',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Home Screen
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final List<Widget> _screens = [
    const DashboardScreen(),
    const EducationHubScreen(),
    const HealthcareScreen(),
    const SustainabilityScreen(),
    const SocialJusticeScreen(),
    const EconomicScreen(),
    const CivicScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Education'),
          BottomNavigationBarItem(icon: Icon(Icons.health_and_safety), label: 'Health'),
          BottomNavigationBarItem(icon: Icon(Icons.eco), label: 'Eco'),
          BottomNavigationBarItem(icon: Icon(Icons.balance), label: 'Justice'),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: 'Economy'),
          BottomNavigationBarItem(icon: Icon(Icons.poll), label: 'Civic'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// Dashboard Screen
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Good morning, Alex!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Here are your personalized recommendations',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),
              _buildRecommendationCard(
                context,
                '🌱 Join a Tree Planting Event',
                'This Saturday at Central Park',
                Icons.eco,
                const Color(0xFF4CAF50),
              ),
              const SizedBox(height: 16),
              _buildRecommendationCard(
                context,
                '📚 Free Python Course',
                'Start learning coding today',
                Icons.code,
                const Color(0xFF2196F3),
              ),
              const SizedBox(height: 16),
              _buildRecommendationCard(
                context,
                '🏥 Free Health Screening',
                'Blood pressure check this week',
                Icons.local_hospital,
                const Color(0xFFF44336),
              ),
              const SizedBox(height: 20),
              const Text(
                'Your Impact This Week',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildImpactMetric('Volunteer Hours', '5', Icons.volunteer_activism),
                  _buildImpactMetric('CO2 Saved', '12kg', Icons.eco),
                  _buildImpactMetric('Courses', '2', Icons.school),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecommendationCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // Navigate to relevant screen
        },
      ),
    );
  }

  Widget _buildImpactMetric(String label, String value, IconData icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: const Color(0xFF2E7D32)),
        ),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}

// Education Hub Screen
class EducationHubScreen extends StatelessWidget {
  const EducationHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Education Hub'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Courses'),
              Tab(text: 'Tutoring'),
              Tab(text: 'Scholarships'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            CoursesScreen(),
            TutoringScreen(),
            ScholarshipsScreen(),
          ],
        ),
      ),
    );
  }
}

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final courses = [
      {'title': 'Introduction to Python', 'provider': 'Coursera', 'rating': 4.8},
      {'title': 'Financial Literacy 101', 'provider': 'Khan Academy', 'rating': 4.7},
      {'title': 'Health Literacy Basics', 'provider': 'edX', 'rating': 4.6},
      {'title': 'Environmental Science', 'provider': 'FutureLearn', 'rating': 4.5},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF2E7D32).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.play_circle_outline, color: Color(0xFF2E7D32)),
            ),
            title: Text(course['title'].toString()),
            subtitle: Text('${course['provider']} • ★ ${course['rating']}'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CourseDetailScreen()),
              );
            },
          ),
        );
      },
    );
  }
}

class CourseDetailScreen extends StatelessWidget {
  const CourseDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Python Course')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const AspectRatio(
            aspectRatio: 16 / 9,
            child: Placeholder(color: Colors.grey),
          ),
          const SizedBox(height: 16),
          const Text(
            'Introduction to Python',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('Learn the basics of Python programming', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 20),
          const Text('What you\'ll learn:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...List.generate(4, (index) {
            return Row(
              children: [
                const Icon(Icons.check_circle, color: Color(0xFF2E7D32), size: 18),
                const SizedBox(width: 8),
                Text('Module ${index + 1} content'),
              ],
            );
          }),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              
            ),
            child: const Text('Enroll for Free', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class TutoringScreen extends StatelessWidget {
  const TutoringScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tutors = [
      {'name': 'Sarah Johnson', 'subject': 'Mathematics', 'rating': 4.9, 'price': '\$20/hr'},
      {'name': 'Michael Chen', 'subject': 'Computer Science', 'rating': 4.8, 'price': '\$25/hr'},
      {'name': 'Aisha Patel', 'subject': 'Biology', 'rating': 4.7, 'price': '\$18/hr'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tutors.length,
      itemBuilder: (context, index) {
        final tutor = tutors[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: CircleAvatar(
              backgroundColor: Colors.grey[300],
              child: Text(tutor['name'].toString().substring(0, 1)),
            ),
            title: Text(tutor['name'].toString()),
            subtitle: Text('${tutor['subject']} • ★ ${tutor['rating']} • ${tutor['price']}'),
            trailing: const Icon(Icons.message, color: Color(0xFF2E7D32)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TutorProfileScreen()),
              );
            },
          ),
        );
      },
    );
  }
}

class TutorProfileScreen extends StatelessWidget {
  const TutorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sarah Johnson')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 50,
              backgroundColor: Colors.grey[300],
              child: const Text('SJ', style: TextStyle(fontSize: 32)),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Mathematics Tutor',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('5+ years experience • ★ 4.9 (128 reviews)'),
          const SizedBox(height: 20),
          const Text('About:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text(
            'I specialize in helping students understand complex mathematical concepts through practical examples and personalized learning plans.',
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              
            ),
            child: const Text('Book Session', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class ScholarshipsScreen extends StatelessWidget {
  const ScholarshipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scholarships = [
      {
        'name': 'Green Future Scholarship',
        'amount': '\$5,000',
        'deadline': '2023-12-15',
        'eligibility': 'Environmental Studies'
      },
      {
        'name': 'Tech Innovators Grant',
        'amount': '\$3,000',
        'deadline': '2023-11-30',
        'eligibility': 'Computer Science'
      },
      {
        'name': 'Community Health Scholarship',
        'amount': '\$4,000',
        'deadline': '2024-01-10',
        'eligibility': 'Public Health'
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: scholarships.length,
      itemBuilder: (context, index) {
        final scholarship = scholarships[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  scholarship['name'].toString(),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.attach_money, size: 16, color: Colors.green),
                    const SizedBox(width: 4),
                    Text(scholarship['amount'].toString()),
                    const SizedBox(width: 16),
                    const Icon(Icons.date_range, size: 16, color: Colors.blue),
                    const SizedBox(width: 4),
                    Text(scholarship['deadline'].toString()),
                  ],
                ),
                const SizedBox(height: 8),
                Text('Eligibility: ${scholarship['eligibility']}'),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E7D32),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                  child: const Text('Apply Now', style: TextStyle(color: Colors.white, fontSize: 14)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Healthcare Screen
class HealthcareScreen extends StatelessWidget {
  const HealthcareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Healthcare'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Telemedicine'),
              Tab(text: 'Resources'),
              Tab(text: 'Wellness'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            TelemedicineScreen(),
            HealthResourcesScreen(),
            WellnessScreen(),
          ],
        ),
      ),
    );
  }
}

class TelemedicineScreen extends StatelessWidget {
  const TelemedicineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final doctors = [
      {'name': 'Dr. Emily Rodriguez', 'specialty': 'General Medicine', 'available': true},
      {'name': 'Dr. James Wilson', 'specialty': 'Mental Health', 'available': false},
      {'name': 'Dr. Lisa Chen', 'specialty': 'Pediatrics', 'available': true},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: doctors.length,
      itemBuilder: (context, index) {
        final doctor = doctors[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: CircleAvatar(
              backgroundColor: Colors.grey[300],
              child: Text(doctor['name'].toString().substring(0, 1)),
            ),
            title: Text(doctor['name'].toString()),
            subtitle: Text(doctor['specialty'].toString()),
            trailing: doctor['available'] as bool
                ? const Icon(Icons.videocam, color: Colors.green)
                : const Text('Unavailable', style: TextStyle(color: Colors.red)),
            onTap: () {
              if (doctor['available'] as bool) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const VideoConsultationScreen()),
                );
              }
            },
          ),
        );
      },
    );
  }
}

class VideoConsultationScreen extends StatelessWidget {
  const VideoConsultationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Video Consultation'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.phone),
            color: Colors.red,
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.videocam),
            color: Colors.green,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.grey[200],
              child: const Center(
                child: Text('Video Feed', style: TextStyle(fontSize: 24)),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(Icons.mic, 'Mute'),
                _buildActionButton(Icons.videocam_off, 'Camera'),
                _buildActionButton(Icons.message, 'Chat'),
                _buildActionButton(Icons.share, 'Share'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 24),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class HealthResourcesScreen extends StatelessWidget {
  const HealthResourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final resources = [
      {'name': 'Community Health Center', 'type': 'Clinic', 'distance': '1.2 miles'},
      {'name': 'Mental Health Support Group', 'type': 'Support', 'distance': '0.8 miles'},
      {'name': 'Vaccination Site', 'type': 'Vaccination', 'distance': '2.5 miles'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: resources.length,
      itemBuilder: (context, index) {
        final resource = resources[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF2E7D32).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.local_hospital, color: Color(0xFF2E7D32)),
            ),
            title: Text(resource['name'].toString()),
            subtitle: Text('${resource['type']} • ${resource['distance']}'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ResourceDetailScreen()),
              );
            },
          ),
        );
      },
    );
  }
}

class ResourceDetailScreen extends StatelessWidget {
  const ResourceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Community Health Center')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const AspectRatio(
            aspectRatio: 16 / 9,
            child: Placeholder(color: Colors.grey),
          ),
          const SizedBox(height: 16),
          const Text(
            'Community Health Center',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('123 Main Street, City, State'),
          const SizedBox(height: 20),
          const Text('Services:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...List.generate(3, (index) {
            return Row(
              children: [
                const Icon(Icons.check_circle, color: Color(0xFF2E7D32), size: 18),
                const SizedBox(width: 8),
                const Text('Primary Care Services'),
              ],
            );
          }),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              
            ),
            child: const Text('Get Directions', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class WellnessScreen extends StatelessWidget {
  const WellnessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Your Wellness Plan',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        _buildWellnessCard('Daily Steps', '8,432', 'Goal: 10,000', Icons.directions_walk),
        const SizedBox(height: 16),
        _buildWellnessCard('Sleep', '7h 22m', 'Goal: 8h', Icons.bedtime),
        const SizedBox(height: 16),
        _buildWellnessCard('Water', '6 glasses', 'Goal: 8 glasses', Icons.water_drop),
        const SizedBox(height: 20),
        const Text(
          'Health Alerts',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            leading: const Icon(Icons.notifications_active, color: Colors.orange),
            title: const Text('Flu Season Alert'),
            subtitle: const Text('Get your flu shot this week'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildWellnessCard(String title, String value, String goal, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF2E7D32).withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: const Color(0xFF2E7D32)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(goal, style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

// Sustainability Screen
class SustainabilityScreen extends StatelessWidget {
  const SustainabilityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Sustainability'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Footprint'),
              Tab(text: 'Projects'),
              Tab(text: 'Challenges'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            CarbonFootprintScreen(),
            SustainabilityProjectsScreen(),
            ChallengesScreen(),
          ],
        ),
      ),
    );
  }
}

class CarbonFootprintScreen extends StatelessWidget {
  const CarbonFootprintScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Your Carbon Footprint',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Center(
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey[200],
            ),
            child: const Center(
              child: Text(
                '4.2\nTons',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Reduction Tips',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ...List.generate(3, (index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFF4CAF50).withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.eco, color: Color(0xFF4CAF50)),
              ),
              title: const Text('Reduce meat consumption'),
              subtitle: const Text('Could save 0.8 tons CO2/year'),
            ),
          );
        }),
      ],
    );
  }
}

class SustainabilityProjectsScreen extends StatelessWidget {
  const SustainabilityProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      {'name': 'Downtown Cleanup', 'date': 'Oct 15, 2023', 'participants': '42'},
      {'name': 'Community Garden', 'date': 'Oct 22, 2023', 'participants': '28'},
      {'name': 'Tree Planting', 'date': 'Nov 5, 2023', 'participants': '65'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: projects.length,
      itemBuilder: (context, index) {
        final project = projects[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF4CAF50).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.nature, color: Color(0xFF4CAF50)),
            ),
            title: Text(project['name'].toString()),
            subtitle: Text('${project['date']} • ${project['participants']} participants'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProjectDetailScreen()),
              );
            },
          ),
        );
      },
    );
  }
}

class ProjectDetailScreen extends StatelessWidget {
  const ProjectDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Downtown Cleanup')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const AspectRatio(
            aspectRatio: 16 / 9,
            child: Placeholder(color: Colors.grey),
          ),
          const SizedBox(height: 16),
          const Text(
            'Downtown Cleanup',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('Join us for a community cleanup event'),
          const SizedBox(height: 20),
          const Text('Details:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Date: October 15, 2023\nTime: 9:00 AM - 12:00 PM\nLocation: Downtown Plaza'),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              
            ),
            child: const Text('Join Event', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final challenges = [
      {'name': 'Plastic-Free Week', 'progress': 75, 'reward': 'Badge'},
      {'name': 'Zero Waste Month', 'progress': 30, 'reward': 'Certificate'},
      {'name': 'Recycling Champion', 'progress': 100, 'reward': 'Trophy'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: challenges.length,
      itemBuilder: (context, index) {
        final challenge = challenges[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      challenge['name'].toString(),
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    Text(challenge['reward'].toString()),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: (challenge['progress'] as int) / 100,
                  backgroundColor: Colors.grey[300],
                  color: const Color(0xFF2E7D32),
                ),
                const SizedBox(height: 4),
                Text('${challenge['progress']}% complete'),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Social Justice Screen
class SocialJusticeScreen extends StatelessWidget {
  const SocialJusticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Social Justice'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Legal Aid'),
              Tab(text: 'Reporting'),
              Tab(text: 'Activism'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            LegalAidScreen(),
            IncidentReportingScreen(),
            ActivismScreen(),
          ],
        ),
      ),
    );
  }
}

class LegalAidScreen extends StatelessWidget {
  const LegalAidScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final resources = [
      {'name': 'Civil Rights Hotline', 'type': 'Phone', 'contact': '1-800-555-1234'},
      {'name': 'Legal Aid Society', 'type': 'Organization', 'contact': 'www.legalaid.org'},
      {'name': 'Discrimination Support', 'type': 'Online', 'contact': 'support@discrimination.org'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: resources.length,
      itemBuilder: (context, index) {
        final resource = resources[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF607D8B).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.gavel, color: Color(0xFF607D8B)),
            ),
            title: Text(resource['name'].toString()),
            subtitle: Text('${resource['type']} • ${resource['contact']}'),
            trailing: const Icon(Icons.call, color: Color(0xFF2E7D32)),
            onTap: () {},
          ),
        );
      },
    );
  }
}

class IncidentReportingScreen extends StatelessWidget {
  const IncidentReportingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Report an Incident',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        TextFormField(
          decoration: const InputDecoration(
            labelText: 'Incident Type',
            hintText: 'e.g., Discrimination, Harassment',
          ),
        ),
        const SizedBox(height: 16),
        TextFormField(
          decoration: const InputDecoration(
            labelText: 'Location',
            hintText: 'Where did it happen?',
          ),
        ),
        const SizedBox(height: 16),
        TextFormField(
          maxLines: 5,
          decoration: const InputDecoration(
            labelText: 'Description',
            hintText: 'Provide details about the incident',
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Your report will be handled confidentially',
          style: TextStyle(color: Colors.grey, fontSize: 12),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E7D32),
            
          ),
          child: const Text('Submit Report', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}

class ActivismScreen extends StatelessWidget {
  const ActivismScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final campaigns = [
      {'name': 'Education Equality', 'supporters': '1,245', 'goal': '2,000'},
      {'name': 'Healthcare for All', 'supporters': '892', 'goal': '1,500'},
      {'name': 'Environmental Justice', 'supporters': '2,156', 'goal': '3,000'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: campaigns.length,
      itemBuilder: (context, index) {
        final campaign = campaigns[index];
        final progress = double.parse(campaign['supporters'].toString().replaceAll(',', '')) /
            double.parse(campaign['goal'].toString().replaceAll(',', ''));
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  campaign['name'].toString(),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.grey[300],
                  color: const Color(0xFF2E7D32),
                ),
                const SizedBox(height: 4),
                Text('${campaign['supporters']} supporters • Goal: ${campaign['goal']}'),
                const SizedBox(height: 12),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E7D32),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      ),
                      child: const Text('Support', style: TextStyle(color: Colors.white, fontSize: 14)),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFF2E7D32)),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      ),
                      child: const Text('Share', style: TextStyle(color: Color(0xFF2E7D32), fontSize: 14)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Economic Screen
class EconomicScreen extends StatelessWidget {
  const EconomicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Economic Development'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Jobs'),
              Tab(text: 'Finance'),
              Tab(text: 'Business'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            JobFinderScreen(),
            FinancialLiteracyScreen(),
            EntrepreneurshipScreen(),
          ],
        ),
      ),
    );
  }
}

class JobFinderScreen extends StatelessWidget {
  const JobFinderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final jobs = [
      {'title': 'Software Developer', 'company': 'Tech Corp', 'type': 'Full-time'},
      {'title': 'Graphic Designer', 'company': 'Creative Studio', 'type': 'Freelance'},
      {'title': 'Retail Associate', 'company': 'Local Store', 'type': 'Part-time'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: jobs.length,
      itemBuilder: (context, index) {
        final job = jobs[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFFF9800).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.work, color: Color(0xFFFF9800)),
            ),
            title: Text(job['title'].toString()),
            subtitle: Text('${job['company']} • ${job['type']}'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const JobDetailScreen()),
              );
            },
          ),
        );
      },
    );
  }
}

class JobDetailScreen extends StatelessWidget {
  const JobDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Software Developer')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Software Developer',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('Tech Corp • Full-time • \$80,000 - \$100,000'),
          const SizedBox(height: 20),
          const Text('Description:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text(
            'We are looking for a skilled software developer with experience in Flutter and Firebase to join our growing team.',
          ),
          const SizedBox(height: 20),
          const Text('Requirements:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...List.generate(3, (index) {
            return Row(
              children: [
                const Icon(Icons.check_circle, color: Color(0xFF2E7D32), size: 18),
                const SizedBox(width: 8),
                const Text('3+ years experience in mobile development'),
              ],
            );
          }),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              
            ),
            child: const Text('Apply Now', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class FinancialLiteracyScreen extends StatelessWidget {
  const FinancialLiteracyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final resources = [
      {'title': 'Budgeting Basics', 'type': 'Course', 'duration': '30 min'},
      {'title': 'Investing 101', 'type': 'Workshop', 'duration': '1 hour'},
      {'title': 'Debt Management', 'type': 'Guide', 'duration': '20 min'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: resources.length,
      itemBuilder: (context, index) {
        final resource = resources[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFFF9800).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.attach_money, color: Color(0xFFFF9800)),
            ),
            title: Text(resource['title'].toString()),
            subtitle: Text('${resource['type']} • ${resource['duration']}'),
            trailing: const Icon(Icons.play_arrow, color: Color(0xFF2E7D32)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FinancialResourceScreen()),
              );
            },
          ),
        );
      },
    );
  }
}

class FinancialResourceScreen extends StatelessWidget {
  const FinancialResourceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Budgeting Basics')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Budgeting Basics',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          const Text('Learn how to create and maintain a personal budget'),
          const SizedBox(height: 20),
          const Text('Key Concepts:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...List.generate(4, (index) {
            return Row(
              children: [
                const Icon(Icons.check_circle, color: Color(0xFF2E7D32), size: 18),
                const SizedBox(width: 8),
                const Text('Track your income and expenses'),
              ],
            );
          }),
          const SizedBox(height: 20),
          const Text('Budget Calculator:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          TextFormField(
            decoration: const InputDecoration(labelText: 'Monthly Income'),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          TextFormField(
            decoration: const InputDecoration(labelText: 'Monthly Expenses'),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              
            ),
            child: const Text('Calculate Budget', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class EntrepreneurshipScreen extends StatelessWidget {
  const EntrepreneurshipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final resources = [
      {'title': 'Business Plan Template', 'type': 'Template'},
      {'title': 'Local Mentor Network', 'type': 'Network'},
      {'title': 'Small Business Grants', 'type': 'Funding'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: resources.length,
      itemBuilder: (context, index) {
        final resource = resources[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFFF9800).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.business, color: Color(0xFFFF9800)),
            ),
            title: Text(resource['title'].toString()),
            subtitle: Text(resource['type'].toString()),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const EntrepreneurshipResourceScreen()),
              );
            },
          ),
        );
      },
    );
  }
}

class EntrepreneurshipResourceScreen extends StatelessWidget {
  const EntrepreneurshipResourceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Business Plan Template')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Business Plan Template',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          const Text('Download our comprehensive business plan template'),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              
            ),
            child: const Text('Download Template', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF2E7D32)),
              
            ),
            child: const Text('Connect with Mentor', style: TextStyle(color: Color(0xFF2E7D32))),
          ),
        ],
      ),
    );
  }
}

// Civic Screen
class CivicScreen extends StatelessWidget {
  const CivicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Civic Engagement'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Government'),
              Tab(text: 'Petitions'),
              Tab(text: 'Voting'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            GovernmentScreen(),
            PetitionsScreen(),
            VotingScreen(),
          ],
        ),
      ),
    );
  }
}

class GovernmentScreen extends StatelessWidget {
  const GovernmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final meetings = [
      {'title': 'City Council Meeting', 'date': 'Oct 10, 2023', 'time': '6:00 PM'},
      {'title': 'Budget Hearing', 'date': 'Oct 17, 2023', 'time': '5:30 PM'},
      {'title': 'Zoning Board', 'date': 'Oct 24, 2023', 'time': '7:00 PM'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: meetings.length,
      itemBuilder: (context, index) {
        final meeting = meetings[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF9C27B0).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.location_city, color: Color(0xFF9C27B0)),
            ),
            title: Text(meeting['title'].toString()),
            subtitle: Text('${meeting['date']} • ${meeting['time']}'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MeetingDetailScreen()),
              );
            },
          ),
        );
      },
    );
  }
}

class MeetingDetailScreen extends StatelessWidget {
  const MeetingDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('City Council Meeting')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'City Council Meeting',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('October 10, 2023 • 6:00 PM - 8:00 PM'),
          const SizedBox(height: 20),
          const Text('Agenda:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...List.generate(3, (index) {
            return Row(
              children: [
                const Icon(Icons.check_circle, color: Color(0xFF2E7D32), size: 18),
                const SizedBox(width: 8),
                const Text('Public comments on new housing development'),
              ],
            );
          }),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              
            ),
            child: const Text('Add to Calendar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class PetitionsScreen extends StatelessWidget {
  const PetitionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final petitions = [
      {'title': 'Improve Public Transportation', 'signatures': '1,245', 'goal': '2,000'},
      {'title': 'Increase School Funding', 'signatures': '892', 'goal': '1,500'},
      {'title': 'Clean Energy Initiative', 'signatures': '2,156', 'goal': '3,000'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: petitions.length,
      itemBuilder: (context, index) {
        final petition = petitions[index];
        final progress = double.parse(petition['signatures'].toString().replaceAll(',', '')) /
            double.parse(petition['goal'].toString().replaceAll(',', ''));
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  petition['title'].toString(),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.grey[300],
                  color: const Color(0xFF2E7D32),
                ),
                const SizedBox(height: 4),
                Text('${petition['signatures']} signatures • Goal: ${petition['goal']}'),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E7D32),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  ),
                  child: const Text('Sign Petition', style: TextStyle(color: Colors.white, fontSize: 14)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class VotingScreen extends StatelessWidget {
  const VotingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Voter Information',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Upcoming Election',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 8),
                const Text('November 7, 2023'),
                const SizedBox(height: 16),
                const Text('Registration Deadline: October 15, 2023'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E7D32),
                    
                  ),
                  child: const Text('Check Registration Status', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const Icon(Icons.location_on, color: Color(0xFF2E7D32)),
            title: const Text('Find Your Polling Place'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const Icon(Icons.info, color: Color(0xFF2E7D32)),
            title: const Text('Voter ID Requirements'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
        ),
      ],
    );
  }
}

// Profile Screen
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 60,
              backgroundColor: Colors.grey[300],
              child: const Text('AJ', style: TextStyle(fontSize: 40)),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Alex Johnson',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('alex.johnson@email.com'),
          const SizedBox(height: 20),
          _buildProfileItem(Icons.school, 'Education', 'Completed 5 courses'),
          const SizedBox(height: 12),
          _buildProfileItem(Icons.health_and_safety, 'Health', 'Completed 3 screenings'),
          const SizedBox(height: 12),
          _buildProfileItem(Icons.eco, 'Environment', 'Reduced 12kg CO2'),
          const SizedBox(height: 12),
          _buildProfileItem(Icons.balance, 'Social Justice', 'Supported 2 campaigns'),
          const SizedBox(height: 12),
          _buildProfileItem(Icons.work, 'Economy', 'Applied to 3 jobs'),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              
            ),
            child: const Text('Edit Profile', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.red),
              
            ),
            child: const Text('Log Out', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String title, String subtitle) {
    return Card(
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFF2E7D32).withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: const Color(0xFF2E7D32)),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}

// Additional Screens for Completeness (to reach 40+ screens)

class DigitalClassroomScreen extends StatelessWidget {
  const DigitalClassroomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Digital Classroom')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Live Classes', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          ...List.generate(3, (index) {
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const Icon(Icons.videocam, color: Color(0xFF2E7D32)),
                title: const Text('Python Programming Live'),
                subtitle: const Text('Today, 6:00 PM'),
                trailing: const Icon(Icons.arrow_forward_ios),
              ),
            );
          }),
          const SizedBox(height: 20),
          const Text('Recorded Sessions', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          ...List.generate(2, (index) {
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const Icon(Icons.play_circle, color: Color(0xFF2E7D32)),
                title: const Text('Financial Literacy Basics'),
                subtitle: const Text('Duration: 45 minutes'),
                trailing: const Icon(Icons.arrow_forward_ios),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class CommunityMarketplaceScreen extends StatelessWidget {
  const CommunityMarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = [
      {'name': 'Handmade Soap', 'price': '\$8', 'seller': 'Local Artisan'},
      {'name': 'Organic Vegetables', 'price': '\$12', 'seller': 'Community Garden'},
      {'name': 'Recycled Paper Notebooks', 'price': '\$5', 'seller': 'Eco Store'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Community Marketplace')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF4CAF50).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.shopping_cart, color: Color(0xFF4CAF50)),
              ),
              title: Text(product['name'].toString()),
              subtitle: Text('${product['seller']} • ${product['price']}'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class ImpactDashboardScreen extends StatelessWidget {
  const ImpactDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Impact Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Your Impact Summary', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          _buildImpactCard('Education', '5 courses completed', Icons.school),
          const SizedBox(height: 16),
          _buildImpactCard('Healthcare', '3 screenings completed', Icons.health_and_safety),
          const SizedBox(height: 16),
          _buildImpactCard('Environment', '12kg CO2 reduced', Icons.eco),
          const SizedBox(height: 16),
          _buildImpactCard('Social Justice', '2 petitions signed', Icons.balance),
          const SizedBox(height: 16),
          _buildImpactCard('Economy', '1 job application', Icons.work),
          const SizedBox(height: 20),
          const Text('Badges Earned', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _buildBadge('Eco Warrior', Icons.eco),
              _buildBadge('Health Advocate', Icons.health_and_safety),
              _buildBadge('Education Champion', Icons.school),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildImpactCard(String category, String description, IconData icon) {
    return Card(
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFF2E7D32).withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: const Color(0xFF2E7D32)),
        ),
        title: Text(category),
        subtitle: Text(description),
      ),
    );
  }

  Widget _buildBadge(String name, IconData icon) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: const Color(0xFFFFD54F),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.black),
        ),
        const SizedBox(height: 4),
        Text(name, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class ProjectCollaborationScreen extends StatelessWidget {
  const ProjectCollaborationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      {'name': 'Community Garden Project', 'members': '12', 'status': 'Active'},
      {'name': 'Digital Literacy Program', 'members': '8', 'status': 'Planning'},
      {'name': 'Neighborhood Watch', 'members': '24', 'status': 'Active'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Project Collaboration')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: projects.length,
        itemBuilder: (context, index) {
          final project = projects[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.group, color: Color(0xFF2E7D32)),
              ),
              title: Text(project['name'].toString()),
              subtitle: Text('${project['members']} members • ${project['status']}'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProjectDetailScreen()),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF2E7D32),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class TeamFormationScreen extends StatelessWidget {
  const TeamFormationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final skills = ['Programming', 'Design', 'Writing', 'Marketing', 'Research'];
    final selected = List.generate(skills.length, (index) => false);

    return Scaffold(
      appBar: AppBar(title: const Text('Find Team Members')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Select Skills Needed', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: List.generate(skills.length, (index) {
                return ChoiceChip(
                  label: Text(skills[index]),
                  selected: selected[index],
                  selectedColor: const Color(0xFF2E7D32),
                  onSelected: (selected) {},
                );
              }),
            ),
            const SizedBox(height: 20),
            const Text('Available Members', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ...List.generate(3, (index) {
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: CircleAvatar(child: Text('P${index + 1}')),
                  title: const Text('John Developer'),
                  subtitle: const Text('Skills: Programming, Design'),
                  trailing: const Icon(Icons.message, color: Color(0xFF2E7D32)),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class PreventativeHealthAlertsScreen extends StatelessWidget {
  const PreventativeHealthAlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final alerts = [
      {'title': 'Flu Shot Reminder', 'date': 'Due this week', 'type': 'Vaccination'},
      {'title': 'Blood Pressure Check', 'date': 'Due next month', 'type': 'Screening'},
      {'title': 'Dental Cleaning', 'date': 'Due in 2 weeks', 'type': 'Preventative'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Health Alerts')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: alerts.length,
        itemBuilder: (context, index) {
          final alert = alerts[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFF44336).withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.notifications_active, color: Color(0xFFF44336)),
              ),
              title: Text(alert['title'].toString()),
              subtitle: Text('${alert['type']} • ${alert['date']}'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class EcoFriendlyShoppingScreen extends StatelessWidget {
  const EcoFriendlyShoppingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stores = [
      {'name': 'Green Grocer', 'type': 'Grocery', 'rating': 4.8},
      {'name': 'Eco Wear', 'type': 'Clothing', 'rating': 4.7},
      {'name': 'Zero Waste Shop', 'type': 'General', 'rating': 4.9},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Eco-Friendly Shopping')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: stores.length,
        itemBuilder: (context, index) {
          final store = stores[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF4CAF50).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.eco, color: Color(0xFF4CAF50)),
              ),
              title: Text(store['name'].toString()),
              subtitle: Text('${store['type']} • ★ ${store['rating']}'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class WasteReductionChallengesScreen extends StatelessWidget {
  const WasteReductionChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final challenges = [
      {'name': 'Plastic-Free July', 'participants': '1,245', 'status': 'Completed'},
      {'name': 'Zero Waste Week', 'participants': '892', 'status': 'Active'},
      {'name': 'Composting Challenge', 'participants': '567', 'status': 'Upcoming'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Waste Reduction Challenges')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: challenges.length,
        itemBuilder: (context, index) {
          final challenge = challenges[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF4CAF50).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.recycling, color: Color(0xFF4CAF50)),
              ),
              title: Text(challenge['name'].toString()),
              subtitle: Text('${challenge['participants']} participants • ${challenge['status']}'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class LocalActivismNetworkScreen extends StatelessWidget {
  const LocalActivismNetworkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final events = [
      {'name': 'Climate Rally', 'date': 'Oct 20, 2023', 'location': 'City Hall'},
      {'name': 'Education Forum', 'date': 'Oct 25, 2023', 'location': 'Community Center'},
      {'name': 'Healthcare March', 'date': 'Nov 5, 2023', 'location': 'Downtown'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Local Activism')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: events.length,
        itemBuilder: (context, index) {
          final event = events[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF607D8B).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.event, color: Color(0xFF607D8B)),
              ),
              title: Text(event['name'].toString()),
              subtitle: Text('${event['date']} • ${event['location']}'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class CommunityForumsScreen extends StatelessWidget {
  const CommunityForumsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topics = [
      {'title': 'Affordable Housing', 'posts': '124', 'lastActive': '2 hours ago'},
      {'title': 'Public Transportation', 'posts': '89', 'lastActive': '1 day ago'},
      {'title': 'Environmental Justice', 'posts': '215', 'lastActive': '3 hours ago'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Community Forums')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: topics.length,
        itemBuilder: (context, index) {
          final topic = topics[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(topic['title'].toString()),
              subtitle: Text('${topic['posts']} posts • ${topic['lastActive']}'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class VolunteerImpactTrackerScreen extends StatelessWidget {
  const VolunteerImpactTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Volunteer Tracker')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('This Month', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _buildVolunteerEntry('Tree Planting', 'Oct 5, 2023', '4 hours'),
          const SizedBox(height: 12),
          _buildVolunteerEntry('Food Bank', 'Oct 12, 2023', '3 hours'),
          const SizedBox(height: 12),
          _buildVolunteerEntry('Tutoring', 'Oct 18, 2023', '2 hours'),
          const SizedBox(height: 20),
          const Text('Total Hours: 9', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              
            ),
            child: const Text('Log New Hours', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildVolunteerEntry(String activity, String date, String hours) {
    return Card(
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFF2E7D32).withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.volunteer_activism, color: Color(0xFF2E7D32)),
        ),
        title: Text(activity),
        subtitle: Text('$date • $hours'),
      ),
    );
  }
}

class FinancialPlanningWorkshopsScreen extends StatelessWidget {
  const FinancialPlanningWorkshopsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final workshops = [
      {'title': 'Budgeting Basics', 'date': 'Oct 15, 2023', 'time': '6:00 PM'},
      {'title': 'Investing for Beginners', 'date': 'Oct 22, 2023', 'time': '7:00 PM'},
      {'title': 'Debt Management', 'date': 'Oct 29, 2023', 'time': '6:30 PM'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Financial Workshops')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: workshops.length,
        itemBuilder: (context, index) {
          final workshop = workshops[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF9800).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.attach_money, color: Color(0xFFFF9800)),
              ),
              title: Text(workshop['title'].toString()),
              subtitle: Text('${workshop['date']} • ${workshop['time']}'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class BusinessPlanTemplatesScreen extends StatelessWidget {
  const BusinessPlanTemplatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final templates = [
      {'name': 'Startup Template', 'type': 'General'},
      {'name': 'Nonprofit Template', 'type': 'Nonprofit'},
      {'name': 'Retail Template', 'type': 'Retail'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Business Templates')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: templates.length,
        itemBuilder: (context, index) {
          final template = templates[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF9800).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.description, color: Color(0xFFFF9800)),
              ),
              title: Text(template['name'].toString()),
              subtitle: Text(template['type'].toString()),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class CrowdfundingSupportScreen extends StatelessWidget {
  const CrowdfundingSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crowdfunding')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Create a Campaign', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          TextFormField(decoration: const InputDecoration(labelText: 'Campaign Title')),
          const SizedBox(height: 16),
          TextFormField(
            maxLines: 5,
            decoration: const InputDecoration(labelText: 'Campaign Description'),
          ),
          const SizedBox(height: 16),
          TextFormField(
            decoration: const InputDecoration(labelText: 'Funding Goal (\$)'),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              
            ),
            child: const Text('Create Campaign', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class LocalMentorsScreen extends StatelessWidget {
  const LocalMentorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mentors = [
      {'name': 'Sarah Johnson', 'expertise': 'Small Business', 'rating': 4.9},
      {'name': 'Michael Chen', 'expertise': 'Technology', 'rating': 4.8},
      {'name': 'Aisha Patel', 'expertise': 'Nonprofit', 'rating': 4.7},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Local Mentors')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mentors.length,
        itemBuilder: (context, index) {
          final mentor = mentors[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(child: Text(mentor['name'].toString().substring(0, 1))),
              title: Text(mentor['name'].toString()),
              subtitle: Text('${mentor['expertise']} • ★ ${mentor['rating']}'),
              trailing: const Icon(Icons.message, color: Color(0xFF2E7D32)),
            ),
          );
        },
      ),
    );
  }
}

class SmallBusinessGrantsScreen extends StatelessWidget {
  const SmallBusinessGrantsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final grants = [
      {'name': 'Local Business Grant', 'amount': '\$10,000', 'deadline': 'Dec 1, 2023'},
      {'name': 'Women Entrepreneurs Fund', 'amount': '\$5,000', 'deadline': 'Nov 15, 2023'},
      {'name': 'Green Business Initiative', 'amount': '\$7,500', 'deadline': 'Jan 10, 2024'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Small Business Grants')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: grants.length,
        itemBuilder: (context, index) {
          final grant = grants[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    grant['name'].toString(),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.attach_money, size: 16, color: Colors.green),
                      const SizedBox(width: 4),
                      Text(grant['amount'].toString()),
                      const SizedBox(width: 16),
                      const Icon(Icons.date_range, size: 16, color: Colors.blue),
                      const SizedBox(width: 4),
                      Text(grant['deadline'].toString()),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2E7D32),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                    child: const Text('Apply Now', style: TextStyle(color: Colors.white, fontSize: 14)),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class LocallyMadeGoodsScreen extends StatelessWidget {
  const LocallyMadeGoodsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final goods = [
      {'name': 'Handcrafted Jewelry', 'price': '\$25', 'maker': 'Local Artisan'},
      {'name': 'Organic Honey', 'price': '\$12', 'maker': 'Community Apiary'},
      {'name': 'Recycled Glassware', 'price': '\$18', 'maker': 'Eco Crafts'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Locally Made Goods')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: goods.length,
        itemBuilder: (context, index) {
          final good = goods[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF4CAF50).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.local_mall, color: Color(0xFF4CAF50)),
              ),
              title: Text(good['name'].toString()),
              subtitle: Text('${good['maker']} • ${good['price']}'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class EthicalCommerceScreen extends StatelessWidget {
  const EthicalCommerceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ethical Commerce')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Support Ethical Businesses', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF4CAF50).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.eco, color: Color(0xFF4CAF50)),
              ),
              title: const Text('Fair Trade Certified'),
              subtitle: const Text('Products that support fair wages and sustainable practices'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF2196F3).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.people, color: Color(0xFF2196F3)),
              ),
              title: const Text('Local Businesses'),
              subtitle: const Text('Support your local economy and community'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF9800).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.recycling, color: Color(0xFFFF9800)),
              ),
              title: const Text('Sustainable Products'),
              subtitle: const Text('Products made with recycled or sustainable materials'),
            ),
          ),
        ],
      ),
    );
  }
}

class TownHallsScreen extends StatelessWidget {
  const TownHallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final townHalls = [
      {'title': 'City Budget Town Hall', 'date': 'Oct 12, 2023', 'time': '6:30 PM'},
      {'title': 'Public Safety Forum', 'date': 'Oct 19, 2023', 'time': '7:00 PM'},
      {'title': 'Education Policy Meeting', 'date': 'Oct 26, 2023', 'time': '6:00 PM'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Town Halls')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: townHalls.length,
        itemBuilder: (context, index) {
          final townHall = townHalls[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF9C27B0).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.location_city, color: Color(0xFF9C27B0)),
              ),
              title: Text(townHall['title'].toString()),
              subtitle: Text('${townHall['date']} • ${townHall['time']}'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class CouncilMeetingsScreen extends StatelessWidget {
  const CouncilMeetingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final meetings = [
      {'title': 'Regular Council Meeting', 'date': 'Oct 10, 2023', 'time': '6:00 PM'},
      {'title': 'Special Budget Meeting', 'date': 'Oct 17, 2023', 'time': '5:30 PM'},
      {'title': 'Zoning Committee', 'date': 'Oct 24, 2023', 'time': '7:00 PM'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Council Meetings')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: meetings.length,
        itemBuilder: (context, index) {
          final meeting = meetings[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF9C27B0).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.gavel, color: Color(0xFF9C27B0)),
              ),
              title: Text(meeting['title'].toString()),
              subtitle: Text('${meeting['date']} • ${meeting['time']}'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class PublicIssuesScreen extends StatelessWidget {
  const PublicIssuesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final issues = [
      {'title': 'Road Repairs Needed', 'status': 'Open', 'votes': '124'},
      {'title': 'New Park Request', 'status': 'Under Review', 'votes': '89'},
      {'title': 'Traffic Light Installation', 'status': 'Approved', 'votes': '215'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Public Issues')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: issues.length,
        itemBuilder: (context, index) {
          final issue = issues[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(issue['title'].toString()),
              subtitle: Text('${issue['status']} • ${issue['votes']} votes'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class PolicyVotingScreen extends StatelessWidget {
  const PolicyVotingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final policies = [
      {'title': 'Increase Minimum Wage', 'for': '1,245', 'against': '892'},
      {'title': 'Expand Public Transit', 'for': '2,156', 'against': '567'},
      {'title': 'Green Energy Initiative', 'for': '1,876', 'against': '743'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Policy Voting')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: policies.length,
        itemBuilder: (context, index) {
          final policy = policies[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    policy['title'].toString(),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            const Text('For', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                            Text(policy['for'].toString(), style: const TextStyle(fontSize: 18)),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            const Text('Against', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                            Text(policy['against'].toString(), style: const TextStyle(fontSize: 18)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Text('Vote For', style: TextStyle(color: Colors.white)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.red),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Text('Vote Against', style: TextStyle(color: Colors.red)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class DecisionMakersScreen extends StatelessWidget {
  const DecisionMakersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final officials = [
      {'name': 'Mayor Jane Smith', 'position': 'Mayor', 'party': 'Independent'},
      {'name': 'Councilmember John Doe', 'position': 'City Council', 'party': 'Democrat'},
      {'name': 'Commissioner Alice Brown', 'position': 'Planning Commission', 'party': 'Republican'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Decision Makers')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: officials.length,
        itemBuilder: (context, index) {
          final official = officials[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(child: Text(official['name'].toString().substring(0, 1))),
              title: Text(official['name'].toString()),
              subtitle: Text('${official['position']} • ${official['party']}'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class VoterRegistrationScreen extends StatelessWidget {
  const VoterRegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Voter Registration')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Check Your Registration Status', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          TextFormField(decoration: const InputDecoration(labelText: 'First Name')),
          const SizedBox(height: 16),
          TextFormField(decoration: const InputDecoration(labelText: 'Last Name')),
          const SizedBox(height: 16),
          TextFormField(decoration: const InputDecoration(labelText: 'Date of Birth')),
          const SizedBox(height: 16),
          TextFormField(decoration: const InputDecoration(labelText: 'ZIP Code')),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              
            ),
            child: const Text('Check Status', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(height: 20),
          const Text('Not Registered?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              
            ),
            child: const Text('Register to Vote', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class VotingRightsScreen extends StatelessWidget {
  const VotingRightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Voting Rights')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Your Voting Rights', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          ...List.generate(5, (index) {
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E7D32).withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Color(0xFF2E7D32)),
                ),
                title: const Text('Right to vote in federal, state, and local elections'),
              ),
            );
          }),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: const Icon(Icons.info, color: Color(0xFF2E7D32)),
              title: const Text('Voter ID Requirements'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.accessibility, color: Color(0xFF2E7D32)),
              title: const Text('Accessibility Accommodations'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          ),
        ],
      ),
    );
  }
}

class UpcomingElectionsScreen extends StatelessWidget {
  const UpcomingElectionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final elections = [
      {'title': 'General Election', 'date': 'November 7, 2023', 'type': 'Federal'},
      {'title': 'Local School Board', 'date': 'December 5, 2023', 'type': 'Local'},
      {'title': 'Special Election', 'date': 'January 10, 2024', 'type': 'Special'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Upcoming Elections')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: elections.length,
        itemBuilder: (context, index) {
          final election = elections[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF9C27B0).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.card_membership, color: Color(0xFF9C27B0)),
              ),
              title: Text(election['title'].toString()),
              subtitle: Text('${election['date']} • ${election['type']}'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class PetitionCreationScreen extends StatelessWidget {
  const PetitionCreationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Petition')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(decoration: const InputDecoration(labelText: 'Petition Title')),
          const SizedBox(height: 16),
          TextFormField(
            maxLines: 5,
            decoration: const InputDecoration(labelText: 'Petition Description'),
          ),
          const SizedBox(height: 16),
          TextFormField(
            decoration: const InputDecoration(labelText: 'Target Signatures'),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              
            ),
            child: const Text('Create Petition', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class LegalConsultationsScreen extends StatelessWidget {
  const LegalConsultationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lawyers = [
      {'name': 'Attorney Sarah Johnson', 'specialty': 'Civil Rights', 'rating': 4.9},
      {'name': 'Attorney Michael Chen', 'specialty': 'Discrimination', 'rating': 4.8},
      {'name': 'Attorney Aisha Patel', 'specialty': 'Housing', 'rating': 4.7},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Legal Consultations')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: lawyers.length,
        itemBuilder: (context, index) {
          final lawyer = lawyers[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(child: Text(lawyer['name'].toString().substring(0, 1))),
              title: Text(lawyer['name'].toString()),
              subtitle: Text('${lawyer['specialty']} • ★ ${lawyer['rating']}'),
              trailing: const Icon(Icons.message, color: Color(0xFF2E7D32)),
            ),
          );
        },
      ),
    );
  }
}

class CivilRightsResourcesScreen extends StatelessWidget {
  const CivilRightsResourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final resources = [
      {'name': 'ACLU Guide', 'type': 'Guide', 'link': 'www.aclu.org'},
      {'name': 'Legal Aid Directory', 'type': 'Directory', 'link': 'www.legalaid.org'},
      {'name': 'Know Your Rights', 'type': 'PDF', 'link': 'Download'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Civil Rights Resources')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: resources.length,
        itemBuilder: (context, index) {
          final resource = resources[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF607D8B).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.book, color: Color(0xFF607D8B)),
              ),
              title: Text(resource['name'].toString()),
              subtitle: Text('${resource['type']} • ${resource['link']}'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class DiscriminationSupportScreen extends StatelessWidget {
  const DiscriminationSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Discrimination Support')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Get Help', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.phone, color: Color(0xFF2E7D32)),
              title: const Text('Hotline: 1-800-555-1234'),
              subtitle: const Text('24/7 Support'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.chat, color: Color(0xFF2E7D32)),
              title: const Text('Online Chat Support'),
              subtitle: const Text('Available 9AM-9PM'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.location_on, color: Color(0xFF2E7D32)),
              title: const Text('Local Support Centers'),
              subtitle: const Text('Find nearest location'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          ),
          const SizedBox(height: 20),
          const Text('Resources', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          ...List.generate(3, (index) {
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF607D8B).withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.info, color: Color(0xFF607D8B)),
                ),
                title: const Text('Know Your Rights Guide'),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class HumanRightsCampaignsScreen extends StatelessWidget {
  const HumanRightsCampaignsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final campaigns = [
      {'name': 'Equal Rights Amendment', 'supporters': '12,456', 'goal': '15,000'},
      {'name': 'LGBTQ+ Protections', 'supporters': '8,921', 'goal': '10,000'},
      {'name': 'Immigrant Rights', 'supporters': '21,567', 'goal': '25,000'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Human Rights Campaigns')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: campaigns.length,
        itemBuilder: (context, index) {
          final campaign = campaigns[index];
          final progress = double.parse(campaign['supporters'].toString().replaceAll(',', '')) /
              double.parse(campaign['goal'].toString().replaceAll(',', ''));
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    campaign['name'].toString(),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey[300],
                    color: const Color(0xFF2E7D32),
                  ),
                  const SizedBox(height: 4),
                  Text('${campaign['supporters']} supporters • Goal: ${campaign['goal']}'),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2E7D32),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        ),
                        child: const Text('Support', style: TextStyle(color: Colors.white, fontSize: 14)),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFF2E7D32)),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        ),
                        child: const Text('Share', style: TextStyle(color: Color(0xFF2E7D32), fontSize: 14)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class EqualityInitiativesScreen extends StatelessWidget {
  const EqualityInitiativesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final initiatives = [
      {'name': 'Gender Equality Program', 'status': 'Active', 'impact': '1,245 people'},
      {'name': 'Racial Justice Coalition', 'status': 'Active', 'impact': '892 people'},
      {'name': 'Disability Rights Project', 'status': 'Planning', 'impact': '567 people'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Equality Initiatives')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: initiatives.length,
        itemBuilder: (context, index) {
          final initiative = initiatives[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF607D8B).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.equalizer, color: Color(0xFF607D8B)),
              ),
              title: Text(initiative['name'].toString()),
              subtitle: Text('${initiative['status']} • ${initiative['impact']} impacted'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class CommunityNeedsAssessmentScreen extends StatelessWidget {
  const CommunityNeedsAssessmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Community Needs')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Top Community Needs', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          ...List.generate(5, (index) {
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E7D32).withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.priority_high, color: Color(0xFF2E7D32)),
                ),
                title: const Text('Affordable Housing'),
                subtitle: const Text('78% of respondents identified this as a top need'),
              ),
            );
          }),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              
            ),
            child: const Text('Take Community Survey', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class InclusiveProgressMetricsScreen extends StatelessWidget {
  const InclusiveProgressMetricsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inclusive Progress')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Community Progress Metrics', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          _buildMetricCard('Education Access', '85%', Icons.school),
          const SizedBox(height: 16),
          _buildMetricCard('Healthcare Coverage', '72%', Icons.health_and_safety),
          const SizedBox(height: 16),
          _buildMetricCard('Economic Opportunity', '68%', Icons.work),
          const SizedBox(height: 16),
          _buildMetricCard('Environmental Quality', '79%', Icons.eco),
          const SizedBox(height: 16),
          _buildMetricCard('Social Equity', '63%', Icons.balance),
        ],
      ),
    );
  }

  Widget _buildMetricCard(String title, String value, IconData icon) {
    return Card(
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFF2E7D32).withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: const Color(0xFF2E7D32)),
        ),
        title: Text(title),
        subtitle: Text('Current progress level'),
        trailing: Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class CollaborativeProblemSolvingScreen extends StatelessWidget {
  const CollaborativeProblemSolvingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final problems = [
      {'title': 'Homelessness', 'status': 'Active Discussion', 'participants': '124'},
      {'title': 'Public Transportation', 'status': 'Solution Proposed', 'participants': '89'},
      {'title': 'Food Insecurity', 'status': 'Implementation', 'participants': '215'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Problem Solving')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: problems.length,
        itemBuilder: (context, index) {
          final problem = problems[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.lightbulb, color: Color(0xFF2E7D32)),
              ),
              title: Text(problem['title'].toString()),
              subtitle: Text('${problem['status']} • ${problem['participants']} participants'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class SharedProjectsScreen extends StatelessWidget {
  const SharedProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      {'name': 'Community Garden', 'status': 'Active', 'members': '24'},
      {'name': 'Digital Literacy', 'status': 'Planning', 'members': '12'},
      {'name': 'Neighborhood Watch', 'status': 'Active', 'members': '36'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Shared Projects')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: projects.length,
        itemBuilder: (context, index) {
          final project = projects[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.group, color: Color(0xFF2E7D32)),
              ),
              title: Text(project['name'].toString()),
              subtitle: Text('${project['status']} • ${project['members']} members'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class GroupActionsScreen extends StatelessWidget {
  const GroupActionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = [
      {'name': 'Community Cleanup', 'date': 'Oct 15, 2023', 'participants': '42'},
      {'name': 'Food Drive', 'date': 'Oct 22, 2023', 'participants': '28'},
      {'name': 'Voter Registration Drive', 'date': 'Oct 29, 2023', 'participants': '65'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Group Actions')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: actions.length,
        itemBuilder: (context, index) {
          final action = actions[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.group_work, color: Color(0xFF2E7D32)),
              ),
              title: Text(action['name'].toString()),
              subtitle: Text('${action['date']} • ${action['participants']} participants'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class SustainableLongTermChangeScreen extends StatelessWidget {
  const SustainableLongTermChangeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sustainable Change')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Long-Term Impact Goals', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          _buildGoalCard('Reduce Carbon Emissions', '50% by 2030', Icons.eco),
          const SizedBox(height: 16),
          _buildGoalCard('Increase Education Access', '100% by 2025', Icons.school),
          const SizedBox(height: 16),
          _buildGoalCard('Universal Healthcare', '100% by 2030', Icons.health_and_safety),
          const SizedBox(height: 16),
          _buildGoalCard('Economic Equality', 'Gini coefficient < 0.3', Icons.work),
          const SizedBox(height: 16),
          _buildGoalCard('Social Justice', 'Zero discrimination cases', Icons.balance),
        ],
      ),
    );
  }

  Widget _buildGoalCard(String title, String target, IconData icon) {
    return Card(
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFF2E7D32).withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: const Color(0xFF2E7D32)),
        ),
        title: Text(title),
        subtitle: Text('Target: $target'),
      ),
    );
  }
}

class TransparentVotingMechanismsScreen extends StatelessWidget {
  const TransparentVotingMechanismsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transparent Voting')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Blockchain-Verified Voting', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('How It Works:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text(
                    '1. Your vote is encrypted and added to a blockchain\n'
                    '2. The blockchain is publicly verifiable\n'
                    '3. Your identity remains anonymous\n'
                    '4. Results are tamper-proof',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              
            ),
            child: const Text('Cast Your Vote', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class DonationTrackingScreen extends StatelessWidget {
  const DonationTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final donations = [
      {'project': 'Community Garden', 'amount': '\$25', 'date': 'Oct 5, 2023'},
      {'project': 'Food Bank', 'amount': '\$15', 'date': 'Oct 12, 2023'},
      {'project': 'Education Fund', 'amount': '\$30', 'date': 'Oct 18, 2023'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Donation Tracking')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: donations.length,
        itemBuilder: (context, index) {
          final donation = donations[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.attach_money, color: Color(0xFF2E7D32)),
              ),
              title: Text(donation['project'].toString()),
              subtitle: Text('${donation['amount']} • ${donation['date']}'),
            ),
          );
        },
      ),
    );
  }
}

class VolunteerHoursTrackingScreen extends StatelessWidget {
  const VolunteerHoursTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hours = [
      {'activity': 'Tree Planting', 'hours': '4', 'date': 'Oct 5, 2023'},
      {'activity': 'Food Bank', 'hours': '3', 'date': 'Oct 12, 2023'},
      {'activity': 'Tutoring', 'hours': '2', 'date': 'Oct 18, 2023'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Volunteer Hours')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: hours.length,
        itemBuilder: (context, index) {
          final hour = hours[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.timer, color: Color(0xFF2E7D32)),
              ),
              title: Text(hour['activity'].toString()),
              subtitle: Text('${hour['hours']} hours • ${hour['date']}'),
            ),
          );
        },
      ),
    );
  }
}

class AIRecommendationsScreen extends StatelessWidget {
  const AIRecommendationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final recommendations = [
      {'title': 'Join Tree Planting Event', 'reason': 'Based on your environmental interest'},
      {'title': 'Take Python Course', 'reason': 'Based on your education goals'},
      {'title': 'Volunteer at Food Bank', 'reason': 'Based on your community involvement'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('AI Recommendations')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: recommendations.length,
        itemBuilder: (context, index) {
          final recommendation = recommendations[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.auto_awesome, color: Color(0xFF2E7D32)),
              ),
              title: Text(recommendation['title'].toString()),
              subtitle: Text(recommendation['reason'].toString()),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

class PersonalizedDashboardScreen extends StatelessWidget {
  const PersonalizedDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Personalized Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Your Personalized Feed', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          _buildRecommendationCard(
            context,
            '🌱 Join a Tree Planting Event',
            'This Saturday at Central Park',
            Icons.eco,
            const Color(0xFF4CAF50),
          ),
          const SizedBox(height: 16),
          _buildRecommendationCard(
            context,
            '📚 Free Python Course',
            'Start learning coding today',
            Icons.code,
            const Color(0xFF2196F3),
          ),
          const SizedBox(height: 16),
          _buildRecommendationCard(
            context,
            '🏥 Free Health Screening',
            'Blood pressure check this week',
            Icons.local_hospital,
            const Color(0xFFF44336),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendationCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}

class ARInteractiveContentScreen extends StatelessWidget {
  const ARInteractiveContentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AR Content')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Augmented Reality Experiences', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.camera_alt, color: Color(0xFF2E7D32)),
              ),
              title: const Text('Environmental AR Tour'),
              subtitle: const Text('Explore local ecosystems through AR'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.school, color: Color(0xFF2E7D32)),
              ),
              title: const Text('Educational AR Models'),
              subtitle: const Text('Interactive 3D learning models'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.event, color: Color(0xFF2E7D32)),
              ),
              title: const Text('Event AR Navigation'),
              subtitle: const Text('Find your way to events with AR directions'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          ),
        ],
      ),
    );
  }
}