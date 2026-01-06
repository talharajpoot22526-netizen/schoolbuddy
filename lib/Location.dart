import 'package:flutter/material.dart';
import 'package:flutter_application_1/Profile.dart';

class Location extends StatefulWidget {
  const Location({super.key});

  @override
  State<Location> createState() => _LocationState();
}

class _LocationState extends State<Location> {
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
              height: height * 0.08,
              width: width,
              child: Row(
                children: [
                  SizedBox(width: width * 0.03),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Profile()),
                      );
                    },
                    child: Container(
                      height: height * 0.1,
                      width: width * 0.1,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.16),
                  Container(
                    height: height * 0.06,
                    width: width * 0.4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Color.fromARGB(255, 241, 239, 239),
                    ),
                    child: Center(
                      child: Text(
                        "Earth",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.17),
                  Container(
                    height: height * 0.1,
                    width: width * 0.1,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 241, 239, 239),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.settings, size: 25, color: Colors.black),
                  ),
                ],
              ),
            ),
            Container(
              height: height * 0.15,
              width: width,
              child: Row(
                children: [
                  SizedBox(width: width * 0.865),
                  Container(
                    height: height * 0.12,
                    width: width * 0.1,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Color.fromARGB(255, 241, 239, 239),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          child: Icon(
                            Icons.public,
                            color: Colors.blue,
                            size: 30,
                          ),
                        ),
                        Container(
                          child: Icon(
                            Icons.label_important_outline_sharp,
                            color: Colors.black,
                            size: 30,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.545),
            Container(
              height: height * 0.15,
              width: width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    height: height * 0.08,
                    width: width,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        Container(
                          child: Container(
                            child: Row(
                              children: [
                                SizedBox(width: width * 0.03),
                                Container(
                                  height: height * 0.1,
                                  width: width * 0.1,
                                  decoration: BoxDecoration(
                                    color: Color.fromARGB(255, 241, 239, 239),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.search,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(width: width * 0.03),
                                Container(
                                  height: height * 0.1,
                                  width: width * 0.1,
                                  decoration: BoxDecoration(
                                    color: Color.fromARGB(255, 241, 239, 239),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.person,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(width: width * 0.03),
                                Container(
                                  height: height * 0.1,
                                  width: width * 0.1,
                                  decoration: BoxDecoration(
                                    color: Color.fromARGB(255, 241, 239, 239),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.person,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(width: width * 0.03),
                                Container(
                                  height: height * 0.1,
                                  width: width * 0.1,
                                  decoration: BoxDecoration(
                                    color: Color.fromARGB(255, 241, 239, 239),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.person,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(width: width * 0.03),
                                Container(
                                  height: height * 0.06,
                                  width: width * 0.4,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: Color.fromARGB(255, 241, 239, 239),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Container(
                                        child: Icon(
                                          Icons.person_add_alt,
                                          color: Colors.black,
                                          size: 30,
                                        ),
                                      ),
                                      Container(
                                        child: Text(
                                          "Add Friend",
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
                                SizedBox(width: width * 0.03),
                                Container(
                                  height: height * 0.06,
                                  width: width * 0.25,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: Colors.purple,
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Live Location",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: height * 0.07,
                    width: width,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        Container(
                          child: Row(
                            children: [
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.03,
                                width: width * 0.28,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Color.fromARGB(255, 241, 239, 239),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Container(
                                      child: Icon(
                                        Icons.image_outlined,
                                        color: Colors.black,
                                        size: 18,
                                      ),
                                    ),
                                    Container(
                                      child: Text(
                                        "Memories",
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
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.03,
                                width: width * 0.28,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Color.fromARGB(255, 241, 239, 239),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Container(
                                      child: Icon(
                                        Icons.timer_outlined,
                                        color: Colors.black,
                                        size: 18,
                                      ),
                                    ),
                                    Container(
                                      child: Text(
                                        "Visited",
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
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.03,
                                width: width * 0.28,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Color.fromARGB(255, 241, 239, 239),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Container(
                                      child: Icon(
                                        Icons.graphic_eq_outlined,
                                        color: Colors.black,
                                        size: 18,
                                      ),
                                    ),
                                    Container(
                                      child: Text(
                                        "Popular",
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
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.03,
                                width: width * 0.28,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Color.fromARGB(255, 241, 239, 239),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Container(
                                      child: Icon(
                                        Icons.favorite_outline,
                                        color: Colors.black,
                                        size: 18,
                                      ),
                                    ),
                                    Container(
                                      child: Text(
                                        "Favourite",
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
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.03,
                                width: width * 0.28,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Color.fromARGB(255, 241, 239, 239),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Container(
                                      child: Icon(
                                        Icons.terrain_outlined,
                                        color: Colors.black,
                                        size: 18,
                                      ),
                                    ),
                                    Container(
                                      child: Text(
                                        "Cafes",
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
                              SizedBox(width: width * 0.02),
                              Container(
                                height: height * 0.03,
                                width: width * 0.28,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Color.fromARGB(255, 241, 239, 239),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Container(
                                      child: Icon(
                                        Icons.shopify_outlined,
                                        color: Colors.black,
                                        size: 18,
                                      ),
                                    ),
                                    Container(
                                      child: Text(
                                        "Shops",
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
