import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:kingdom_kids/core/theme/app_theme.dart';
import 'package:kingdom_kids/features/authentication/data/user_model.dart';
import 'package:kingdom_kids/features/authentication/presentation/registration_screen.dart';
import 'package:kingdom_kids/shared/data/local_lessons.dart';

class TeacherDashboardScreen extends StatefulWidget {
  const TeacherDashboardScreen({Key? key}) : super(key: key);

  @override
  State<TeacherDashboardScreen> createState() => _TeacherDashboardScreenState();
}

class _TeacherDashboardScreenState extends State<TeacherDashboardScreen> {
  int _selectedNavigationIndex = 0;

  @override
  Widget build(BuildContext context) {
    final userBox = Hive.box<UserModel>('userBox');
    final allStudents = userBox.values.toList();
    final totalClassPoints = allStudents.fold<int>(0, (sum, student) => sum + student.totalPoints);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9), // Soft corporate slate for the Admin view
      appBar: AppBar(
        backgroundColor: AppTheme.textDark,
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.admin_panel_settings_rounded, color: AppTheme.primaryGold),
            SizedBox(width: 12),
            Text('Kingdom Kids | Educator Portal', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: () {
              // Exit Portal back to the Student Experience
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const RegistrationScreen()),
              );
            },
            icon: const Icon(Icons.logout_rounded, color: Colors.white70),
            label: const Text('Exit to Student App', style: TextStyle(color: Colors.white70)),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Row(
        children: [
          // 1. Educator Sidebar Navigation
          NavigationRail(
            backgroundColor: Colors.white,
            selectedIndex: _selectedNavigationIndex,
            onDestinationSelected: (int index) => setState(() => _selectedNavigationIndex = index),
            labelType: NavigationRailLabelType.all,
            selectedIconTheme: const IconThemeData(color: AppTheme.primarySkyBlue),
            selectedLabelTextStyle: const TextStyle(color: AppTheme.primarySkyBlue),
            unselectedIconTheme: IconThemeData(color: Colors.grey[600]),
            unselectedLabelTextStyle: TextStyle(color: Colors.grey[600]),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.dashboard_outlined),
                selectedIcon: Icon(Icons.dashboard_rounded),
                label: Text('Overview'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.people_outline_rounded),
                selectedIcon: Icon(Icons.people_rounded),
                label: Text('Class Roster'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.library_books_outlined),
                selectedIcon: Icon(Icons.library_books_rounded),
                label: Text('Curriculum'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),

          // 2. Main Administrative Deck
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: _buildPortalView(_selectedNavigationIndex, allStudents, totalClassPoints),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPortalView(int index, List<UserModel> students, int classPoints) {
    switch (index) {
      case 0:
        return _buildOverviewTab(students, classPoints);
      case 1:
        return _buildRosterTab(students);
      case 2:
        return _buildCurriculumTab();
      default:
        return _buildOverviewTab(students, classPoints);
    }
  }

  // TAB 1: Analytics & High-Level Metrics
  Widget _buildOverviewTab(List<UserModel> students, int classPoints) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Classroom Analytics Deck 📊', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
          const SizedBox(height: 8),
          Text('Real-time synchronization with active student local storage metrics.', style: TextStyle(color: Colors.grey[600], fontSize: 16)),
          const SizedBox(height: 24),

          // High-level KPI Row
          Row(
            children: [
              Expanded(child: _buildKpiCard('Active Students', students.length.toString(), Icons.face_rounded, AppTheme.primarySkyBlue)),
              const SizedBox(width: 20),
              Expanded(child: _buildKpiCard('Cumulative Points', classPoints.toString(), Icons.star_rounded, AppTheme.primaryGold)),
              const SizedBox(width: 20),
             Expanded(child: _buildKpiCard('Curriculum Units', LocalLessons.curriculumUnits.length.toString(), Icons.menu_book_rounded, AppTheme.accentGrassGreen)),
            ],
          ),
          const SizedBox(height: 36),

          // Quick Student Activity Feed
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Recent Student Profiles', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                students.isEmpty
                    ? const Padding(padding: EdgeInsets.all(20), child: Center(child: Text('No students registered yet.')))
                    : ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: students.length,
                        separatorBuilder: (_, __) => const Divider(),
                        itemBuilder: (context, idx) {
                          final student = students[idx];
                          return ListTile(
                            leading: CircleAvatar(backgroundColor: AppTheme.primarySkyBlue.withOpacity(0.15), child: Text(student.avatarEmoji, style: const TextStyle(fontSize: 24))),
                            title: Text(student.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text('Tier: ${student.ageGroup} Age Group'),
                            trailing: Chip(label: Text('⭐ ${student.totalPoints} pts'), backgroundColor: AppTheme.primaryGold.withOpacity(0.2)),
                          );
                        },
                      ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // TAB 2: Detailed Roster Management
  Widget _buildRosterTab(List<UserModel> students) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Active Class Roster 📋', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Expanded(
            child: students.isEmpty
                ? const Center(child: Text('Roster is currently empty.'))
                : DataTable(
                    columns: const [
                      DataColumn(label: Text('Avatar')),
                      DataColumn(label: Text('Explorer Name')),
                      DataColumn(label: Text('Age Tier')),
                      DataColumn(label: Text('Scripture Score')),
                    ],
                    rows: students.map((s) {
                      return DataRow(cells: [
                        DataCell(Text(s.avatarEmoji, style: const TextStyle(fontSize: 24))),
                        DataCell(Text(s.name, style: const TextStyle(fontWeight: FontWeight.bold))),
                        DataCell(Text(s.ageGroup)),
                        DataCell(Text('${s.totalPoints} Points', style: const TextStyle(color: AppTheme.accentGrassGreen, fontWeight: FontWeight.bold))),
                      ]);
                    }).toList(),
                  ),
          )
        ],
      ),
    );
  }

  // TAB 3: Curriculum Overview
  Widget _buildCurriculumTab() {
    final lessons = LocalLessons.curriculumUnits.expand((unit) => unit.lessons).toList();
    return ListView.builder(
      itemCount: lessons.length,
      itemBuilder: (context, idx) {
        final lesson = lessons[idx];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Colors.grey[200]!)),
          child: ListTile(
            contentPadding: const EdgeInsets.all(20),
            leading: Text(lesson.iconEmoji, style: const TextStyle(fontSize: 40)),
            title: Text(lesson.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            subtitle: Text('${lesson.reference} • ${lesson.questions.length} Quiz Questions • Includes Discussion Prompt'),
            trailing: const Icon(Icons.check_circle_rounded, color: AppTheme.accentGrassGreen),
          ),
        );
      },
    );
  }

  Widget _buildKpiCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!)),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color, size: 32)),
          const SizedBox(width: 20),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
            Text(title, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
          ])
        ],
      ),
    );
  }
}