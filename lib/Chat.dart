import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/ChatScreen.dart';
import 'package:flutter_application_1/UserPage.dart';
import 'package:flutter_application_1/model.dart/Frndmodel.dart';
import 'package:flutter_application_1/static_data.dart';

class Chat extends StatefulWidget {
  const Chat({super.key});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  var height, width;
  List<FrndModel> allFriends = [];
  getMyFriends() async {
    print("Get all the Friends");
    allFriends.clear();
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection("Friends")
        .where("userid", isEqualTo: StaticData.model!.userId.toString())
        .get();

    for (var data in snapshot.docs) {
      FrndModel model = FrndModel.fromMap(data.data() as Map<String, dynamic>);

      allFriends.add(model);
    }

    setState(() {});
  }

  @override
  void initState() {
    getMyFriends();
    super.initState();
  }

  String chatRoomId(String user1, String user2) {
    if (user1[0].toLowerCase().codeUnits[0] >
        user2.toLowerCase().codeUnits[0]) {
      return "$user1$user2";
    } else {
      return "$user2$user1";
    }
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
              height: height * 0.1,
              width: width,
              child: Row(
                children: [
                  SizedBox(width: width * 0.02),
                  Container(
                    height: height * 0.1,
                    width: width * 0.1,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 241, 239, 239),
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: width * 0.02),
                  Container(
                    height: height * 0.1,
                    width: width * 0.1,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 241, 239, 239),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.search, color: Colors.black),
                  ),
                  SizedBox(width: width * 0.2),
                  Container(
                    child: Text(
                      "Chat",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.2),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => UserPage()),
                      );
                    },
                    child: Container(
                      height: height * 0.1,
                      width: width * 0.1,
                      decoration: BoxDecoration(
                        color: Colors.yellow,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.person_add_alt, color: Colors.black),
                    ),
                  ),
                  SizedBox(width: width * 0.02),
                  Container(
                    height: height * 0.1,
                    width: width * 0.1,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 241, 239, 239),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.more_horiz_sharp, color: Colors.black),
                  ),
                ],
              ),
            ),
            Container(
              height: height * 0.08,
              width: width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    child: Text(
                      "All",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.02),
                  Container(
                    child: Text(
                      "Unread",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.02),
                  Container(
                    child: Text(
                      "Unreplied",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.02),
                  Container(
                    child: Text(
                      "Streak",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.02),
                  Container(
                    child: Text(
                      "Stories",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Divider(color: Color.fromARGB(255, 187, 185, 185)),
            Expanded(
              child: Container(
                height: height,
                width: width,
                child: ListView.builder(
                  itemCount: allFriends.length,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        String chatId = chatRoomId(
                          StaticData.model!.userId!,
                          allFriends[index].friendid!,
                        );
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChatScreen(
                              chatroomId: chatId,
                              username: allFriends[index].friendName!,
                            ),
                          ),
                        );
                        print(chatId);
                      },
                      child: Container(
                        height: height * 0.12,
                        width: width * 0.4,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                SizedBox(width: width * 0.015),
                                Container(
                                  height: height * 0.1,
                                  width: width * 0.1,
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SizedBox(width: width * 0.02),
                                Container(
                                  height: height * 0.08,
                                  width: width * 0.861,
                                  child: Column(
                                    children: [
                                      Container(
                                        child: Row(
                                          children: [
                                            SizedBox(width: width * 0.02),
                                            Container(
                                              child: Text(
                                                allFriends[index].friendName!,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 20,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        height: height * 0.04,
                                        width: width,

                                        child: Row(
                                          children: [
                                            SizedBox(width: width * 0.02),
                                            Container(
                                              height: height * 0.018,
                                              width: width * 0.03,
                                              decoration: BoxDecoration(
                                                color: Colors.red,
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                            ),
                                            SizedBox(width: width * 0.02),
                                            Container(
                                              child: Text(
                                                "New Snap",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 15,
                                                  color: Colors.red,
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: width * 0.02),
                                            Container(
                                              height: height * 0.012,
                                              width: width * 0.02,
                                              child: Align(
                                                alignment:
                                                    Alignment.bottomCenter,
                                                child: Icon(
                                                  Icons.circle,
                                                  size: 7,
                                                  color: Color.fromARGB(
                                                    255,
                                                    194,
                                                    194,
                                                    194,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: width * 0.02),
                                            Container(
                                              child: Text(
                                                "32m",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 12,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: width * 0.02),
                                            Container(
                                              height: height * 0.012,
                                              width: width * 0.02,
                                              child: Align(
                                                alignment:
                                                    Alignment.bottomCenter,
                                                child: Icon(
                                                  Icons.circle,
                                                  size: 7,
                                                  color: Color.fromARGB(
                                                    255,
                                                    194,
                                                    194,
                                                    194,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: width * 0.02),
                                            Container(
                                              child: Text(
                                                "100",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 15,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: width * 0.04),
                                            Container(
                                              child: Icon(
                                                Icons.mode_night_sharp,
                                                color: Colors.red,
                                              ),
                                            ),
                                            SizedBox(width: width * 0.2),
                                            Container(
                                              child: Icon(
                                                Icons
                                                    .chat_bubble_outline_rounded,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Divider(color: Color.fromARGB(255, 187, 185, 185)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
//  onTap: () {
//                        