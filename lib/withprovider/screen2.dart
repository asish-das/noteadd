import 'package:app/withprovider/notepad_logic.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'upload.dart';

class next extends StatelessWidget {
  const next({super.key});

  @override
  Widget build(BuildContext context) {
    final Provider = context.watch<Add>();
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView.builder(
          itemCount: Provider.sender.length,
          itemBuilder: (context, index) {
            return Card(
              child: ListTile(
                title: Text(
                  Provider.sender[index].title,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                subtitle: Text(Provider.sender[index].text),
                trailing: Row(mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        Provider.delete(index);
                      },
                    ),
                    IconButton(
                      onPressed: () {
                        showEditDialog(context, index);
                        
                      },

                      icon: const Icon(Icons.edit),
                    ),
                    IconButton(onPressed: (){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => datapage()));
                    }, icon: Icon(Icons.arrow_back_ios_new)),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

void showEditDialog(BuildContext context, int index) {
  
    final provider = context.read<Add>();

    final titleController = TextEditingController(
      text: provider.sender[index].title,
    );

    final textController = TextEditingController(
      text: provider.sender[index].text,
    );

    showDialog(
      context: context,

      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Update"),

          content: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              TextField(
                controller: titleController,

                decoration: const InputDecoration(labelText: "Title"),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: textController,

                decoration: const InputDecoration(labelText: "Description"),
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },

              child: const Text("Cancel"),
            ),

            TextButton(
              onPressed: () {
                provider.edit(
                  index,

                  titleController.text.trim(),

                  textController.text.trim(),
                );

                Navigator.pop(dialogContext);
              },

              child: const Text("Update"),
            ),
          ],
        );
      },
    );
    
  }

