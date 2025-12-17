

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:todo_list_app/controller/task_provider/task_provider.dart';
import 'package:todo_list_app/utils/color_constants.dart';
import 'package:todo_list_app/view/add_task_screen/add_task_screen.dart';
import 'package:todo_list_app/view/todo_details_screen/todo_details_screen.dart';
import 'package:todo_list_app/view/widgets/task_cards.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = context.watch<TaskProvider>().tasks; // ✅ HERE

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: ColorConstants.primary,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTaskScreen()),
          );
        },
        child: const Icon(Icons.add, color: ColorConstants.whiteColor),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              const Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundImage: AssetImage(
                      "assets/901210ec7ed8354f0381048e36ad313086274aaf.jpg",
                    ),
                  ),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Hello!", style: TextStyle(fontSize: 14)),
                      Text(
                        "Livia Vaccaro",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Icon(Icons.notifications_none, size: 26),
                      Positioned(
                        right: 0,
                        top: 2,
                        child: CircleAvatar(
                          radius: 5,
                          backgroundColor: ColorConstants.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 32),

              /// Title
              Row(
                children: [
                  Text(
                    "Task To do",
                    style: GoogleFonts.lexendDeca(
                      fontSize: 19,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    radius: 12,
                    backgroundColor: ColorConstants.primary.withOpacity(0.15),
                    child: Text(
                      tasks.length.toString(),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: ColorConstants.primary,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// Task List
              Expanded(
                child: tasks.isEmpty
                    ? const Center(
                        child: Text(
                          "No tasks added yet",
                          style: TextStyle(color: ColorConstants.grey),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 80),
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          final task = tasks[index];
                          return TaskCard(
                            color: task['color'],
                            icon: task['icon'],
                            title: task['title'],
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => TodoDetailsScreen(task: task),
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
