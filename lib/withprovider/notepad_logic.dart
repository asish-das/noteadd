import 'package:app/withprovider/screen2.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Add extends ChangeNotifier {
  List<Note> sender = [];

  void uploadData({required String title, required String descrption}) {
    sender.add(Note(title: title, text: descrption));
    /* Navigator.push(
      context,
      MaterialPageRoute(builder: (contex) => next()),
    );*/
    notifyListeners();
  }

  void delete(int index) {
    sender.removeAt(index);
    notifyListeners();
  }

  void edit(int index, String title, String text) {
    sender[index] = Note(title: title, text: text);
    notifyListeners();
  }

  
}

class Note {
  String title;
  String text;

  Note({required this.title, required this.text});
}
