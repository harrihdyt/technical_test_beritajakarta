import 'package:berita_jakarta/controller/fet_api_controller.dart';
import 'package:flutter/material.dart';

class DetailItem extends StatefulWidget {
  String id;

  DetailItem({super.key, required this.id});

  @override
  State<DetailItem> createState() => _DetailItemState();
}

class _DetailItemState extends State<DetailItem> {
  FetchApiController fetchApiController = FetchApiController();

  @override
  void initState() {
    fetchApiController.getDetailData(widget.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail Item')),
      body: FutureBuilder(
        future: fetchApiController.getDetailData(widget.id),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            return Column(
              children: [
                Text(fetchApiController.detailData.name!),
                Text(fetchApiController.detailData.data!.dataPrice.toString()),
                Text(fetchApiController.detailData.data!.year.toString()),
                Text(fetchApiController.detailData.data!.cpuModel.toString()),
                Text(
                  fetchApiController.detailData.data!.hardDiskSize.toString(),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}
