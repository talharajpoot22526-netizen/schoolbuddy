// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class FrndModel {
  String? friendName;
  String? friendid;
  String? userid;
  String? id;
  FrndModel({this.friendName, this.friendid, this.userid, this.id});

  FrndModel copyWith({
    String? friendName,
    String? friendid,
    String? userid,
    String? id,
  }) {
    return FrndModel(
      friendName: friendName ?? this.friendName,
      friendid: friendid ?? this.friendid,
      userid: userid ?? this.userid,
      id: id ?? this.id,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'friendName': friendName,
      'friendid': friendid,
      'userid': userid,
      'id': id,
    };
  }

  factory FrndModel.fromMap(Map<String, dynamic> map) {
    return FrndModel(
      friendName: map['friendName'] != null
          ? map['friendName'] as String
          : null,
      friendid: map['friendid'] != null ? map['friendid'] as String : null,
      userid: map['userid'] != null ? map['userid'] as String : null,
      id: map['id'] != null ? map['id'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory FrndModel.fromJson(String source) =>
      FrndModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'FrndModel(friendName: $friendName, friendid: $friendid, userid: $userid, id: $id)';
  }

  @override
  bool operator ==(covariant FrndModel other) {
    if (identical(this, other)) return true;

    return other.friendName == friendName &&
        other.friendid == friendid &&
        other.userid == userid &&
        other.id == id;
  }

  @override
  int get hashCode {
    return friendName.hashCode ^
        friendid.hashCode ^
        userid.hashCode ^
        id.hashCode;
  }
}
