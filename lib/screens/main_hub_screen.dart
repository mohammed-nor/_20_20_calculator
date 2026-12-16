import 'package:flutter/material.dart';
import '../data/moroccan_curriculum_data.dart';
import 'subject_calculator_screen.dart';
import '../main.dart';

class MainHubScreen extends StatelessWidget {
  const MainHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121226) : const Color(0xFFF4F6FB),
      appBar: AppBar(
        title: const Text(
          'حاسبة التلميذ والمعدلات 20/20',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF4F378A),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Welcome Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4F378A), Color(0xFF6B4FA0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'مرحباً بك في حاسبة 20/20 👋',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'اختر نوع الحاسبة لحساب نقاطك ومعدلك الدراسي وفق المنظومة التعليمية المغربية:',
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Option 1: Points Sum Calculator
            _buildNavCard(
              context: context,
              titleAr: 'حاسبة جمع النقاط المباشرة',
              titleFr: 'Calculateur de Somme Directe',
              description: 'جمع وإضافة النقاط بسهولة مع خاصية تحديد الحد الأقصى للنقاط.',
              icon: Icons.calculate_rounded,
              accentColor: const Color(0xFF6C5CE7),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              },
            ),
            const SizedBox(height: 16),

            // Option 2: Collège Grade Calculator
            _buildNavCard(
              context: context,
              titleAr: 'حاسبة معدل الإعدادي (جميع السنوات)',
              titleFr: 'Calculateur Collège (1AC, 2AC, 3AC)',
              description: 'حساب معدلات الدورة والامتحان المحلي والجهوي لجميع مسالك الإعدادي.',
              icon: Icons.school_rounded,
              accentColor: const Color(0xFF00CEC9),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SubjectCalculatorScreen(
                      title: 'حاسبة سلك الإعدادي (Collège)',
                      academicYears: MoroccanCurriculumData.collegeYears,
                      isCollege: true,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),

            // Option 3: Lycée Grade Calculator
            _buildNavCard(
              context: context,
              titleAr: 'حاسبة معدل الثانوي التأهيلي (البكالوريا)',
              titleFr: 'Calculateur Lycée (TC, 1Bac, 2Bac)',
              description: 'حساب معدل الجذع المشترك، الجهوي والوطني لجميع الشعب والمسالك.',
              icon: Icons.workspace_premium_rounded,
              accentColor: const Color(0xFFFF7675),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SubjectCalculatorScreen(
                      title: 'حاسبة سلك الثانوي (Lycée)',
                      academicYears: MoroccanCurriculumData.lyceeYears,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildNavCard({
    required BuildContext context,
    required String titleAr,
    required String titleFr,
    required String description,
    required IconData icon,
    required Color accentColor,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      color: isDark ? const Color(0xFF1F1F3F) : Colors.white,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 36, color: accentColor),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      titleAr,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      titleFr,
                      style: TextStyle(
                        fontSize: 12,
                        color: accentColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 13,
                        color: isDark ? Colors.white60 : Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_back_ios_rounded,
                size: 18,
                color: isDark ? Colors.white38 : Colors.black38,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
