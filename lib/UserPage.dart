import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/model.dart/reqmodel.dart';
import 'package:flutter_application_1/model.dart/usermodel.dart';
import 'package:flutter_application_1/static_data.dart';

import 'package:uuid/uuid.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  var height, width;
  List<UserModel> allUsers = [];
  getAllUsers() async {
    allUsers.clear();
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection("users")
        .where("userId", isNotEqualTo: StaticData.model!.userId)
        .get();
    for (var data in snapshot.docs) {
      UserModel model = UserModel.fromMap(data.data() as Map<String, dynamic>);
      setState(() {
        allUsers.add(model);
      });
    }
  }

  @override
  void initState() {
    getAllUsers();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
        height: height,
        width: width,
        child: Column(
          children: [
            Container(
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      child: Icon(
                        Icons.arrow_back,
                        color: Colors.black,
                        size: 20,
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.33),
                  Container(
                    height: height * 0.06,
                    width: width * 0.5,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Add Friends",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    child: Icon(
                      Icons.more_horiz_sharp,
                      color: Colors.black,
                      size: 40,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: height * 0.05,
              width: width * 0.9,
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 221, 221, 221),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  SizedBox(width: width * 0.03),
                  Container(
                    child: Icon(Icons.search_sharp, color: Colors.black),
                  ),
                  SizedBox(width: width * 0.03),
                  Container(
                    child: Text(
                      "Search",
                      style: TextStyle(fontSize: 18, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.02),
            Container(
              height: height * 0.045,
              width: width,
              child: Row(
                children: [
                  SizedBox(width: width * 0.05),
                  Container(
                    child: Text(
                      "Find Friends",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: height * 0.825,
              width: width,
              child: ListView.builder(
                itemCount: allUsers.length,
                itemBuilder: (context, index) {
                  return Container(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: height * 0.1,
                            width: width * 0.9,
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 221, 221, 221),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                SizedBox(width: width * 0.02),
                                Container(
                                  height: height * 0.1,
                                  width: width * 0.1,
                                  decoration: BoxDecoration(
                                    color: Colors.black,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SizedBox(width: width * 0.01),
                                Container(
                                  height: height * 0.06,
                                  width: width * 0.43,
                                  child: Column(
                                    children: [
                                      Container(
                                        child: Align(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            allUsers[index].name!,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: height * 0.01),
                                      Container(
                                        child: Align(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            allUsers[index].email!,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: width * 0.01),
                                InkWell(
                                  onTap: () {
                                    var uid = Uuid();
                                    String reqId = uid.v4();
                                    ReqModel model = ReqModel(
                                      reciverId: allUsers[index].userId,
                                      reciverName: allUsers[index].name,
                                      reqId: reqId,
                                      senderId: StaticData.model!.userId,
                                      senderName: StaticData.model!.name,
                                    );
                                    FirebaseFirestore.instance
                                        .collection("reqests")
                                        .doc(reqId)
                                        .set(model.toMap())
                                        .then(
                                          (value) => print(
                                            "----------Request Send Successfully",
                                          ),
                                        );
                                    setState(() {
                                      allUsers.removeAt(index);
                                    });
                                  },
                                  child: Container(
                                    height: height * 0.04,
                                    width: width * 0.24,
                                    decoration: BoxDecoration(
                                      color: Colors.yellow,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      children: [
                                        SizedBox(width: width * 0.05),
                                        Container(
                                          child: Icon(
                                            Icons.person_add,
                                            color: Colors.black,
                                            size: 18,
                                          ),
                                        ),
                                        SizedBox(width: width * 0.01),
                                        Container(
                                          child: Text(
                                            "Add",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(width: width * 0.015),
                                Container(
                                  child: Icon(
                                    Icons.delete,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
