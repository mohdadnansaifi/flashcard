
import 'package:flutter/cupertino.dart';
import '../Data/DBhelper.dart';
import '../models/QA_model.dart';

class QAprovider with ChangeNotifier{
   List <QA> _qa=[];

   List <QA> get qa=>_qa;

   Future<void> fetchQA() async{
     final data= await DBhelper.instance.getAllQA();
     _qa=data;
     notifyListeners();
   }

   Future<void> addQA(QA qa)async{
     await DBhelper.instance.insertQA(qa);
     fetchQA();
   }


   Future<void> updateQA(QA qa)async{
     await DBhelper.instance.updateQA(qa);
     fetchQA();
   }


   Future<void> deleteQA(int id)async{
     await DBhelper.instance.deleteQA(id);
     fetchQA();
   }
}