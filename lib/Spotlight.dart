import 'package:flutter/material.dart';

class Spotlight extends StatefulWidget {
  const Spotlight({super.key});

  @override
  State<Spotlight> createState() => _SpotlightState();
}

class _SpotlightState extends State<Spotlight> {
  var height, width;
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
                  SizedBox(
                    width: width * 0.02,
                  ),
                  Container(
                    height: height * 0.1,
                    width: width * 0.1,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle, color: Colors.green),
                  ),
                  SizedBox(
                    width: width * 0.04,
                  ),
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
                    ),
                  ),
                  SizedBox(
                    width: width * 0.12,
                  ),
                  Container(
                    child: Text(
                      "Spotlight",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                          color: Colors.black),
                    ),
                  ),
                  SizedBox(
                    width: width * 0.12,
                  ),
                  Container(
                    height: height * 0.1,
                    width: width * 0.1,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color.fromARGB(255, 241, 239, 239),
                    ),
                    child: Icon(
                      Icons.person_add_alt,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(
                    width: width * 0.04,
                  ),
                  Container(
                    height: height * 0.1,
                    width: width * 0.1,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color.fromARGB(255, 241, 239, 239),
                    ),
                    child: Icon(
                      Icons.add,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.32),
            Container(
              height: height * 0.4,
              width: width,
              child: Row(
                children: [
                  SizedBox(
                    width: width * 0.86,
                  ),
                  Container(
                    height: height * 0.4,
                    width: width * 0.1,
                    child: Column(
                      children: [
                        Container(
                          height: height * 0.1,
                          width: width * 0.1,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                width: 3,
                                color: Colors.blue,
                              )),
                        ),
                        SizedBox(
                          height: height * 0.04,
                        ),
                        Container(
                          child: Icon(
                            Icons.favorite_outline_outlined,
                            color: Colors.black,
                            size: 45,
                          ),
                        ),
                        SizedBox(
                          height: height * 0.04,
                        ),
                        Container(
                          child: Icon(
                            Icons.reply,
                            color: Colors.black,
                            size: 45,
                          ),
                        ),
                        SizedBox(
                          height: height * 0.05,
                        ),
                        Container(
                          child: Icon(
                            Icons.more_horiz_sharp,
                            color: Colors.black,
                            size: 45,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            Container(
              height: height * 0.1,
              width: width,
              child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    " SnapChat",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                        color: Colors.black),
                  )),
            )
          ],
        ),
      ),
    );
  }
}
