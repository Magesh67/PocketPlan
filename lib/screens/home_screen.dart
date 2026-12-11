import 'package:flutter/material.dart';
import 'package:pocket_plan/models/data/seed_data.dart';
import 'package:pocket_plan/models/task.dart';
import 'package:pocket_plan/providers/task_provider.dart';
import 'package:pocket_plan/screens/add_task_screen.dart';
import '../theme/app_theme.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedSubject = 'All';

  final List<String> subjects = ['All', 'Math', 'Design', 'Coding'];

  Future<void> deleteTask(Task task) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Task'),
        content: Text('Are you sure you want to delete "${task.title}"?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext, false);
            },
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext, true);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    try {
      await context.read<TaskProvider>().deleteTask(task.id);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Task deleted successfully!')),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to delete task. Please try again.'),
        ),
      );
    }
  }

  Color getCategoryColor(String subject) {
    switch (subject) {
      case 'Math':
        return const Color(0xFF10B981);
      case 'Design':
        return const Color(0xFF3B82F6);
      case 'Coding':
        return const Color(0xFF8B5CF6);
      default:
        return AppTheme.primaryColor;
    }
  }

  IconData getCategoryIcon(String subject) {
    switch (subject) {
      case 'Math':
        return Icons.calculate_outlined;
      case 'Design':
        return Icons.palette_outlined;
      case 'Coding':
        return Icons.code;
      default:
        return Icons.grid_view_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final taskProvider = context.watch<TaskProvider>();

    if (taskProvider.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final allTasks = taskProvider.tasks;

    final tasks = allTasks.where((task) {
      return selectedSubject == 'All' || task.subject == selectedSubject;
    }).toList();

    final completedTasks = allTasks.where((task) => task.done).length;
    final totalTasks = allTasks.length;

    final progress = totalTasks == 0 ? 0.0 : completedTasks / totalTasks;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 232, 234, 235),

      // APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(15),
            bottomRight: Radius.circular(15),
          ),
        ),
        elevation: 0,
        titleSpacing: 20,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.check_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.headingColor,
                ),
                children: [
                  TextSpan(text: 'Pocket'),
                  TextSpan(
                    text: 'Plan',
                    style: TextStyle(color: AppTheme.primaryColor),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Calendar',
            onPressed: () {},
            icon: const Icon(
              Icons.calendar_month_rounded,
              color: AppTheme.headingColor,
              size: 25,
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),

      // MAIN BODY
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // WELCOME SECTION
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Your Study Planner',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.headingColor,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              'Plan your day. Achieve your goals !',
                              style: TextStyle(
                                fontSize: 15,
                                color: AppTheme.subtitleColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // STUDY PROGRESS CARD
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFD1FAE5), Color(0xFFA7F3D0)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryColor.withOpacity(0.12),
                          blurRadius: 15,
                          offset: const Offset(0, 7),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.bar_chart_rounded,
                              color: AppTheme.successColor,
                              size: 28,
                            ),
                            SizedBox(width: 10),
                            Text(
                              'Study Progress',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.headingColor,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '$completedTasks',
                              style: const TextStyle(
                                fontSize: 38,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.successColor,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 7),
                              child: Text(
                                ' / $totalTasks Completed',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.headingColor,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 11,
                            backgroundColor: Colors.white,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              AppTheme.successColor,
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          '${(progress * 100).round()}% of your tasks completed. Keep going!',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.headingColor,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // TASK HEADING
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'My Tasks',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.headingColor,
                        ),
                      ),
                      Text(
                        '${tasks.length} Tasks',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.subtitleColor,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // CATEGORY FILTERS
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: subjects.map((subject) {
                        final selected = selectedSubject == subject;

                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            child: ChoiceChip(
                              avatar: Icon(
                                getCategoryIcon(subject),
                                size: 17,
                                color: selected
                                    ? Colors.white
                                    : AppTheme.subtitleColor,
                              ),
                              label: Text(subject),
                              selected: selected,
                              showCheckmark: false,
                              backgroundColor: Colors.white,
                              selectedColor: AppTheme.primaryColor,
                              side: BorderSide(
                                color: selected
                                    ? AppTheme.primaryColor
                                    : AppTheme.borderColor,
                              ),
                              labelStyle: TextStyle(
                                color: selected
                                    ? Colors.white
                                    : AppTheme.headingColor,
                                fontWeight: FontWeight.w600,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              onSelected: (_) {
                                setState(() {
                                  selectedSubject = subject;
                                });
                              },
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // TASK LIST
                  if (tasks.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Column(
                        children: [
                          Icon(
                            Icons.task_alt_rounded,
                            size: 45,
                            color: AppTheme.primaryColor,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'No tasks found!',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.headingColor,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Try another category.',
                            style: TextStyle(color: AppTheme.subtitleColor),
                          ),
                        ],
                      ),
                    )
                  else
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: tasks.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final task = tasks[index];
                        final categoryColor = getCategoryColor(task.subject);
                        return AnimatedContainer(
                          margin: const EdgeInsets.only(bottom: 5),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 20,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          duration: const Duration(milliseconds: 300),
                          child: Row(
                            children: [
                              Checkbox(
                                value: task.done,
                                onChanged: (value) async {
                                  try {
                                    await context
                                        .read<TaskProvider>()
                                        .toggleTask(task.id, value ?? false);
                                  } catch (e) {
                                    if (!context.mounted) return;

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Failed to update task status.',
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),

                              const SizedBox(width: 8),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      task.title,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        decoration: task.done
                                            ? TextDecoration.lineThrough
                                            : null,
                                      ),
                                    ),

                                    const SizedBox(height: 5),

                                    Text(
                                      '${task.subject} • Day ${task.plannedDay}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: categoryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: () async {
                                      final updatedTask =
                                          await Navigator.push<Task>(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  AddTaskScreen(task: task),
                                            ),
                                          );

                                      if (!mounted) return;

                                      if (updatedTask != null) {
                                        context.read<TaskProvider>().updateTask(
                                          updatedTask,
                                        );
                                        if (index != -1) {
                                          initialTasks[index] = updatedTask;
                                        }
                                      }
                                    },
                                    icon: const Icon(
                                      Icons.edit_outlined,
                                      size: 20,
                                      color: AppTheme.primaryColor,
                                    ),
                                    tooltip: "Edit Task",
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      deleteTask(task);
                                    },
                                      
                                    icon: Icon(
                                      Icons.delete,
                                      color: Colors.redAccent,
                                    ),
                                    tooltip: "Delete Task",
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),

      // ADD TASK BUTTON
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final newTask = await Navigator.push<Task>(
            context,
            MaterialPageRoute(builder: (context) => const AddTaskScreen()),
          );

          if (newTask == null || !mounted) return;

          try {
            await context.read<TaskProvider>().addTask(newTask);

            if (!mounted) return;

            setState(() {
              selectedSubject = 'All';
            });

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Task added successfully!')),
            );
          } catch (e) {
            if (!mounted) return;

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Failed to save task. Please try again.'),
              ),
            );
          }
        },
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: const Color.fromARGB(255, 0, 0, 0),
        elevation: 5,
        icon: const Icon(Icons.add_rounded, size: 25),
        label: const Text(
          'Add Task',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
