import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:classpilot/constants/colors.dart';
import 'package:classpilot/models/assignment_model.dart';
import 'package:classpilot/services/database/assignment_service.dart';
import 'package:classpilot/services/database/notifications_service.dart';
import 'package:classpilot/widgets/countdown_timer.dart';

class AssignmentsScreen extends StatefulWidget {
  const AssignmentsScreen({super.key});

  @override
  State<AssignmentsScreen> createState() => _AssignmentsScreenState();
}

class _AssignmentsScreenState extends State<AssignmentsScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _searchKeyword = '';
  String _selectedFilter = 'All';

  Future<Map<String, List<Assignment>>> _fetchAssignments() async {
    return await AssignmentService().getAssignmentsWithCourseName();
  }

  Future<void> _checkAndStoreOverdueAssignments() async {
    await NotificationsService().storeOverdueAssignments();
  }

  bool _matchesSearch(Assignment assignment) {
    if (_searchKeyword.isEmpty) {
      return true;
    }

    final keyword = _searchKeyword.toLowerCase();

    return assignment.name.toLowerCase().contains(keyword) ||
        assignment.description.toLowerCase().contains(keyword) ||
        assignment.duration.toLowerCase().contains(keyword);
  }

  bool _matchesFilter(Assignment assignment) {
    final now = DateTime.now();

    if (_selectedFilter == 'Upcoming') {
      return assignment.dueDate.isAfter(now);
    }

    if (_selectedFilter == 'Overdue') {
      return assignment.dueDate.isBefore(now);
    }

    return true;
  }

  Map<String, List<Assignment>> _filterAssignments(
      Map<String, List<Assignment>> assignmentsMap,
      ) {
    final filteredMap = <String, List<Assignment>>{};

    assignmentsMap.forEach((courseName, assignments) {
      final filteredAssignments = assignments.where((assignment) {
        return _matchesSearch(assignment) && _matchesFilter(assignment);
      }).toList();

      filteredAssignments.sort((a, b) => a.dueDate.compareTo(b.dueDate));

      if (filteredAssignments.isNotEmpty) {
        filteredMap[courseName] = filteredAssignments;
      }
    });

    return filteredMap;
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAndStoreOverdueAssignments();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget _buildSearchAndFilterBar() {
    return Column(
      children: [
        TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search assignments...',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchKeyword.isEmpty
                ? null
                : IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                _searchController.clear();
                setState(() {
                  _searchKeyword = '';
                });
              },
            ),
          ),
          onChanged: (value) {
            setState(() {
              _searchKeyword = value.trim();
            });
          },
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Text(
              'Filter:',
              style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: DropdownButtonFormField<String>(
                value: _selectedFilter,
                dropdownColor: surfaceColor,
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'All',
                    child: Text('All'),
                  ),
                  DropdownMenuItem(
                    value: 'Upcoming',
                    child: Text('Upcoming'),
                  ),
                  DropdownMenuItem(
                    value: 'Overdue',
                    child: Text('Overdue'),
                  ),
                ],
                onChanged: (value) {
                  if (value == null) {
                    return;
                  }

                  setState(() {
                    _selectedFilter = value;
                  });
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAssignmentList(Map<String, List<Assignment>> assignmentsMap) {
    final filteredAssignmentsMap = _filterAssignments(assignmentsMap);

    if (filteredAssignmentsMap.isEmpty) {
      return const Expanded(
        child: Center(
          child: Text('No matching assignments found.'),
        ),
      );
    }

    return Expanded(
      child: ListView.builder(
        padding: const EdgeInsets.only(top: 16),
        itemCount: filteredAssignmentsMap.keys.length,
        itemBuilder: (context, index) {
          final courseName = filteredAssignmentsMap.keys.elementAt(index);
          final assignments = filteredAssignmentsMap[courseName]!;

          return ExpansionTile(
            title: Text(
              courseName,
              style: TextStyle(
                fontSize: 18,
                color: darkGreen,
                fontWeight: FontWeight.bold,
              ),
            ),
            children: assignments.map((assignment) {
              final isOverdue = assignment.dueDate.isBefore(DateTime.now());

              return Card(
                margin: const EdgeInsets.symmetric(
                  vertical: 6,
                  horizontal: 4,
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 16,
                  ),
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          assignment.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isOverdue ? dangerColor : primaryColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          isOverdue ? 'Overdue' : 'Upcoming',
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Due Date: ${DateFormat.yMMMd().format(assignment.dueDate)}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white60,
                          ),
                        ),
                        Text(
                          'Due Time: ${assignment.dueTime.hour.toString().padLeft(2, '0')}:${assignment.dueTime.minute.toString().padLeft(2, '0')}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white60,
                          ),
                        ),
                        Text(
                          'Duration: ${assignment.duration}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white60,
                          ),
                        ),
                        Text(
                          'Description: ${assignment.description}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white60,
                          ),
                        ),
                        const SizedBox(height: 6),
                        CountdownTimer(
                          dueDate: assignment.dueDate,
                        ),
                      ],
                    ),
                  ),
                  onTap: () {
                    GoRouter.of(context).push(
                      '/single-assignment',
                      extra: assignment,
                    );
                  },
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Assignments'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              GoRouter.of(context).push('/notifications');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<Map<String, List<Assignment>>>(
          future: _fetchAssignments(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Column(
                children: [
                  _buildSearchAndFilterBar(),
                  const Expanded(
                    child: Center(
                      child: Text('No assignments available.'),
                    ),
                  ),
                ],
              );
            }

            return Column(
              children: [
                _buildSearchAndFilterBar(),
                _buildAssignmentList(snapshot.data!),
              ],
            );
          },
        ),
      ),
    );
  }
}