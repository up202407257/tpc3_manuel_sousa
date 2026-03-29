import 'package:flutter/material.dart';

void main() {
  runApp(const FilterApp());
}

class FilterApp extends StatelessWidget {
  const FilterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Filter App',
      home: const FilterPage(),
    );
  }
}

class FilterPage extends StatefulWidget {
  const FilterPage({super.key});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  String? selectedCourse;
  String? selectedSubject;
  bool showResults = false;

  void applyFilter() {
    setState(() {
      showResults = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool hasSummaries =
        selectedCourse == 'LEIC' && selectedSubject == 'ESof';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Summaries'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              key: const Key('filterButton'),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    String? tempCourse = selectedCourse;
                    String? tempSubject = selectedSubject;

                    return AlertDialog(
                      title: const Text('Filter Summaries'),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          DropdownButtonFormField<String>(
                            key: const Key('courseDropdown'),
                            value: tempCourse,
                            hint: const Text('Select course'),
                            items: const [
                              DropdownMenuItem(
                                value: 'LEIC',
                                child: Text('LEIC'),
                              ),
                            ],
                            onChanged: (value) {
                              tempCourse = value;
                            },
                          ),
                          const SizedBox(height: 16),
                          DropdownButtonFormField<String>(
                            key: const Key('subjectDropdown'),
                            value: tempSubject,
                            hint: const Text('Select subject'),
                            items: const [
                              DropdownMenuItem(
                                value: 'ESof',
                                child: Text('ESof'),
                              ),
                              DropdownMenuItem(
                                value: 'Fis1',
                                child: Text('Fis1'),
                              ),
                            ],
                            onChanged: (value) {
                              tempSubject = value;
                            },
                          ),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text('Cancel'),
                        ),
                        ElevatedButton(
                          key: const Key('applyFilterButton'),
                          onPressed: () {
                            setState(() {
                              selectedCourse = tempCourse;
                              selectedSubject = tempSubject;
                            });
                            Navigator.pop(context);
                            applyFilter();
                          },
                          child: const Text('Apply'),
                        ),
                      ],
                    );
                  },
                );
              },
              child: const Text('Filter'),
            ),
            const SizedBox(height: 24),
            if (showResults && hasSummaries) ...[
              const Text(
                'Filtered summaries:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Card(
                key: Key('summaryCard'),
                child: ListTile(
                  title: Text('ESof Summary 1'),
                  subtitle: Text('Course: LEIC'),
                ),
              ),
            ],
            if (showResults && !hasSummaries) ...[
              const Text(
                'No summaries available for the selected criteria',
                key: Key('noSummariesMessage'),
                style: TextStyle(fontSize: 16),
              ),
            ],
          ],
        ),
      ),
    );
  }
}