

class ToDoList {
  final int id;
   String text;
   bool isDone;

  ToDoList({
    required this.id,
    required this.text,
    required this.isDone,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'text': text,
        'isDone': isDone,
      };

  factory ToDoList.fromJson(Map<String, dynamic> json) => ToDoList(
        id: json['id'],
        text: json['text'],
        isDone: json['isDone'],
      );
}
