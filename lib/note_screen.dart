import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hivenoteapp/main.dart';

import 'package:hivenoteapp/note_model.dart';
class Notescreen extends StatefulWidget {
  const Notescreen({super.key});

  @override
  State<Notescreen> createState() => _NotescreenState();
}

class _NotescreenState extends State<Notescreen> {
  final _titleController=TextEditingController();
  final _contentController=TextEditingController();
   final Box<Note> noteBox = Hive.box<Note>('noteBox');
  

  void addNote(){
      if (_titleController.text.isEmpty || _contentController.text.isEmpty) return;
  final newNote =Note(
  title: _titleController.text, 
  content: _contentController.text);
  noteBox.add(newNote);
  _titleController.clear();
  _contentController.clear();
  
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Havi Note"),),
      body: ValueListenableBuilder(
        valueListenable: noteBox.listenable(),
       builder: (context, Box<Note> box, _) 
      {
if (box.isEmpty){
  return const Center(child:  Text( "   "));
}
return ListView.builder(
  itemCount: box.length,
  itemBuilder:(context ,intex){
    final Note = box.getAt(intex);
    return Card(
      margin: const EdgeInsets.all(8),
    child: ListTile(
      title: Text(Note!.title),
      subtitle: Text(Note.content),
      trailing: IconButton(
      
      icon: Icon(Icons.delete,color: Colors.red,),
        onPressed: () => box.deleteAt(intex), 
        ),
    ),
    );

  } );
      }),

      floatingActionButton: FloatingActionButton( 
        onPressed: () => showDialog(
          context:context,
          builder: (context) => AlertDialog(
            title: const Text(" "),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _titleController,
                  decoration: InputDecoration(labelText: "Title"),
                ),
                  TextField(
                  controller: _contentController,
                  decoration: InputDecoration(labelText: "content"),
                ),
              ],
            ),

           actions: [
            TextButton(onPressed: (){
              addNote();
              Navigator.pop(context);
            }, child: Text('add'))
           ], 
          ) ),
          child: const Icon(Icons.add),
      ),
    );
  }
}