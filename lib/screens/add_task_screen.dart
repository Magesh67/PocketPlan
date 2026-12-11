
import 'package:flutter/material.dart';
import 'package:pocket_plan/models/task.dart';
import '../theme/app_theme.dart';

class AddTaskScreen extends StatefulWidget {
  final Task? task;
  const AddTaskScreen({super.key,this.task});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final titleController = TextEditingController();

  String? selectedSubject;
  int selectedDay = 1;

  final List<String> subjects = [
    'Math',
    'Design',
    'Coding',
  ];

  @override
  void initState(){
    super.initState();
    if(widget.task!=null){
      titleController.text= widget.task!.title;
      selectedSubject=widget.task!.subject;
      selectedDay=widget.task!.plannedDay;
    }
  }
  void dispose() {
    titleController.dispose();
    super.dispose();
  }

  void saveTask() {
    if (titleController.text.trim().isEmpty ||
        selectedSubject == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter all task details'),
        ),
      );
      return;
    }

    final updatedTask = Task(
      id:widget.task?.id??
       DateTime.now().millisecondsSinceEpoch.toString(),
      title: titleController.text.trim(),
      subject: selectedSubject!,
      plannedDay: selectedDay,
      done:widget.task?.done??false,
    );

    Navigator.pop(context, updatedTask);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(15),
            bottomRight: Radius.circular(15)
          )
        ),
        title:  Text(
          widget.task==null?'Add New Task':"Edit Task",style:TextStyle(fontSize: 20,fontWeight: FontWeight.bold)),
        backgroundColor:Colors.white 
         
      ),

      body: Center(
      
        
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 600,
          ),

          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  'Create Your Task',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.headingColor,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  'Plan your study and achieve your goals.',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 28),

                // Task Title
                const Text(
                  'Task Title',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    hintText: 'Enter your task',
                    prefixIcon: const Icon(Icons.edit_note),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                // Subject
                const Text(
                  'Subject',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                DropdownButtonFormField<String>(
                  initialValue: selectedSubject,
                  decoration: InputDecoration(
                    hintText: 'Select subject',
                    prefixIcon: const Icon(Icons.book_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: subjects.map((subject) {
                    return DropdownMenuItem(
                      value: subject,
                      child: Text(subject),
                    );
                  }).toList(),

                  onChanged: (value) {
                    setState(() {
                      selectedSubject = value;
                    });
                  },
                ),

                const SizedBox(height: 22),

                // Planned Day
                const Text(
                  'Planned Day',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                DropdownButtonFormField<int>(
                  initialValue: selectedDay,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.calendar_today),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: List.generate(7, (index) {
                    final day = index + 1;

                    return DropdownMenuItem(
                      value: day,
                      child: Text('Day $day'),
                    );
                  }).toList(),

                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedDay = value;
                      });
                    }
                  },
                ),

                const SizedBox(height: 32),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: saveTask,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child:  Text(widget.task==null?"Save Task":"Save Changes",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Cancel Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Cancel'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
