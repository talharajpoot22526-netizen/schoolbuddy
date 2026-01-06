import 'dart:io';
import 'package:audioplayers/audioplayers.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Video_widget.dart';
import 'package:flutter_application_1/audioController.dart';
import 'package:flutter_application_1/showfile.dart';
import 'package:flutter_application_1/static_data.dart';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

class ChatScreen extends StatefulWidget {
  String? chatroomId;
  String? username;

  ChatScreen({super.key, required this.chatroomId, required this.username});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  TextEditingController msgController = TextEditingController();
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  // sending message to the friends in chatscreen
  void onsendMessage(String msg, String type, {String? duration = ""}) async {
    print("----------------------------------------");
    print(msg);
    Map<String, dynamic> messages = {
      "sendBy": StaticData.model!.userId,
      "message": msg,
      "type": type,
      "duration": duration,
      "time": FieldValue.serverTimestamp(),
    };

    await firestore
        .collection('chatroom')
        .doc(widget.chatroomId)
        .collection('chats')
        .add(messages);
    msgController.clear();
  }

  // sending image to the friend

  void getImage() async {
    ImagePicker _picker = ImagePicker();
    await _picker.pickImage(source: ImageSource.gallery).then((xFile) {
      if (xFile != null) {
        uploadImage(xFile);
      }
    });
  }

  void uploadImage(XFile pickFile) async {
    var ref = FirebaseStorage.instance
        .ref()
        .child('images')
        .child(pickFile.name);

    var uploadTask = await ref
        .putFile(File(pickFile.path))
        .catchError((error) async {});

    String ImageURL = await uploadTask.ref.getDownloadURL();
    print(ImageURL);
    onsendMessage(ImageURL, "img");
  }

  // Sending video to the friend
  void pickVideo() async {
    ImagePicker picker = ImagePicker();
    XFile? selectedVideo = await picker.pickVideo(source: ImageSource.gallery);
    print(selectedVideo!.path);
    uploadVideoToFirestore(selectedVideo);
    return;
  }

  void uploadVideoToFirestore(XFile pickedImage) async {
    String fileName = DateTime.now().millisecondsSinceEpoch.toString();
    Reference storageReference = FirebaseStorage.instance.ref().child(
      'videos/$fileName',
    );

    UploadTask uploadTask = storageReference.putFile(
      File(pickedImage.path),
      SettableMetadata(contentType: 'video/mp4'),
    );
    TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() {});
    String videoUrl = await taskSnapshot.ref.getDownloadURL();
    print("this is my video  url ------------------------------");
    print(videoUrl);

