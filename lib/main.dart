import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized(); // 비동기 초기화 전 필수
  await Firebase.initializeApp(               // Firebase 초기화
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    
    MaterialApp(
      home: MyApp(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.amber[500],
      ),
    ),
  );
}

class Student {

  String stdName = '';
  String stdID = '';
  String programID = '';
  double stdGPA = 0.0;

  Student (this.stdName, this.stdID, this.programID, this.stdGPA,);
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  final _studentList = <Student>[];

  String stdName = '';
  String stdID = '';
  String programID = '';
  double stdGPA = 0.0;

  getStudentName(String name) {
    stdName = name;
  }

  getStudentID(String id) {
    stdID = id;
  }

  getStudyProgramID(String pid) {
    programID = pid;
  }

  getStudentCGPA(String result) {
    stdGPA = double.tryParse(result) ?? 0.0;
  }

  void _create(Student student) async {
    setState(() {
      _studentList.add(student);
    });

  await FirebaseFirestore.instance.collection('student').add({
    'name': student.stdName,
    'id': student.stdID,
    'pid': student.programID,
    'gpa': student.stdGPA,
  });

  print("Create: $stdName, $stdID, $programID, $stdGPA");
    
  }

  void _update(Student student) {
    
  }
  
  void _delete(Student student) {
    setState(() {
      _studentList.remove(student);
    });
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('CRUD App (YES!! Firebase)'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(12.0),
          child: Column(
            children: [
              TextFormField(
                style: simpleTextStyle(),
                decoration: textFieldInputDecoration(
                  'Name',
                  Icon(Icons.account_circle_outlined),
                ),
                onChanged: (String name) {
                  setState(() {
                    getStudentName(name);
                  });
                },
              ),
              SizedBox(height: 10.0),
              TextFormField(
                style: simpleTextStyle(),
                decoration: textFieldInputDecoration(
                  'Student ID',
                  Icon(Icons.perm_identity_outlined),
                ),
                onChanged: (String sID) {
                  getStudentID(sID);
                },
              ),
              SizedBox(height: 10.0),
              TextFormField(
                style: simpleTextStyle(),
                decoration: textFieldInputDecoration(
                  'Study Program ID',
                  Icon(Icons.school_outlined),
                ),
                onChanged: (String pID) {
                  getStudyProgramID(pID);
                },
              ),
              SizedBox(height: 10.0),
              TextFormField(
                style: simpleTextStyle(),
                decoration: textFieldInputDecoration(
                  'CGPA',
                  Icon(Icons.confirmation_number_outlined),
                ),
                onChanged: (String gpa) {
                  getStudentCGPA(gpa);
                },
              ),
              SizedBox(height: 15.0),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 15.0),
                        elevation: 8.0,
                        backgroundColor: Colors.grey,
                        shape: raisedButtonBorder(),
                      ),
                      onPressed: () {
                        _create(Student(stdName, stdID, programID, stdGPA));
                      },
                      child: Text('Create',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 15.0),
                        elevation: 8.0,
                        backgroundColor: Colors.grey,
                        shape: raisedButtonBorder(),
                      ),
                      onPressed: () {
                        print("Read: $stdName, $stdID, $programID, $stdGPA");
                      },
                      child: Text('Read',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 15.0),
                        backgroundColor: Colors.grey,
                        elevation: 8.0,
                        shape: raisedButtonBorder(),
                      ),
                      onPressed: () {
                        print("Update: $stdName, $stdID, $programID, $stdGPA");
                        _update(Student(stdName, stdID, programID, stdGPA));
                      },
                      child: Text('Update',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 15.0),
                        elevation: 8.0,
                        backgroundColor: Colors.grey,
                        shape: raisedButtonBorder(),
                      ),
                      onPressed: () {
                        print("Delete: $stdName");
                        _delete(Student(stdName, stdID, programID, stdGPA));
                      },
                      child: Text('Delete',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                    ),
                  ),
                ],
              ),
              Divider(thickness: 1.0, height: 25.0, color: Colors.green),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Name',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Student ID',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Program ID',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'CGPA',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.0),
              // Firebase StreamBuilder 제거됨
              Text(
                '데이터 출력은 콘솔 로그에서 확인하세요.',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
              StreamBuilder(
                stream: FirebaseFirestore.instance.collection('student').snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return CircularProgressIndicator();
                  }
                  final documents = snapshot.data!.docs;
                  // 책에는 final documents = snapshot.data.documents;라고 되어있는데
                  // documents는 deprecated됐고 지금은 docs를 쓴다고 함.

                  return Column(
                    children: documents.map((doc) => _buildItemWidget(doc)).toList(),
                  );
                }
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildItemWidget(DocumentSnapshot doc) {
    final student = Student(doc['name'], doc['id'], doc['pid'], doc['gpa']);
    
    return Row(
      children: [
        Expanded(child: Text(student.stdName)),
        Expanded(child: Text(student.stdID)),
        Expanded(child: Text(student.programID)),
        Expanded(child: Text(student.stdGPA.toString())),
      ],
    );
  }
}

InputDecoration textFieldInputDecoration(String labelText, Icon iconType) {
  return InputDecoration(
    fillColor: Colors.grey.withOpacity(0.1),
    filled: true,
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(20.0)),
      borderSide: BorderSide(color: Colors.blue, width: 2.0),
    ),
    prefixIcon: iconType,
    labelText: labelText,
    labelStyle: TextStyle(fontSize: 16.0),
  );
}

TextStyle simpleTextStyle() {
  return TextStyle(fontSize: 17.0);
}

RoundedRectangleBorder raisedButtonBorder() {
  return RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0));
}

