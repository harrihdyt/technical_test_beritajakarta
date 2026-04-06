import 'dart:convert';

import 'package:berita_jakarta/model/item_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class FetchApiController {
  List<ItemModel> listData = [];
  ItemModel detailData = ItemModel();

  String error = '';

  Future<void> getListData() async {
    var url = Uri.parse('https://api.restful-api.dev/objects');
    var response = await http.get(
      url,
      // headers: {'x-api-key': '9082b4b1-8301-402e-b6ea-203284fcc094'},
    );
    try {
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        for (var item in data) {
          listData.add(ItemModel.fromJson(item));
        }
      } else {
        print(response.body);
        error = response.body;
        throw Exception();
      }
    } catch (e, stackTrace) {
      print(e);
      print(stackTrace);
    }
  }

  Future<void> getDetailData(String id) async {
    var url = Uri.parse('https://api.restful-api.dev/objects/$id');
    var response = await http.get(
      url,
      // headers: {'x-api-key': '9082b4b1-8301-402e-b6ea-203284fcc094'},
    );
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      detailData = ItemModel.fromJson(data);
    } else {
      throw Exception();
    }
  }

  Future<void> createData(
    String name,
    String data,
    String price,
    String year,
    String cpuModel,
    String hardDiskSize,
    BuildContext Context,
  ) async {
    var url = Uri.parse('https://api.restful-api.dev/objects');
    var response = await http.post(
      url,
      // headers: {
      //   'x-api-key': '9082b4b1-8301-402e-b6ea-203284fcc094',
      //   'Content-Type': 'application/json',
      // },
      body: jsonEncode({
        'name': name,
        'data': {
          "year": int.parse(year),
          "price": double.parse(price),
          "CPU model": cpuModel,
          "Hard disk size": hardDiskSize,
        },
      }),
    );
    try {
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        detailData = ItemModel.fromJson(data);
      } else {
        print(response.body);
        throw Exception();
      }
    } catch (e, stackTrace) {
      print(e);
      print(stackTrace);
    }
  }
}
