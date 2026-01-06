import 'package:flutter/material.dart';

class showimage extends StatelessWidget {
  String? ImageURL;
  showimage({required this.ImageURL, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
          height: size.height,
          width: size.width,
          color: Colors.black,
          child: Column(
            children: [
              SizedBox(
                height: size.height / 20,
              ),
              Row(
                children: [
                  SizedBox(
                    width: size.width / 20,
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      child: Icon(
                        Icons.west,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: size.height / 4,
              ),
              Container(
                child: Image.network(ImageURL!),
              )
            ],
          )),
    );
  }
}
