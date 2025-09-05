import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/QAprovider.dart';

Future<void>showDeleteDialog(BuildContext context,{required int id})async{
  await showDialog(context: context,
      builder:(ctx){
    return AlertDialog(
      backgroundColor: Colors.blue[100],
      title: Text("Delete Flashcard"),
      content: Text("Are you sure you want to delete this flashcard"),
      actions: [
        TextButton(onPressed: (){
          Navigator.of(ctx).pop();
        }, child: Text("Cancel")),
        ElevatedButton(onPressed: (){
          Provider.of<QAprovider>(context,listen: false).deleteQA(id);
          Navigator.of(ctx).pop();
        }, child: Text("Delete")),
      ],
    );
      });
}