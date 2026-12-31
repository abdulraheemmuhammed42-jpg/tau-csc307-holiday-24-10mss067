import 'package:flutter/material.dart';

void main() {
  runApp(const SmartConverterApp());
}

class SmartConverterApp extends StatelessWidget {
  const SmartConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Converter & CGPA',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1746A2)),
        scaffoldBackgroundColor: const Color(0xFFF3F6FC),
      ),
      home: const ConverterHomePage(),
    );
  }
}

class ConverterHomePage extends StatefulWidget {
  const ConverterHomePage({super.key});

  @override
  State<ConverterHomePage> createState() => _ConverterHomePageState();
}

class _ConverterHomePageState extends State<ConverterHomePage> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Smart Converter',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFF3F6FC),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 18),
            child: Icon(Icons.calculate_outlined),
          ),
        ],
      ),
      body: IndexedStack(
        index: selectedTab,
        children: const [UnitConverterPage(), CGPACalculatorPage()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) {
          setState(() {
            selectedTab = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.swap_horiz),
            label: 'Converter',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            label: 'CGPA Calculator',
          ),
        ],
      ),
    );
  }
}

// ================= UNIT CONVERTER =================

class UnitConverterPage extends StatefulWidget {
  const UnitConverterPage({super.key});

  @override
  State<UnitConverterPage> createState() => _UnitConverterPageState();
}

class _UnitConverterPageState extends State<UnitConverterPage> {
  final inputController = TextEditingController();
  String category = 'Length';
  String fromUnit = 'Meters';
  String toUnit = 'Kilometers';
  String result = '0.00';

  final Map<String, List<String>> units = {
    'Length': [
      'Meters',
      'Kilometers',
      'Centimeters',
      'Millimeters',
      'Miles',
      'Feet',
      'Inches',
    ],
    'Weight': ['Kilograms', 'Grams', 'Milligrams', 'Pounds', 'Ounces'],
    'Temperature': ['Celsius', 'Fahrenheit', 'Kelvin'],
  };

  @override
  void dispose() {
    inputController.dispose();
    super.dispose();
  }

  void changeCategory(String value) {
    setState(() {
      category = value;
      fromUnit = units[value]![0];
      toUnit = units[value]![1];
      result = '0.00';
    });
  }

  double convert(double value) {
    if (category == 'Length') {
      double meters;

      switch (fromUnit) {
        case 'Kilometers':
          meters = value * 1000;
          break;
        case 'Centimeters':
          meters = value / 100;
          break;
        case 'Millimeters':
          meters = value / 1000;
          break;
        case 'Miles':
          meters = value * 1609.344;
          break;
        case 'Feet':
          meters = value * 0.3048;
          break;
        case 'Inches':
          meters = value * 0.0254;
          break;
        default:
          meters = value;
      }

      switch (toUnit) {
        case 'Kilometers':
          return meters / 1000;
        case 'Centimeters':
          return meters * 100;
        case 'Millimeters':
          return meters * 1000;
        case 'Miles':
          return meters / 1609.344;
        case 'Feet':
          return meters / 0.3048;
        case 'Inches':
          return meters / 0.0254;
        default:
          return meters;
      }
    }

    if (category == 'Weight') {
      double grams;

      switch (fromUnit) {
        case 'Kilograms':
          grams = value * 1000;
          break;
        case 'Milligrams':
          grams = value / 1000;
          break;
        case 'Pounds':
          grams = value * 453.59237;
          break;
        case 'Ounces':
          grams = value * 28.349523125;
          break;
        default:
          grams = value;
      }

      switch (toUnit) {
        case 'Kilograms':
          return grams / 1000;
        case 'Milligrams':
          return grams * 1000;
        case 'Pounds':
          return grams / 453.59237;
        case 'Ounces':
          return grams / 28.349523125;
        default:
          return grams;
      }
    }

    double celsius;

    switch (fromUnit) {
      case 'Fahrenheit':
        celsius = (value - 32) * 5 / 9;
        break;
      case 'Kelvin':
        celsius = value - 273.15;
        break;
      default:
        celsius = value;
    }

    switch (toUnit) {
      case 'Fahrenheit':
        return (celsius * 9 / 5) + 32;
      case 'Kelvin':
        return celsius + 273.15;
      default:
        return celsius;
    }
  }

