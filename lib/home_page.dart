import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final notes = TextEditingController();
  List<String> showNotes = [];

  void addNotes() {
    showNotes.add(notes.text.trim()); 
    notes.clear();
    setState(() {});
  }

  void deletenote(int index) {
    setState(() {
      showNotes.removeAt(index);
    });
  }

  void editSet(int index) {
    final editController = TextEditingController(text: showNotes[index]);

    showDialog(
      context: context,

      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Update"),

          content: TextField(
            controller: editController,

            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),

                borderSide: const BorderSide(color: Colors.green, width: 4),
              ),
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },

              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  showNotes[index] = editController.text.trim();
                });

                Navigator.pop(dialogContext);
              },

              child: const Text("Update"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // notes
            Expanded(
              child: ListView.builder(
                itemCount: showNotes.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: IconButton(
                        onPressed: () {
                          editSet(index);
                        },
                        icon: Icon(Icons.tips_and_updates_sharp),
                      ),
                      title: Text(showNotes[index]),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          deletenote(index);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),

            //textfield
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: notes,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.purple, width: 3),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.blueAccent, width: 5),
                  ),
                  labelText: "notes",
                  suffixIcon: IconButton(
                    onPressed: () {
                      addNotes();
                    },
                    icon: Icon(Icons.send),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
