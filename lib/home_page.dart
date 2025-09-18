import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 1;

  final List<Widget> _pages = [
    UserSection(), // <-- ProfileSection() ki jagah UserSection()
    SwipeCardsSection(),
    DoctorsSection(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Data', // <-- yahan label change kiya hai
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Swipe',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_hospital),
            label: 'Doctors',
          ),
        ],
      ),
    );
  }
}

class SwipeCardsSection extends StatefulWidget {
  @override
  _SwipeCardsSectionState createState() => _SwipeCardsSectionState();
}

class _SwipeCardsSectionState extends State<SwipeCardsSection> {
  int cardNumber = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Swipe Cards'),
        actions: [
          IconButton(
            icon: CircleAvatar(
              backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/1.jpg'),
              radius: 16,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfilePage()),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: SizedBox(
          width: 320,
          height: 480,
          child: Dismissible(
            key: ValueKey(cardNumber),
            direction: DismissDirection.horizontal,
            onDismissed: (direction) {
              setState(() {
                cardNumber++;
              });
              String dir = '';
              if (direction == DismissDirection.startToEnd) dir = 'Right';
              if (direction == DismissDirection.endToStart) dir = 'Left';
              if (direction == DismissDirection.up) dir = 'Up';
              if (direction == DismissDirection.down) dir = 'Down';
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Swiped $dir')),
              );
            },
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Center(
                child: Text(
                  'Card $cardNumber',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  final String name = "Sourabh Kumar";
  final String mobile = "+91 9876543210";
  final String email = "sourabh@example.com";
  final String other = "Address: Delhi, India";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 24),
            CircleAvatar(
              backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/1.jpg'),
              radius: 48,
            ),
            SizedBox(height: 24),
            Text(name, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            ListTile(
              leading: Icon(Icons.phone),
              title: Text(mobile),
            ),
            ListTile(
              leading: Icon(Icons.email),
              title: Text(email),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text(other),
            ),
          ],
        ),
      ),
    );
  }
}

class DoctorsSection extends StatelessWidget {
  final List<Map<String, String>> doctors = [
    {
      'name': 'Dr. Ayesha Sharma',
      'specialization': 'Cardiologist',
      'image': 'https://randomuser.me/api/portraits/women/44.jpg',
    },
    {
      'name': 'Dr. Rahul Verma',
      'specialization': 'Dermatologist',
      'image': 'https://randomuser.me/api/portraits/men/32.jpg',
    },
    {
      'name': 'Dr. Priya Singh',
      'specialization': 'Pediatrician',
      'image': 'https://randomuser.me/api/portraits/women/65.jpg',
    },
    {
      'name': 'Dr. Amit Patel',
      'specialization': 'Orthopedic',
      'image': 'https://randomuser.me/api/portraits/men/76.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: doctors.length,
      itemBuilder: (context, index) {
        final doctor = doctors[index];
        return Card(
          margin: EdgeInsets.only(bottom: 16),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(doctor['image']!),
              radius: 28,
            ),
            title: Text(
              doctor['name']!,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(doctor['specialization']!),
            trailing: Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {
              // Yahan detail page ya action add kar sakte hain
            },
          ),
        );
      },
    );
  }
}

class UserSection extends StatelessWidget {
  final List<double> stressLevels = [2, 3, 4, 3, 5, 4, 6, 7, 5, 4];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User Data'),
        actions: [
          IconButton(
            icon: CircleAvatar(
              backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/1.jpg'),
              radius: 16,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfilePage()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 24),
            Text(
              'Stress Level Chart',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            // Chart ko Expanded me wrap karo
            Expanded(
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: true),
                  borderData: FlBorderData(show: true),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: List.generate(
                        stressLevels.length,
                        (index) => FlSpot(index.toDouble(), stressLevels[index]),
                      ),
                      isCurved: true,
                      color: Colors.blue,
                      barWidth: 3,
                      dotData: FlDotData(show: true),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}