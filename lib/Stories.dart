import 'package:flutter/material.dart';

class Stories extends StatefulWidget {
  const Stories({super.key});

  @override
  State<Stories> createState() => _StoriesState();
}

class _StoriesState extends State<Stories> {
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
                    width: width * 0.16,
                  ),
                  Container(
                    child: Text(
                      "Stories",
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
            SizedBox(
              height: height * 0.01,
            ),
            Container(
              child: Row(
                children: [
                  SizedBox(
                    width: width * 0.03,
                  ),
                  Container(
                    child: Text(
                      "Friends",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.black),
                    ),
                  ),
                  SizedBox(
                    width: width * 0.01,
                  ),
                  Container(
                    child: Icon(
                      Icons.arrow_forward_ios_sharp,
                      color: Colors.black,
                      size: 15,
                    ),
                  )
                ],
              ),
            ),
            Container(
              height: height * 0.15,
              width: width,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  Container(
                    child: Column(
                      children: [
                        Container(
                          child: Stack(
                            children: [
                              Container(
                                height: height * 0.12,
                                width: width * 0.12,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        width: 2, color: Colors.black)),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 8, top: 57),
                                child: Container(
                                  height: height * 0.03,
                                  width: width * 0.09,
                                  decoration: BoxDecoration(
                                    color: Colors.purple,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Icon(
                                    Icons.person_add_alt_1_outlined,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: height * 0.03,
                          width: width * 0.23,
                          child: Align(
                              alignment: Alignment.bottomCenter,
                              child: Text(
                                "SnapChat",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Colors.black),
                              )),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    child: Column(
                      children: [
                        Container(
                          child: Stack(
                            children: [
                              Container(
                                height: height * 0.12,
                                width: width * 0.12,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        width: 2, color: Colors.black)),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 8, top: 57),
                                child: Container(
                                  height: height * 0.03,
                                  width: width * 0.09,
                                  decoration: BoxDecoration(
                                    color: Colors.purple,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Icon(
                                    Icons.person_add_alt_1_outlined,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: height * 0.03,
                          width: width * 0.23,
                          child: Align(
                              alignment: Alignment.bottomCenter,
                              child: Text(
                                "SnapChat",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Colors.black),
                              )),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    child: Column(
                      children: [
                        Container(
                          child: Stack(
                            children: [
                              Container(
                                height: height * 0.12,
                                width: width * 0.12,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        width: 2, color: Colors.black)),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 8, top: 57),
                                child: Container(
                                  height: height * 0.03,
                                  width: width * 0.09,
                                  decoration: BoxDecoration(
                                    color: Colors.purple,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Icon(
                                    Icons.person_add_alt_1_outlined,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: height * 0.03,
                          width: width * 0.23,
                          child: Align(
                              alignment: Alignment.bottomCenter,
                              child: Text(
                                "SnapChat",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Colors.black),
                              )),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    child: Column(
                      children: [
                        Container(
                          child: Stack(
                            children: [
                              Container(
                                height: height * 0.12,
                                width: width * 0.12,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        width: 2, color: Colors.black)),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 8, top: 57),
                                child: Container(
                                  height: height * 0.03,
                                  width: width * 0.09,
                                  decoration: BoxDecoration(
                                    color: Colors.purple,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Icon(
                                    Icons.person_add_alt_1_outlined,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: height * 0.03,
                          width: width * 0.23,
                          child: Align(
                              alignment: Alignment.bottomCenter,
                              child: Text(
                                "SnapChat",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Colors.black),
                              )),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    child: Column(
                      children: [
                        Container(
                          child: Stack(
                            children: [
                              Container(
                                height: height * 0.12,
                                width: width * 0.12,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        width: 2, color: Colors.black)),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 8, top: 57),
                                child: Container(
                                  height: height * 0.03,
                                  width: width * 0.09,
                                  decoration: BoxDecoration(
                                    color: Colors.purple,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Icon(
                                    Icons.person_add_alt_1_outlined,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: height * 0.03,
                          width: width * 0.23,
                          child: Align(
                              alignment: Alignment.bottomCenter,
                              child: Text(
                                "SnapChat",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Colors.black),
                              )),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    child: Column(
                      children: [
                        Container(
                          child: Stack(
                            children: [
                              Container(
                                height: height * 0.12,
                                width: width * 0.12,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        width: 2, color: Colors.black)),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 8, top: 57),
                                child: Container(
                                  height: height * 0.03,
                                  width: width * 0.09,
                                  decoration: BoxDecoration(
                                    color: Colors.purple,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Icon(
                                    Icons.person_add_alt_1_outlined,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: height * 0.03,
                          width: width * 0.23,
                          child: Align(
                              alignment: Alignment.bottomCenter,
                              child: Text(
                                "SnapChat",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Colors.black),
                              )),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    child: Column(
                      children: [
                        Container(
                          child: Stack(
                            children: [
                              Container(
                                height: height * 0.12,
                                width: width * 0.12,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        width: 2, color: Colors.black)),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 8, top: 57),
                                child: Container(
                                  height: height * 0.03,
                                  width: width * 0.09,
                                  decoration: BoxDecoration(
                                    color: Colors.purple,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Icon(
                                    Icons.person_add_alt_1_outlined,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: height * 0.03,
                          width: width * 0.23,
                          child: Align(
                              alignment: Alignment.bottomCenter,
                              child: Text(
                                "SnapChat",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Colors.black),
                              )),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            Container(
              height: height * 0.04,
              width: width,
              child: Row(
                children: [
                  SizedBox(
                    width: width * 0.03,
                  ),
                  Container(
                    child: Text(
                      "Following",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.black),
                    ),
                  ),
                  SizedBox(
                    width: width * 0.01,
                  ),
                  Container(
                    child: Icon(
                      Icons.arrow_forward_ios_sharp,
                      size: 15,
                      color: Colors.black,
                    ),
                  )
                ],
              ),
            ),
            Container(
                height: height * 0.26,
                width: width,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Container(
                      child: Row(
                        children: [
                          SizedBox(
                            width: width * 0.03,
                          ),
                          Container(
                              height: height * 0.25,
                              width: width * 0.2,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: height * 0.14,
                                  ),
                                  Container(
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: width * 0.01,
                                        ),
                                        Container(
                                          height: height * 0.07,
                                          width: width * 0.08,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  width: 2,
                                                  color: Colors.white)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    height: height * 0.03,
                                    width: width * 0.2,
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: width * 0.015,
                                        ),
                                        Container(
                                          child: Text(
                                            "User_123@",
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white),
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              )),
                        ],
                      ),
                    ),
                    Container(
                      child: Row(
                        children: [
                          SizedBox(
                            width: width * 0.03,
                          ),
                          Container(
                              height: height * 0.25,
                              width: width * 0.2,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: height * 0.14,
                                  ),
                                  Container(
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: width * 0.01,
                                        ),
                                        Container(
                                          height: height * 0.07,
                                          width: width * 0.08,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  width: 2,
                                                  color: Colors.white)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    height: height * 0.03,
                                    width: width * 0.2,
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: width * 0.015,
                                        ),
                                        Container(
                                          child: Text(
                                            "User_123@",
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white),
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              )),
                        ],
                      ),
                    ),
                    Container(
                      child: Row(
                        children: [
                          SizedBox(
                            width: width * 0.03,
                          ),
                          Container(
                              height: height * 0.25,
                              width: width * 0.2,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: height * 0.14,
                                  ),
                                  Container(
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: width * 0.01,
                                        ),
                                        Container(
                                          height: height * 0.07,
                                          width: width * 0.08,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  width: 2,
                                                  color: Colors.white)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    height: height * 0.03,
                                    width: width * 0.2,
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: width * 0.015,
                                        ),
                                        Container(
                                          child: Text(
                                            "User_123@",
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white),
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              )),
                        ],
                      ),
                    ),
                    Container(
                      child: Row(
                        children: [
                          SizedBox(
                            width: width * 0.03,
                          ),
                          Container(
                              height: height * 0.25,
                              width: width * 0.2,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: height * 0.14,
                                  ),
                                  Container(
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: width * 0.01,
                                        ),
                                        Container(
                                          height: height * 0.07,
                                          width: width * 0.08,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  width: 2,
                                                  color: Colors.white)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    height: height * 0.03,
                                    width: width * 0.2,
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: width * 0.015,
                                        ),
                                        Container(
                                          child: Text(
                                            "User_123@",
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white),
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              )),
                        ],
                      ),
                    ),
                    Container(
                      child: Row(
                        children: [
                          SizedBox(
                            width: width * 0.03,
                          ),
                          Container(
                              height: height * 0.25,
                              width: width * 0.2,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: height * 0.14,
                                  ),
                                  Container(
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: width * 0.01,
                                        ),
                                        Container(
                                          height: height * 0.07,
                                          width: width * 0.08,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  width: 2,
                                                  color: Colors.white)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    height: height * 0.03,
                                    width: width * 0.2,
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: width * 0.015,
                                        ),
                                        Container(
                                          child: Text(
                                            "User_123@",
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white),
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              )),
                        ],
                      ),
                    ),
                    Container(
                      child: Row(
                        children: [
                          SizedBox(
                            width: width * 0.03,
                          ),
                          Container(
                              height: height * 0.25,
                              width: width * 0.2,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: height * 0.14,
                                  ),
                                  Container(
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: width * 0.01,
                                        ),
                                        Container(
                                          height: height * 0.07,
                                          width: width * 0.08,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  width: 2,
                                                  color: Colors.white)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    height: height * 0.03,
                                    width: width * 0.2,
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: width * 0.015,
                                        ),
                                        Container(
                                          child: Text(
                                            "User_123@",
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white),
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              )),
                        ],
                      ),
                    ),
                  ],
                )),
            Container(
              height: height * 0.04,
              width: width,
              child: Row(
                children: [
                  SizedBox(
                    width: width * 0.03,
                  ),
                  Container(
                    child: Text(
                      "Discover",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: height * 0.286,
              width: width,
              child: ListView(
                scrollDirection: Axis.vertical,
                children: [
                  Container(
                    child: Row(
                      children: [
                        SizedBox(
                          width: width * 0.03,
                        ),
                        Container(
                          height: height * 0.28,
                          width: width * 0.4,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.black),
                          child: Column(
                            children: [
                              SizedBox(
                                height: height * 0.18,
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: width * 0.02,
                                    ),
                                    Container(
                                      height: height * 0.04,
                                      width: width * 0.3,
                                      decoration: BoxDecoration(),
                                      child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            "Snapchat",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                                color: Colors.white),
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: width * 0.02,
                                    ),
                                    Container(
                                      height: height * 0.05,
                                      width: width * 0.05,
                                      decoration: BoxDecoration(
                                          color: Colors.blue,
                                          shape: BoxShape.circle),
                                      child: Icon(
                                        Icons.star,
                                        color: Colors.white,
                                        size: 14,
                                      ),
                                    ),
                                    SizedBox(
                                      width: width * 0.02,
                                    ),
                                    Container(
                                      child: Text(
                                        "Today",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                            color: Colors.yellow),
                                      ),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          width: width * 0.14,
                        ),
                        Container(
                          height: height * 0.28,
                          width: width * 0.4,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.black),
                          child: Column(
                            children: [
                              SizedBox(
                                height: height * 0.18,
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: width * 0.02,
                                    ),
                                    Container(
                                      height: height * 0.04,
                                      width: width * 0.3,
                                      decoration: BoxDecoration(),
                                      child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            "Snapchat",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                                color: Colors.white),
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: width * 0.02,
                                    ),
                                    Container(
                                      height: height * 0.05,
                                      width: width * 0.05,
                                      decoration: BoxDecoration(
                                          color: Colors.blue,
                                          shape: BoxShape.circle),
                                      child: Icon(
                                        Icons.star,
                                        color: Colors.white,
                                        size: 14,
                                      ),
                                    ),
                                    SizedBox(
                                      width: width * 0.02,
                                    ),
                                    Container(
                                      child: Text(
                                        "Today",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                            color: Colors.yellow),
                                      ),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: height * 0.3,
                    width: width,
                    child: Row(
                      children: [
                        SizedBox(
                          width: width * 0.03,
                        ),
                        Container(
                          height: height * 0.28,
                          width: width * 0.4,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.black),
                          child: Column(
                            children: [
                              SizedBox(
                                height: height * 0.18,
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: width * 0.02,
                                    ),
                                    Container(
                                      height: height * 0.04,
                                      width: width * 0.3,
                                      decoration: BoxDecoration(),
                                      child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            "Snapchat",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                                color: Colors.white),
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: width * 0.02,
                                    ),
                                    Container(
                                      height: height * 0.05,
                                      width: width * 0.05,
                                      decoration: BoxDecoration(
                                          color: Colors.blue,
                                          shape: BoxShape.circle),
                                      child: Icon(
                                        Icons.star,
                                        color: Colors.white,
                                        size: 14,
                                      ),
                                    ),
                                    SizedBox(
                                      width: width * 0.02,
                                    ),
                                    Container(
                                      child: Text(
                                        "Today",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                            color: Colors.yellow),
                                      ),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          width: width * 0.14,
                        ),
                        Container(
                          height: height * 0.28,
                          width: width * 0.4,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.black),
                          child: Column(
                            children: [
                              SizedBox(
                                height: height * 0.18,
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: width * 0.02,
                                    ),
                                    Container(
                                      height: height * 0.04,
                                      width: width * 0.3,
                                      decoration: BoxDecoration(),
                                      child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            "Snapchat",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                                color: Colors.white),
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: width * 0.02,
                                    ),
                                    Container(
                                      height: height * 0.05,
                                      width: width * 0.05,
                                      decoration: BoxDecoration(
                                          color: Colors.blue,
                                          shape: BoxShape.circle),
                                      child: Icon(
                                        Icons.star,
                                        color: Colors.white,
                                        size: 14,
                                      ),
                                    ),
                                    SizedBox(
                                      width: width * 0.02,
                                    ),
                                    Container(
                                      child: Text(
                                        "Today",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                            color: Colors.yellow),
                                      ),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