    onsendMessage(videoUrl, "video");
    print('Video uploaded successfully!');
  }

  // sending document to the friends
  PlatformFile? pickedFile;
  UploadTask? uploadTask;
  Future<void> pickmultiplefile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'pdf', 'doc'],
    );
    if (result != null) {
      print("Selected file: ${result.files.single.name}");
    }
  }
  // sending audio note to the frined

  AudioRecorder audioRecorder = AudioRecorder();
  AudioController audioController = Get.put(AudioController());
  AudioPlayer audioPlayer = AudioPlayer();

  bool isRecording = false;
  String recordFilePath = "";
  String audioURL = "";
  String audioPath = "";

  AudioRecorder audioRecord = AudioRecorder();

  Future<bool> checkpermission() async {
    if (!await Permission.microphone.isGranted) {
      PermissionStatus status = await Permission.microphone.request();
      if (status != PermissionStatus.granted) {
        return false;
      }
    }
    return true;
  }

  int i = 0;
  Future<String> getfilepath() async {
    Directory storageDirectory = await getApplicationDocumentsDirectory();
    String sdPath =
        '${storageDirectory.path}record/${DateTime.now().microsecondsSinceEpoch}';
    var d = Directory(sdPath);
    if (!d.existsSync()) {
      d.createSync(recursive: true);
    }
    return '$sdPath/test_${i++}.mp3';
  }

  bool playing = false;
  Future<void> startRecording() async {
    bool hasPermission = await checkpermission();
    if (hasPermission) {
      recordFilePath = await getfilepath();
      await audioRecord.start(
        RecordConfig(encoder: AudioEncoder.wav),
        path: recordFilePath,
      );
      audioController.isRecording.value = true;
    } else {}
  }

  Future<void> stopRecording(
    String chatroomId,
    String name, {
    String? duration = "",
  }) async {
    try {
      print("STOP RECODING+++++++++++++++++++++++++++++++++++++++++++++++++");
      String? path = await audioRecord.stop();
      audioRecord.stop();
      audioController.end.value = DateTime.now();
      audioController.calcDuration();
      isRecording = false;
      audioPath = path!;

      audioController.isRecording.value = false;
      audioController.isSending.value = true;
      print(audioController.total);
      print("------------------------------");
      await uploadAudio(chatroomId, name);
    } catch (e) {
      print(
        "STOP RECODING+++++++++++++++++++++${e}+++++++++++++++++++++++++++",
      );
    }
  }

  uploadAudio(String chatroomId, String name) async {
    print("upload audoo function call");
    var ref = FirebaseStorage.instance
        .ref()
        .child('audio')
        .child("${DateTime.now().millisecondsSinceEpoch.toString()}");
    UploadTask uploadTask = ref.putFile(
      File(audioPath),
      SettableMetadata(contentType: 'audio/wav'),
    );
    audioController.isSending.value = false;
    try {
      TaskSnapshot snapshot = await uploadTask;
      audioURL = await snapshot.ref.getDownloadURL();
      print(audioURL);
      print("------------------------------");
      print(audioController.total);
      print("------------------------------");
      onsendMessage(audioURL, "audio", duration: audioController.total);
      audioController.isSending.value = false;
    } on FirebaseException catch (e) {
      audioController.isSending.value = false;
    }
  }

  var height, width;
  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
        height: height,
        width: width,
        color: Colors.white,
        child: Column(
          children: [
            Container(
              height: height * 0.07,
              width: width,
              child: Row(
                children: [
                  SizedBox(width: width * 0.02),
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      child: Icon(
                        Icons.arrow_back,
                        color: Colors.black,
                        size: 25,
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.02),
                  Container(
                    height: height * 0.08,
                    width: width * 0.08,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: width * 0.04),
                  Container(
                    child: Text(
                      widget.username!,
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
            Divider(color: Color.fromARGB(255, 189, 186, 186)),

            Container(
              height: height * 0.78,
              width: width,
              child: SizedBox(
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('chatroom')
                      .doc(widget.chatroomId)
                      .collection('chats')
                      .orderBy("time", descending: false)
                      .snapshots(),
                  builder:
                      (
                        BuildContext context,
                        AsyncSnapshot<QuerySnapshot> snapshot,
                      ) {
                        if (snapshot.data != null) {
                          return ListView.builder(
                            itemCount: snapshot.data!.docs.length,
                            itemBuilder: (context, index) {
                              Map<String, dynamic> map =
                                  snapshot.data!.docs[index].data()
                                      as Map<String, dynamic>;
                              return map['type'] == "audio"
                                  ? audio(
                                      size: MediaQuery.of(context).size,
                                      message: map['message'],
                                      isCurrentUser:
                                          map['sendBy'] == widget.username,
                                      index: index,
                                      duration: map['duration'],
                                    )
                                  : messages(
                                      MediaQuery.of(context).size,
                                      map,
                                      context,
                                    );
                            },
                          );
                        } else {
                          return Container();
                        }
                      },
                ),
              ),
            ),
            Divider(color: Color.fromARGB(255, 189, 186, 186)),
            Container(
              height: height * 0.07,
              width: width,
              child: Row(
                children: [
                  SizedBox(width: width * 0.03),
                  InkWell(
                    onTap: () {
                      getImage();
                    },
                    child: Container(
                      height: height * 0.1,
                      width: width * 0.1,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.camera_alt, color: Colors.white),
                    ),
                  ),
                  SizedBox(width: width * 0.03),
                  InkWell(
                    onTap: () {
                      pickVideo();
                    },
                    child: Container(
                      height: height * 0.1,
                      width: width * 0.1,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.video_collection_outlined,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.03),
                  InkWell(
                    onTap: () {
                      pickmultiplefile();
                    },
                    child: Container(
                      height: height * 0.1,
                      width: width * 0.1,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.document_scanner_rounded,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.03),
                  Expanded(
                    child: Container(
                      height: height,
                      width: width,
                      child: TextFormField(
                        cursorColor: Colors.black,
                        decoration: InputDecoration(
                          hintStyle: TextStyle(color: Colors.black),
                          hintText: "Send a message",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          filled: true,
                        ),
                        obscureText: false,
                        controller: msgController,
                        onFieldSubmitted: (value) {
                          onsendMessage(msgController.text, "text");
                        },
                      ),
                    ),
                  ),

                  SizedBox(width: width * 0.03),
                  Container(
                    height: height * 0.1,
                    width: width * 0.1,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black,
                    ),
                    child: GestureDetector(
                      onLongPress: () async {
                        print("start");
                        var audioPlayer = AudioPlayer();
                        await audioPlayer.play(
                          AssetSource("assets_Notification.mp3"),
                        );
                        audioPlayer.onPlayerComplete.listen((a) {
                          audioController.start.value = DateTime.now();
                          startRecording();
                          audioController.isRecording.value = true;
                        });
                      },
                      onLongPressEnd: (v) {
                        stopRecording(widget.chatroomId!, widget.username!);
                      },
                      child: Icon(
                        isRecording ? Icons.stop : Icons.mic,
                        size: 30,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  SizedBox(width: width * 0.02),
                  InkWell(
                    onTap: () {
                      onsendMessage(msgController.text, "text");
                    },
                    child: Container(
                      height: height * 0.1,
                      width: width * 0.1,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(Icons.send, color: Colors.white, size: 25),
                      ),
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

  Widget audio({
    required Size size,
    required String message,
    required bool isCurrentUser,
    required int index,
    required String duration,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: size.width * 0.5,
        alignment: isCurrentUser ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  audioController.onPressedPlayButton(index, message);
                },
                onSecondaryTap: () {
                  audioPlayer.stop();
                  audioController.completedPercentage.value = 0.0;
                },
                child: Obx(
                  () =>
                      (audioController.isRecordPlaying &&
                          audioController.currentId == index)
                      ? Icon(
                          Icons.pause,
                          color: isCurrentUser
                              ? Color.fromARGB(255, 255, 255, 255)
                              : Color.fromARGB(255, 151, 71, 255),
                        )
                      : Icon(
                          Icons.play_arrow,
                          color: isCurrentUser
                              ? Colors.white
                              : Color.fromARGB(255, 151, 71, 255),
                        ),
                ),
              ),
              Obx(
                () => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 0),
                    child: Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        LinearProgressIndicator(
                          minHeight: 5,
                          backgroundColor: Colors.grey,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isCurrentUser
                                ? Colors.white
                                : Color.fromARGB(255, 151, 71, 255),
                          ),
                          value:
                              (audioController.isRecordPlaying &&
                                  audioController.currentId == index)
                              ? audioController.completedPercentage.value
                              : audioController.totalDuration.value.toDouble(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Text(
                duration,
                style: TextStyle(
                  fontSize: 12,
                  color: isCurrentUser
                      ? Colors.white
                      : Color.fromARGB(255, 151, 71, 255),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget messages(Size size, Map<String, dynamic> map, BuildContext context) {
    return Container(
      alignment: map['sendBy'] == StaticData.model!.userId
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
        margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: map['sendBy'] == StaticData.model!.userId
              ? Colors.black
              : Colors.grey,
        ),
        child: map['type'] == "text"
            ? Text(
                map['message'],
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: map['sendBy'] == StaticData.model!.userId
                      ? Colors.white
                      : Colors.black,
                ),
              )
            : map['type'] == "video"
            ? Container(
                height: size.height / 2.63,
                width: size.width / 2,
                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                decoration: BoxDecoration(
                  color: map['sendBy'] == StaticData.model!.userId
                      ? Colors.black
                      : Colors.grey,
                  border: Border.all(width: 2, color: Colors.black),
                ),
                alignment: map["message"] != "" ? null : Alignment.center,
                child: map['message'] != ""
                    ? showvideo(videoURL: map['message'])
                    : CircularProgressIndicator(),
              )
            : map['type'] == "document"
            ? Container(
                height: size.height * 0.1,
                width: size.width,
                alignment: map['sendBy'] == StaticData.model!.userId
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: Container(
                  height: size.height * 0.06,
                  width: size.width / 2,
                  padding: const EdgeInsets.symmetric(
                    vertical: 5,
                    horizontal: 5,
                  ),
                  margin: const EdgeInsets.symmetric(
                    vertical: 5,
                    horizontal: 8,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: map['sendBy'] == StaticData.model!.userId
                        ? Colors.black
                        : Colors.black,
                  ),
                  alignment: map["message"] != "" ? null : Alignment.center,
                  child: map['message'] != ""
                      ? InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    showfile(documenturl: map['message']),
                              ),
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            height: 80,
                            alignment: Alignment.center,
                            child: Text(
                              map['duration'],
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        )
                      : CircularProgressIndicator(color: Colors.black),
                ),
              )
            : map['type'] == "img"
            ? Container(
                height: height * 0.1,
                width: width * 0.2,
                decoration: BoxDecoration(
                  image: DecorationImage(image: NetworkImage(map['message'])),
                ),
              )
            : Container(),
        //   ),
      ),
    );
  }

  bool recoding_now = true;
}
