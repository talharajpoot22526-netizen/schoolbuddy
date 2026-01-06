import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/model.dart/Frndmodel.dart';
import 'package:flutter_application_1/model.dart/reqmodel.dart';
import 'package:flutter_application_1/static_data.dart';
import 'package:uuid/uuid.dart';

class FrndReq extends StatefulWidget {
  const FrndReq({super.key});

  @override
  State<FrndReq> createState() => _NotificaState();
}

class _NotificaState extends State<FrndReq> {
  var height, width;
  // ACCEPT REQUESTS FUNCTION
  void acceptrequest(ReqModel model) async {
    var uid = Uuid();
    String friend1 = uid.v4();
    String friend2 = uid.v4();
    FrndModel model1 = FrndModel(
      friendid: model.reciverId,
      friendName: model.reciverName,
      userid: model.senderId,
      id: friend1,
    );
    await FirebaseFirestore.instance
        .collection("Friends")
        .doc(friend1)
        .set(model1.toMap())
        .then((value) => print("Request Accepted !"));
    FrndModel model2 = FrndModel(
      friendid: model.senderId,
      friendName: model.senderName,
      userid: model.reciverId,
      id: friend2,
    );
    await FirebaseFirestore.instance
        .collection("Friends")
        .doc(friend2)
        .set(model2.toMap())
        .then((value) => print("Request Accepted !"));
    FirebaseFirestore.instance.collection("Requests").doc(model.reqId).delete();
  }

  // DELETE REQUEST FUNCTION
  void deleterequest(ReqModel model) async {
    FirebaseFirestore.instance
        .collection("Requests")
        .doc(model.reqId)
        .delete()
        .then((value) => print("Request Rejected !"));
  }

  // SENDER KI SENDING REQUESTS KA MODEL
  List<ReqModel> allRequests = [];
  void getAllRequests() async {
    print("Get all the Users");
    allRequests.clear();
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection("reqests")
        .where("reciverId", isEqualTo: StaticData.model!.userId.toString())
        .get();

    for (var data in snapshot.docs) {
      ReqModel model = ReqModel.fromMap(data.data() as Map<String, dynamic>);

      allRequests.add(model);
    }

    setState(() {});

    print(allRequests.length);
  }

  @override
  void initState() {
    getAllRequests();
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
                        "Requests",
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
                      "Requests",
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
                itemCount: allRequests.length,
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
                                            allRequests[index].senderName!,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: height * 0.01),
                                    ],
                                  ),
                                ),
                                SizedBox(width: width * 0.01),
                                InkWell(
                                  onTap: () {
                                    acceptrequest(allRequests[index]);
                                    setState(() {
                                      allRequests.removeAt(index);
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
                                        SizedBox(width: width * 0.06),
                                        Container(
                                          child: Text(
                                            "Accept",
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
                                InkWell(
                                  onTap: () {
                                    deleterequest(allRequests[index]);
                                    setState(() {
                                      allRequests.removeAt(index);
                                    });
                                  },
                                  child: Container(
                                    child: Icon(
                                      Icons.delete,
                                      color: Colors.black,
                                    ),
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