  void performConversion() {
    final value = double.tryParse(inputController.text);

    if (value == null) {
      setState(() {
        result = 'Enter a valid number';
      });
      return;
    }

    if (category == 'Temperature' && fromUnit == 'Kelvin' && value < 0) {
      setState(() {
        result = 'Invalid Kelvin value';
      });
      return;
    }

    if (category == 'Temperature' && fromUnit == 'Celsius' && value < -273.15) {
      setState(() {
        result = 'Below absolute zero';
      });
      return;
    }

    if (category == 'Temperature' &&
        fromUnit == 'Fahrenheit' &&
        value < -459.67) {
      setState(() {
        result = 'Below absolute zero';
      });
      return;
    }

    final converted = convert(value);

    setState(() {
      result = converted.toStringAsFixed(4);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'UNIT CONVERTER',
            style: TextStyle(
              color: Color(0xFF1746A2),
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Convert anything.',
            style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            'Simple and accurate unit conversions.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 25),

          const Text(
            'Select Category',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          Wrap(
            spacing: 8,
            children: [
              categoryChip('Length', Icons.straighten),
              categoryChip('Weight', Icons.scale_outlined),
              categoryChip('Temperature', Icons.thermostat),
            ],
          ),

          const SizedBox(height: 25),

          TextField(
            controller: inputController,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
              signed: true,
            ),
            decoration: InputDecoration(
              labelText: 'Enter value',
              hintText: 'e.g. 100',
              prefixIcon: const Icon(Icons.edit_outlined),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: unitDropdown('From', fromUnit, (value) {
                  setState(() {
                    fromUnit = value!;
                  });
                }),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Icon(Icons.arrow_forward, color: Color(0xFF1746A2)),
              ),
              Expanded(
                child: unitDropdown('To', toUnit, (value) {
                  setState(() {
                    toUnit = value!;
                  });
                }),
              ),
            ],
          ),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: performConversion,
              icon: const Icon(Icons.sync),
              label: const Text(
                'Convert Now',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1746A2),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),

          const SizedBox(height: 25),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF123477), Color(0xFF2864C7)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                const Text(
                  'CONVERSION RESULT',
                  style: TextStyle(
                    color: Colors.white70,
                    letterSpacing: 1.5,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  result,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$toUnit',
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget categoryChip(String name, IconData icon) {
    final selected = category == name;

    return ChoiceChip(
      selected: selected,
      label: Text(name),
      avatar: Icon(icon, size: 17),
      onSelected: (_) => changeCategory(name),
      selectedColor: const Color(0xFFDCE8FF),
      labelStyle: TextStyle(
        color: selected ? const Color(0xFF1746A2) : Colors.black87,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget unitDropdown(
    String label,
    String value,
    ValueChanged<String?> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: value,
          isExpanded: true,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 12,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          items: units[category]!
              .map(
                (unit) => DropdownMenuItem(
                  value: unit,
                  child: Text(
                    unit,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}

// ================= CGPA CALCULATOR =================

class Course {
  final String name;
  final int creditUnit;
  final String grade;

  Course({required this.name, required this.creditUnit, required this.grade});

  double get gradePoint {
    switch (grade) {
      case 'A':
        return 5;
      case 'B':
        return 4;
      case 'C':
        return 3;
      case 'D':
        return 2;
      case 'E':
        return 1;
      default:
        return 0;
    }
  }
}

class CGPACalculatorPage extends StatefulWidget {
  const CGPACalculatorPage({super.key});

  @override
  State<CGPACalculatorPage> createState() => _CGPACalculatorPageState();
}

class _CGPACalculatorPageState extends State<CGPACalculatorPage> {
  final List<Course> courses = [];

  final nameController = TextEditingController();
  final creditController = TextEditingController();

  String selectedGrade = 'A';

  double get totalCredits =>
      courses.fold(0, (sum, course) => sum + course.creditUnit);

  double get totalPoints => courses.fold(
    0,
    (sum, course) => sum + course.gradePoint * course.creditUnit,
  );

  double get gpa => totalCredits == 0 ? 0 : totalPoints / totalCredits;

  @override
  void dispose() {
    nameController.dispose();
    creditController.dispose();
    super.dispose();
  }

  void addCourse() {
    final name = nameController.text.trim();
    final credit = int.tryParse(creditController.text.trim());

    if (name.isEmpty || credit == null || credit <= 0 || credit > 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a course name and a valid credit unit (1–10).'),
        ),
      );
      return;
    }

    setState(() {
      courses.add(Course(name: name, creditUnit: credit, grade: selectedGrade));
    });

    nameController.clear();
    creditController.clear();
    selectedGrade = 'A';

    Navigator.pop(context);
  }

  void showAddCourseDialog() {
    selectedGrade = 'A';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Add New Course'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Course Name',
                        hintText: 'e.g. CSC 307',
                        prefixIcon: Icon(Icons.book_outlined),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: creditController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Credit Unit',
                        hintText: 'e.g. 3',
                        prefixIcon: Icon(Icons.numbers),
                      ),
                    ),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<String>(
                      initialValue: selectedGrade,
                      decoration: const InputDecoration(
                        labelText: 'Grade Obtained',
                        prefixIcon: Icon(Icons.grade_outlined),
                      ),
                      items: ['A', 'B', 'C', 'D', 'E', 'F']
                          .map(
                            (grade) => DropdownMenuItem(
                              value: grade,
                              child: Text(grade),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setDialogState(() {
                          selectedGrade = value!;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: addCourse,
                  child: const Text('Add Course'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void deleteCourse(int index) {
    setState(() {
      courses.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ACADEMIC PERFORMANCE',
            style: TextStyle(
              color: Color(0xFF1746A2),
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'CGPA Calculator',
            style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            'Track your grades and calculate your GPA.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 25),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(23),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF123477), Color(0xFF2864C7)],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                const Text(
                  'YOUR GPA',
                  style: TextStyle(
                    color: Colors.white70,
                    letterSpacing: 2,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  gpa.toStringAsFixed(2),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 45,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Out of 5.00',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 22),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    summaryItem('Courses', '${courses.length}'),
                    summaryItem('Credit Units', '${totalCredits.toInt()}'),
                    summaryItem('Grade Points', totalPoints.toStringAsFixed(1)),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Your Courses',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
              TextButton.icon(
                onPressed: showAddCourseDialog,
                icon: const Icon(Icons.add),
                label: const Text('Add Course'),
              ),
            ],
          ),

          const SizedBox(height: 10),

          if (courses.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Icon(Icons.menu_book_outlined, size: 45, color: Colors.grey),
                  SizedBox(height: 12),
                  Text(
                    'No courses added yet.',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Tap Add Course to get started.',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            )
          else
            ...courses.asMap().entries.map((entry) {
              final index = entry.key;
              final course = entry.value;

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: const Color(0xFFDCE8FF),
                      child: Text(
                        course.grade,
                        style: const TextStyle(
                          color: Color(0xFF1746A2),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            course.name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${course.creditUnit} Credit Unit • ${course.gradePoint.toStringAsFixed(0)} Grade Point',
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Delete course',
                      onPressed: () => deleteCourse(index),
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                    ),
                  ],
                ),
              );
            }),

          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xFFDCE8FF),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, color: Color(0xFF1746A2)),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Grading scale: A = 5, B = 4, C = 3, D = 2, E = 1, F = 0. GPA is calculated using weighted credit units.',
                    style: TextStyle(fontSize: 12, color: Color(0xFF1746A2)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget summaryItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 10),
        ),
      ],
    );
  }
}
