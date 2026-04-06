import 'package:berita_jakarta/controller/fet_api_controller.dart';
import 'package:flutter/material.dart';

class AddData extends StatefulWidget {
  const AddData({super.key});

  @override
  State<AddData> createState() => _AddDataState();
}

class _AddDataState extends State<AddData> {
  FetchApiController fetchApiController = FetchApiController();

  TextEditingController _nameController = TextEditingController();

  TextEditingController _dataController = TextEditingController();

  TextEditingController _priceController = TextEditingController();

  TextEditingController _yearController = TextEditingController();

  TextEditingController _cpuModelController = TextEditingController();

  TextEditingController _hardDiskSizeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Data')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(labelText: 'Name'),
            ),
            // TextField(
            //   controller: _dataController,
            //   decoration: InputDecoration(labelText: 'Data'),
            // ),
            TextField(
              controller: _priceController,
              decoration: InputDecoration(labelText: 'Price'),
            ),
            TextField(
              controller: _yearController,
              decoration: InputDecoration(labelText: 'Year'),
            ),
            TextField(
              controller: _cpuModelController,
              decoration: InputDecoration(labelText: 'CPU Model'),
            ),
            TextField(
              controller: _hardDiskSizeController,
              decoration: InputDecoration(labelText: 'Hard Disk Size'),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () async {
                await fetchApiController.createData(
                  _nameController.text,
                  _dataController.text,
                  _priceController.text,
                  _yearController.text,
                  _cpuModelController.text,
                  _hardDiskSizeController.text,
                  context,
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Transfer berhasil'),
                    backgroundColor: Colors.green,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    margin: EdgeInsets.all(16),
                    duration: Duration(seconds: 2),
                  ),
                );

                // _nameController.clear();
                // _dataController.clear();
                // _priceController.clear();
                // _yearController.clear();
                // _cpuModelController.clear();
                // _hardDiskSizeController.clear();
              },
              child: Text('Add Data'),
            ),
          ],
        ),
      ),
    );
  }
}
