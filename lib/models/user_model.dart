

import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel{
static const tabelName = 'user';
  String? uid;
  String? userName;
  String? email;
  String? image;
String? role;
Timestamp? createdAt;

String? phoneNumber;
  List<UserAddress>? address;


  UserModel();

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['uid'] = uid;
    data['userName'] = userName;
    data['userEmail']= email;
    data['role'] = role;
    data['createdAt'] = FieldValue.serverTimestamp();
    data['phoneNumber']= phoneNumber;
    data['image']= image;


    if (address != null) {
      data['address'] = address!.map((e) => e.toJson()).toList();
    }

    return data;
  }
  UserModel.fromJson(Map<String, dynamic> json) {

    uid = json['uid'];
    userName= json['userName'];
    email= json['userEmail'];
    role = json['role'];
    image= json['image'];
    phoneNumber= json['phoneNumber'];

    if (json['address'] != null) {
      address = <UserAddress>[];
      json['address'].forEach((e) {
        address!.add(UserAddress.fromJson(e));
      });
    }
  }


  }




class UserAddress {
  String? id;
  String? title;
  String? area;
  String? block;
  String? streetName;
  String? avenue;
  String? houseBuilding;
  String? floor;
  String? apartmentFlat;
  String? extraDescription;
  String? phoneNumber;

  UserAddress();


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
      data['title'] = title;
    data['id'] = id;
      data['area'] = area;
    data['block']= block;
    data['streetName']= streetName;
    data['avenue']= avenue;
      data['houseBuilding']=  houseBuilding;
    data['floor']= floor;
    data['apartmentFlat']= apartmentFlat;
    data['extraDescription']= extraDescription;
    data['phoneNumber']= phoneNumber;
  return data;
  }

   UserAddress.fromJson(Map<String, dynamic> json) {
     id = json['id'];
      title = json['title'];
      area= json['area'];
      block= json['block'];
      streetName= json['streetName'];
      avenue= json['avenue'];
      houseBuilding= json['houseBuilding'];
      floor= json['floor'];
      apartmentFlat= json['apartmentFlat'];
      extraDescription= json['extraDescription'];
      phoneNumber= json['phoneNumber'];

  }
}