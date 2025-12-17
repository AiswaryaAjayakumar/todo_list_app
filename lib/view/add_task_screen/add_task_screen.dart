import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_list_app/controller/add_task_provider/add_task_provider.dart';
import 'package:todo_list_app/controller/task_provider/task_provider.dart';
import 'package:todo_list_app/view/widgets/form_cards.dart';
import '../../utils/color_constants.dart';

class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AddTaskProvider>();

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFF6FAFF),
                Color(0xFFFFF8EE),
              ],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                20,
                20,
                20,
                MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Column(
                children: [
                  const SizedBox(height: 12),

                  /// AppBar
                  Row(
                    children: [
                      InkWell(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.arrow_back_ios_new, size: 20),
                      ),
                      const Spacer(),
                      const Text(
                        "Add task",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.notifications_none),
                    ],
                  ),

                  const SizedBox(height: 30),

                  inputCard(
                    label: "Project Name",
                    child: TextField(
                      controller: provider.titleController,
                      decoration:
                          const InputDecoration(border: InputBorder.none),
                    ),
                  ),

                  const SizedBox(height: 20),

                  inputCard(
                    label: "Description",
                    child: TextField(
                      controller: provider.descriptionController,
                      maxLines: 4,
                      decoration:
                          const InputDecoration(border: InputBorder.none),
                    ),
                  ),

                  const SizedBox(height: 20),

                  dateCard(
                    label: "Start Date",
                    value: provider.formatDate(provider.startDate),
                    onTap: () => provider.pickDate(context, true),
                  ),

                  const SizedBox(height: 20),

                  dateCard(
                    label: "End Date",
                    value: provider.formatDate(provider.endDate),
                    onTap: () => provider.pickDate(context, false),
                  ),

                  const SizedBox(height: 40),

                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorConstants.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                        elevation: 8,
                      ),
                      onPressed: () {
                        context
                            .read<TaskProvider>()
                            .addTask(provider.buildTask());

                        provider.clear();
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Add Project",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
