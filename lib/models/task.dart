class Task{
  final String id;
   String title;
   String subject;
   int plannedDay;
    bool done;

Task({
  required this.id,
  required this.title,
  required this.subject,
  required this.plannedDay,
  this.done=false,
});

Map<String, dynamic> toMap(){
return{
  "id":id,
  "title":title,
  "subject":subject,
  "plannedDay":plannedDay,
  "done":done
};
}

factory Task.fromMap(Map<dynamic, dynamic>map){
  return Task(id:map["id"] as String,title:map["title"] as String,subject:map["subject"] as String,plannedDay:map["plannedDay"] as int,done:map["done"] as bool);
}}