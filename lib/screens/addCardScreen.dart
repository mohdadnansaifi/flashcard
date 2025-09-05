// ✅ Dialog function
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/QA_model.dart';
import '../providers/QAprovider.dart';

Future<void> showAddQADialog(BuildContext context,{QA? qa})async {
  final questionController = TextEditingController(text: qa?.question ?? '');
  final answerController = TextEditingController(text: qa?.answer ?? '');


  final isUpdating = qa != null;
  await showDialog(
    context: context,
    builder: (ctx) {
      return AlertDialog(
        backgroundColor: Colors.blue[100],
        title: Text(isUpdating ? "Update Flashcard" : "Add Flashcard"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: questionController,
              decoration: InputDecoration(labelText: "Enter Question"),
            ),
            TextField(
              controller: answerController,
              decoration: InputDecoration(labelText: "Enter Answer"),
            ),
          ],
        ),
        actions: [
          TextButton(
            child: Text("Cancel"),
            onPressed: () => Navigator.of(ctx).pop(),
          ),
          ElevatedButton(
            child: Text(isUpdating ? "Update" : "Add"),
            onPressed: () {
              if (questionController.text.isNotEmpty &&
                  answerController.text.isNotEmpty) {
                final newQA = QA(
                  id: qa?.id,
                  question: questionController.text,
                  answer: answerController.text,
                );

                // ✅ Provider call
               final provider= Provider.of<QAprovider>(context, listen: false);

                if(isUpdating){
                  provider.updateQA(newQA);
                }
                else{
                  provider.addQA(newQA);
                }

                Navigator.of(ctx).pop();
              }
            },
          ),
        ],
      );
    },
  );
}
