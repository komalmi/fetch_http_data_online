import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final String url = "https://randomuser.me/api/?results=20";
  List data =[];

  @override

  void initState() {
    this.getJSONData();
    super.initState();
  }

  //we use future beacuse when we hit server it took some time to get the response that time is future and we use async
  //because the function is rull till we didn't get the response and await means we need to wait till response .

  Future<String>  getJSONData() async{
    final response = await http.get(
      //encode JSON data
        Uri.parse(url),
       //accept only JSON data
      headers: {"Accept" : "application/json"}
    );
    setState(() {
      var convertJsonData = jsonDecode(response.body);
       data = convertJsonData["results"];
    });

    return "Success";
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: const Text("Retrieve JSON through HTTP GET"),),
      body: ListView.builder(
        itemCount: data.length,
          itemBuilder: (context , index){
            return   Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding:  const EdgeInsets.all(15),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.black,  // border color
                          width: 0.5,           // border width
                        ),
                      ),
                    ),
                    child: Text(data[index]["name"]["first"]),
                  ),
                ],
              );

          }
      ),
    );
  }


}
