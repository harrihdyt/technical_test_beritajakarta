import 'package:berita_jakarta/controller/fet_api_controller.dart';
import 'package:berita_jakarta/pages/add_data.dart';
import 'package:berita_jakarta/pages/detail_item.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  FetchApiController fetchApiController = FetchApiController();

  @override
  void initState() {
    fetchApiController.getListData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddData()),
          );
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(title: Text('Menampilkan List')),
      body: FutureBuilder(
        future: fetchApiController.getListData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            return RefreshIndicator(
              onRefresh: () => fetchApiController.getListData(),
              child: ListView.builder(
                itemCount: fetchApiController.listData.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(fetchApiController.listData[index].name!),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailItem(
                            id: fetchApiController.listData[index].id!,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            );
          }
        },
      ),
    );
  }
}
