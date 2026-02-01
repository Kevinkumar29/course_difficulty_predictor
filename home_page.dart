import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:course_difficulty_predictor1/auth_provider.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> selectedSubjectsSem1 = [];
  List<String> selectedSubjectsSem2 = [];

  final List<Map<String, dynamic>> semester1Subjects = [
    {
      'name': 'Matrices and Calculus',
      'icon': Icons.calculate,
      'color': Colors.blue,
      'gradient': [Color(0xFF3b82f6), Color(0xFF1d4ed8)],
    },
    {
      'name': 'Introduction to Mechanical Engineering',
      'icon': Icons.engineering,
      'color': Colors.orange,
      'gradient': [Color(0xFFf97316), Color(0xFFea580c)],
    },
    {
      'name': 'Chemistry',
      'icon': Icons.science_rounded,
      'color': Colors.green,
      'gradient': [Color(0xFF10b981), Color(0xFF059669)],
    },
    {
      'name': 'Basics of Electrical and Electronics Engineering',
      'icon': Icons.electric_bolt,
      'color': Colors.purple,
      'gradient': [Color(0xFF8b5cf6), Color(0xFF6d28d9)],
    },
    {
      'name': 'English for Communication',
      'icon': Icons.menu_book,
      'color': Colors.red,
      'gradient': [Color(0xFFef4444), Color(0xFFdc2626)],
    },
  ];

  final List<Map<String, dynamic>> semester2Subjects = [
    {
      'name': 'Complex Analysis and Differential Calculus',
      'icon': Icons.calculate,
      'color': Colors.blue,
      'gradient': [Color(0xFF3b82f6), Color(0xFF1d4ed8)],
    },
    {
      'name': 'Introduction to Computer Programming',
      'icon': Icons.computer,
      'color': Colors.purple,
      'gradient': [Color(0xFF8b5cf6), Color(0xFF6d28d9)],
    },
    {
      'name': 'Basics of Civil Engineering',
      'icon': Icons.memory,
      'color': Colors.cyan,
      'gradient': [Color(0xFF06b6d4), Color(0xFF0891b2)],
    },
    {
      'name': 'Engineering Practice',
      'icon': Icons.build,
      'color': Colors.indigo,
      'gradient': [Color(0xFF6366f1), Color(0xFF4f46e5)],
    },
    {
      'name': 'Energy and Environmental',
      'icon': Icons.eco,
      'color': Colors.green,
      'gradient': [Color(0xFF10b981), Color(0xFF059669)],
    },
    {
      'name': 'Physics',
      'icon': Icons.lightbulb,
      'color': Colors.pink,
      'gradient': [Color(0xFFec4899), Color(0xFFdb2777)],
    },
  ];

  void toggleSubject(String subjectName, int semester) {
    setState(() {
      if (semester == 1) {
        if (selectedSubjectsSem1.contains(subjectName)) {
          selectedSubjectsSem1.remove(subjectName);
        } else {
          selectedSubjectsSem1.add(subjectName);
        }
      } else {
        if (selectedSubjectsSem2.contains(subjectName)) {
          selectedSubjectsSem2.remove(subjectName);
        } else {
          selectedSubjectsSem2.add(subjectName);
        }
      }
    });
  }

  bool isSelected(String subjectName, int semester) {
    if (semester == 1) {
      return selectedSubjectsSem1.contains(subjectName);
    } else {
      return selectedSubjectsSem2.contains(subjectName);
    }
  }

  int getTotalSelected() {
    return selectedSubjectsSem1.length + selectedSubjectsSem2.length;
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final userName = authProvider.userData?['name'] ?? 'User';

    return Scaffold(
      drawer: Drawer(
        child: DrawerHeader(child: Text("")),
      ),
      appBar: AppBar(
        title: Text('Course Difficulty Predictor'),
        backgroundColor: Colors.blue.shade600,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.dark_mode))
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.blue.shade600,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello, $userName - NITTian!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Select subjects to analyze difficulty',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                  if (getTotalSelected() > 0)
                    Padding(
                      padding: const EdgeInsets.only(top: 12.0),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${getTotalSelected()} subjects selected',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  SizedBox(height: 20),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Semester 1',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade900,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '${selectedSubjectsSem1.length} of ${semester1Subjects.length} selected',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  SizedBox(height: 16),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: semester1Subjects.length,
                    itemBuilder: (context, index) {
                      final subject = semester1Subjects[index];
                      final selected = isSelected(subject['name'], 1);
                      
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: _buildSubjectCard(subject, selected, 1),
                      );
                    },
                  ),
                  SizedBox(height: 32),
                  Text(
                    'Semester 2',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade900,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '${selectedSubjectsSem2.length} of ${semester2Subjects.length} selected',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  SizedBox(height: 16),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: semester2Subjects.length,
                    itemBuilder: (context, index) {
                      final subject = semester2Subjects[index];
                      final selected = isSelected(subject['name'], 2);
                      
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: _buildSubjectCard(subject, selected, 2),
                      );
                    },
                  ),
                  SizedBox(height: 24),
                  AnimatedOpacity(
                    opacity: getTotalSelected() > 0 ? 1.0 : 0.5,
                    duration: Duration(milliseconds: 200),
                    child: ElevatedButton(
                      onPressed: getTotalSelected() == 0
                          ? null 
                          : () {
                              List<String> allSelected = [
                                ...selectedSubjectsSem1,
                                ...selectedSubjectsSem2,
                              ];
                              
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  title: Text('Selected Subjects'),
                                  content: SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        if (selectedSubjectsSem1.isNotEmpty) ...[
                                          Text(
                                            'Semester 1',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                              color: Colors.grey.shade700,
                                            ),
                                          ),
                                          SizedBox(height: 8),
                                          ...selectedSubjectsSem1.map((subject) {
                                            return Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.check_circle,
                                                    color: Colors.green,
                                                    size: 20,
                                                  ),
                                                  SizedBox(width: 8),
                                                  Expanded(child: Text(subject)),
                                                ],
                                              ),
                                            );
                                          }).toList(),
                                          SizedBox(height: 16),
                                        ],
                                        if (selectedSubjectsSem2.isNotEmpty) ...[
                                          Text(
                                            'Semester 2',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                              color: Colors.grey.shade700,
                                            ),
                                          ),
                                          SizedBox(height: 8),
                                          ...selectedSubjectsSem2.map((subject) {
                                            return Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.check_circle,
                                                    color: Colors.green,
                                                    size: 20,
                                                  ),
                                                  SizedBox(width: 8),
                                                  Expanded(child: Text(subject)),
                                                ],
                                              ),
                                            );
                                          }).toList(),
                                        ],
                                      ],
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: Text('Close'),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue.shade600,
                                        foregroundColor: Colors.white,
                                      ),
                                      child: Text('Analyze'),
                                    ),
                                  ],
                                ),
                              );
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade600,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Analyze Selected Subjects (${getTotalSelected()})',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
        bottomNavigationBar: BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile')
          ],)
    );
  }

  Widget _buildSubjectCard(Map<String, dynamic> subject, bool selected, int semester) {
    return GestureDetector(
      onTap: () => toggleSubject(subject['name'], semester),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: selected 
              ? LinearGradient(
                  colors: subject['gradient'],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: selected ? null : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected 
                ? Colors.transparent 
                : Colors.grey.shade200,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: selected
                  ? subject['color'].withOpacity(0.3)
                  : Colors.black.withOpacity(0.05),
              blurRadius: selected ? 15 : 10,
              offset: Offset(0, selected ? 6 : 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: selected 
                    ? Colors.white.withOpacity(0.2)
                    : subject['color'].withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                subject['icon'],
                color: selected 
                    ? Colors.white 
                    : subject['color'],
                size: 28,
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                subject['name'],
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: selected 
                      ? Colors.white 
                      : Colors.grey.shade900,
                ),
              ),
            ),
            AnimatedContainer(
              duration: Duration(milliseconds: 200),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: selected 
                    ? Colors.white 
                    : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected 
                      ? Colors.white 
                      : Colors.grey.shade400,
                  width: 2,
                ),
              ),
              child: selected
                  ? Icon(
                      Icons.check,
                      size: 16,
                      color: subject['color'],
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
