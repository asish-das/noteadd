import 'package:app/withprovider/notepad_logic.dart';
import 'package:app/withprovider/screen2.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class datapage extends StatefulWidget {
  const datapage({super.key});

  @override
  State<datapage> createState() => _datapageState();
}

class _datapageState extends State<datapage> {
  @override
  final textController = TextEditingController();
  final titleController = TextEditingController();
  List<Note> sender = [];

  /*void uploadData() {
    sender.add(
      Note(
        title: titleController.text.trim(),
        text: textController.text.trim(),
      ),
    );
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => next(sender: sender)),
    );
  }*/

  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Container(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: TextField(
                    controller: titleController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      labelText: 'TITLE ',
                      labelStyle: TextStyle(
                        fontSize: 10,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: TextField(
                    controller: textController,
                    maxLines: 5,
                    decoration: InputDecoration(
                      labelText: "Text Note",
                      hintText: "Enter your note...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),

                TextButton(
                  onPressed: () {
                    context.read<Add>().uploadData(
                      title: titleController.text.trim(),
                      descrption: textController.text.trim(),
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => next()),
                    );
                  },
                  child: Icon(Icons.upload_sharp, color: Colors.blue, size: 30),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Note {
  String title;
  String text;

  Note({required this.title, required this.text});
}
