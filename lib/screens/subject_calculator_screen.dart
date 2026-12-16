import 'package:flutter/material.dart';
import '../data/moroccan_curriculum_data.dart';

class SubjectCalculatorScreen extends StatefulWidget {
  final String title;
  final List<AcademicYear> academicYears;
  final bool isCollege;

  const SubjectCalculatorScreen({
    super.key,
    required this.title,
    required this.academicYears,
    this.isCollege = false,
  });

  @override
  State<SubjectCalculatorScreen> createState() => _SubjectCalculatorScreenState();
}

class _SubjectCalculatorScreenState extends State<SubjectCalculatorScreen> {
  late AcademicYear _selectedYear;
  late Branch _selectedBranch;
  final Map<String, TextEditingController> _controllers = {};
  
  // Specific for 3AC or 2Bac overall score components if applicable
  final TextEditingController _regionalController = TextEditingController();
  final TextEditingController _localController = TextEditingController();
  final TextEditingController _nationalController = TextEditingController();

  double _totalAverage = 0.0;
  bool _calculated = false;

  @override
  void initState() {
    super.initState();
    _selectedYear = widget.academicYears.first;
    _selectedBranch = _selectedYear.branches.first;
    _initControllers();
  }

  void _initControllers() {
    _controllers.clear();
    for (var subject in _selectedBranch.subjects) {
      _controllers[subject.nameAr] = TextEditingController();
    }
    _regionalController.clear();
    _localController.clear();
    _nationalController.clear();
    setState(() {
      _calculated = false;
      _totalAverage = 0.0;
    });
  }

  void _onYearChanged(AcademicYear? year) {
    if (year != null) {
      setState(() {
        _selectedYear = year;
        _selectedBranch = year.branches.first;
        _initControllers();
      });
    }
  }

  void _onBranchChanged(Branch? branch) {
    if (branch != null) {
      setState(() {
        _selectedBranch = branch;
        _initControllers();
      });
    }
  }

  void _calculateAverage() {
    double totalPoints = 0.0;
    double totalCoef = 0.0;
    bool hasEmpty = false;

    for (var subject in _selectedBranch.subjects) {
      String text = _controllers[subject.nameAr]?.text ?? '';
      double? val = double.tryParse(text);
      if (val != null) {
        // Clamp to 0 - 20 range
        val = val.clamp(0.0, 20.0);
        totalPoints += val * subject.coefficient;
        totalCoef += subject.coefficient;
      } else {
        hasEmpty = true;
      }
    }

    if (totalCoef == 0) return;

    double ccAverage = totalPoints / totalCoef;

    if (_selectedYear.id == '3ac') {
      // 3AC Calculation: CC (30%) + Local (30%) + Regional (40%)
      double localVal = double.tryParse(_localController.text) ?? ccAverage;
      double regionalVal = double.tryParse(_regionalController.text) ?? ccAverage;
      _totalAverage = (ccAverage * 0.30) + (localVal * 0.30) + (regionalVal * 0.40);
    } else if (_selectedYear.isBacFinalYear) {
      // 2Bac Calculation: CC (25%) + Regional (25%) + National (50%)
      double regionalVal = double.tryParse(_regionalController.text) ?? ccAverage;
      double nationalVal = double.tryParse(_nationalController.text) ?? ccAverage;
      _totalAverage = (ccAverage * 0.25) + (regionalVal * 0.25) + (nationalVal * 0.50);
    } else {
      _totalAverage = ccAverage;
    }

    setState(() {
      _calculated = true;
    });

    if (hasEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('ملاحظة: بعض المواد لم يتم إدخال نقطها (حسبت 0)'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  String _getMention(double note) {
    if (note < 10) return 'غير مستوفى / راسب';
    if (note < 12) return 'مقبول (Passable)';
    if (note < 14) return 'مستحسن (Assez Bien)';
    if (note < 16) return 'حسن (Bien)';
    return 'حسن جداً (Très Bien)';
  }

  Color _getMentionColor(double note) {
    if (note < 10) return Colors.red;
    if (note < 12) return Colors.orange;
    if (note < 14) return Colors.blue;
    if (note < 16) return Colors.indigo;
    return Colors.green;
  }

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    _regionalController.dispose();
    _localController.dispose();
    _nationalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121226) : const Color(0xFFF4F6FB),
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF4F378A),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Year & Branch Selection Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              color: isDark ? const Color(0xFF1F1F3F) : Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'اختر المستوى والشعبة:',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<AcademicYear>(
                      initialValue: _selectedYear,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: 'المستوى الدراسي',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                      items: widget.academicYears.map((year) {
                        return DropdownMenuItem(
                          value: year,
                          child: Text('${year.nameAr} - ${year.nameFr}'),
                        );
                      }).toList(),
                      onChanged: _onYearChanged,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<Branch>(
                      initialValue: _selectedBranch,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: 'الشعبة / المسلك',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                      items: _selectedYear.branches.map((branch) {
                        return DropdownMenuItem(
                          value: branch,
                          child: Text('${branch.nameAr} (${branch.nameFr})'),
                        );
                      }).toList(),
                      onChanged: _onBranchChanged,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Continuous Assessment Subjects List
            Text(
              'نقاط المواد (المراقبة المستمرة):',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 8),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _selectedBranch.subjects.length,
              itemBuilder: (context, index) {
                final subject = _selectedBranch.subjects[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1F1F3F) : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              subject.nameAr,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                            ),
                            Text(
                              '${subject.nameFr} • المعامل: ${subject.coefficient.toInt()}',
                              style: TextStyle(
                                fontSize: 12,
                                color: isDark ? Colors.white60 : Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        width: 80,
                        child: TextField(
                          controller: _controllers[subject.nameAr],
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          decoration: InputDecoration(
                            hintText: '0-20',
                            isDense: true,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            // Additional Exam Fields for 3AC or 2Bac
            if (_selectedYear.id == '3ac') ...[
              const SizedBox(height: 12),
              Card(
                color: isDark ? const Color(0xFF1F1F3F) : Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: _localController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(
                          labelText: 'معدل الامتحان المحلي (30%)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _regionalController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(
                          labelText: 'معدل الامتحان الجهوي (40%)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],

            if (_selectedYear.isBacFinalYear) ...[
              const SizedBox(height: 12),
              Card(
                color: isDark ? const Color(0xFF1F1F3F) : Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: _regionalController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(
                          labelText: 'معدل الامتحان الجهوي 1Bac (25%)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _nationalController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(
                          labelText: 'معدل الامتحان الوطني 2Bac (50%)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],

            const SizedBox(height: 20),

            // Calculate Button
            ElevatedButton(
              onPressed: _calculateAverage,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4F378A),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                elevation: 4,
              ),
              child: const Text(
                'احسب المعدل النهائي',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            if (_calculated) ...[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      _getMentionColor(_totalAverage).withOpacity(0.85),
                      _getMentionColor(_totalAverage),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'المعدل العام المحصل عليه:',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _totalAverage.toStringAsFixed(2),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 42,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _getMention(_totalAverage),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
