import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:classpilot/constants/colors.dart';
import 'package:classpilot/models/assignment_model.dart';
import 'package:classpilot/models/course_model.dart';
import 'package:classpilot/services/database/assignment_service.dart';
import 'package:classpilot/services/database/course_service.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final courseService = CourseService();
    final assignmentService = AssignmentService();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'ClassPilot',
                      style: TextStyle(
                        color: primaryColor,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 0,
                        ),
                      ),
                      child: TextButton.icon(
                        onPressed: () {
                          GoRouter.of(context).push('/add-course');
                        },
                        icon: const Icon(
                          Icons.add,
                          color: Colors.white,
                        ),
                        label: const Text(
                          'Add Course',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                const Text(
                  'ClassPilot helps you manage your courses, academic deadlines, notes, and study schedule.',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 20),

                FutureBuilder<Map<String, List<Assignment>>>(
                  future: assignmentService.getAssignmentsWithCourseName(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    final upcomingItems = <Map<String, dynamic>>[];

                    snapshot.data!.forEach((courseName, assignments) {
                      for (final assignment in assignments) {
                        if (assignment.dueDate.isAfter(DateTime.now())) {
                          upcomingItems.add({
                            'courseName': courseName,
                            'assignment': assignment,
                          });
                        }
                      }
                    });

                    upcomingItems.sort((a, b) {
                      final assignmentA = a['assignment'] as Assignment;
                      final assignmentB = b['assignment'] as Assignment;
                      return assignmentA.dueDate.compareTo(assignmentB.dueDate);
                    });

                    final nearestItems = upcomingItems.take(3).toList();

                    if (nearestItems.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Upcoming Deadlines',
                          style: TextStyle(
                            color: primaryColor,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Column(
                          children: nearestItems.map((item) {
                            final assignment = item['assignment'] as Assignment;
                            final courseName = item['courseName'] as String;
                            final hoursLeft =
                                assignment.dueDate.difference(DateTime.now()).inHours;

                            return Card(
                              color: surfaceColor,
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              child: ListTile(
                                title: Text(
                                  assignment.name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  '$courseName • ${DateFormat.yMMMd().add_Hm().format(assignment.dueDate)}',
                                  style: const TextStyle(
                                    color: Colors.white60,
                                    fontSize: 12,
                                  ),
                                ),
                                trailing: Text(
                                  hoursLeft < 24 ? '${hoursLeft}h left' : '${hoursLeft ~/ 24}d left',
                                  style: TextStyle(
                                    color: dangerColor,
                                    fontWeight: FontWeight.bold,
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
                        ),
                        const SizedBox(height: 20),
                      ],
                    );
                  },
                ),

                // StreamBuilder to show list of courses
                const Text(
                  'Courses',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Your running subjects',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 10),
                StreamBuilder<List<Course>>(
                  stream: courseService.courses,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(
                          child: Padding(
                        padding: EdgeInsets.symmetric(
                            vertical: MediaQuery.of(context).size.height / 5),
                        child: Column(
                          children: [
                            Image.asset(
                              'assets/course.png',
                              width: 200,
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'No courses available.Feel free to add a course!',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ));
                    } else {
                      final courses = snapshot.data!;

                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: courses.length,
                        itemBuilder: (context, index) {
                          final course = courses[index];

                          return Card(
                            elevation: 0,
                            color: lightGreen,
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: ListTile(
                                title: Text(
                                  course.name,
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 15,
                                  ),
                                ),
                                subtitle: Text(
                                  course.description,
                                  style: const TextStyle(
                                    color: Colors.black87,
                                    fontSize: 12,
                                  ),
                                ),
                                onTap: () {
                                  GoRouter.of(context).push(
                                    '/single-course',
                                    extra: course,
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
