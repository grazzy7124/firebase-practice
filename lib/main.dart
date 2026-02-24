import 'package:flutter/material.dart';

void main() {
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

  Student(this.stdName, this.stdID, this.programID, this.stdGPA);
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

  void _create(Student student) {}

  void _update(Student student) {}

  void _delete(Student student) {}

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
                      child: Text(
                        'Create',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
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
                      child: Text(
                        'Read',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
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
                      child: Text(
                        'Update',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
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
                      child: Text(
                        'Delete',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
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
              Text(
                '데이터 출력은 콘솔 로그에서 확인하세요.',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

InputDecoration textFieldInputDecoration(String labelText, Icon iconType) {
  return InputDecoration(
    fillColor: Colors.grey.withOpacity(0.1),
    filled: true,
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(20.0)),
      borderSide: BorderSide(color: const Color.fromARGB(255, 176, 154, 216), width: 2.0),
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