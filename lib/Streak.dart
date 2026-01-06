import 'package:flutter/material.dart';
import 'package:flutter_application_1/FrndReq.dart';

class Streak extends StatefulWidget {
  const Streak({super.key});

  @override
  State<Streak> createState() => _StreakState();
}

class _StreakState extends State<Streak> {
  var height, width;
  bool _isExpanded = true;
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
              height: height * 0.08,
              width: width,
              child: Row(
                children: [
                  SizedBox(width: width * 0.02),
                  Container(
                    height: height * 0.09,
                    width: width * 0.09,
                    decoration: BoxDecoration(
                      color: Colors.yellow,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: width * 0.06),
                  Container(
                    height: height * 0.1,
                    width: width * 0.1,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color.fromARGB(255, 241, 239, 239),
                    ),
                    child: Icon(
                      Icons.search_sharp,
                      color: Colors.black,
                      size: 30,
                    ),
                  ),
                  SizedBox(width: width * 0.43),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => FrndReq()),
                      );
                    },
                    child: Container(
                      height: height * 0.1,
                      width: width * 0.1,
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 241, 239, 239),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.notification_add,
                        color: Colors.black,
                        size: 30,
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.06),
                  ExpandIcon(
                    isExpanded: _isExpanded,
                    color: Colors.black,
                    expandedColor: Colors.black,
                    onPressed: (bool isExpanded) {
                      setState(() {
                        _isExpanded = !isExpanded;
                      });
                      if (_isExpanded) {}
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.1),
            Container(
              height: height * 0.65,
              width: width,
              child: Column(
                children: [
                  SizedBox(height: height * 0.47),
                  Container(
                    height: height * 0.18,
                    width: width,
                    child: Row(
                      children: [
                        SizedBox(width: width * 0.2),
                        Container(
                          child: Icon(
                            Icons.photo_camera_outlined,
                            color: Colors.black,
                            size: 30,
                          ),
                        ),
                        SizedBox(width: width * 0.1),
                        Container(
                          height: height * 0.15,
                          width: width * 0.63,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              Container(
                                height: height * 0.2,
                                width: width * 0.2,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: 5,
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.2,
                                width: width * 0.2,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: 5,
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.2,
                                width: width * 0.2,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: 5,
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.2,
                                width: width * 0.2,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: 5,
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.2,
                                width: width * 0.2,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: 5,
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.2,
                                width: width * 0.2,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: 5,
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.2,
                                width: width * 0.2,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: 5,
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.2,
                                width: width * 0.2,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: 5,
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.2,
                                width: width * 0.2,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: 5,
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.2,
                                width: width * 0.2,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: 5,
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.2,
                                width: width * 0.2,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: 5,
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.2,
                                width: width * 0.2,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: 5,
                                    color: Colors.blue,
                                  ),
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
            ),
          ],
        ),
      ),
    );
  }
}
