import 'package:flutter/material.dart';
import 'package:daily_quote/models/Daily.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:math';

class DailyQuote extends StatefulWidget {
  const DailyQuote({super.key});

  @override
  State<DailyQuote> createState() => _DailyQuoteState();
}

class _DailyQuoteState extends State<DailyQuote> {
  late Future<Daily> _dailyQuote;

  void initState() {
    super.initState();
    _dailyQuote = fetchDailyQuote();
  }

  Future<Daily> fetchDailyQuote() async {
    Uri url = Uri.parse('https://69489dd21ee66d04a44fc838.mockapi.io/api/Daily_Quote');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        List<dynamic> listData = jsonDecode(response.body);

        if (listData.isEmpty) {
          throw Exception('Danh sách rỗng');
        }
        var randomIndex = Random().nextInt(listData.length);

        return Daily.fromJson(listData[randomIndex]);

      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Lỗi tải dữ liệu: $e');
    }
  }

  void refreshQuote(){
    setState(() {
      _dailyQuote = fetchDailyQuote();
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyanAccent,
        title: Text("Daily quote",style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        actions: [
          ElevatedButton.icon(
              onPressed: refreshQuote,
              label: Text("refresh"),
              icon: Icon(Icons.refresh),
          )
        ]
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: FutureBuilder<Daily>(
            future: _dailyQuote,
            builder: (context, snapshot){
              if(snapshot.connectionState == ConnectionState.waiting){
                return const CircularProgressIndicator();
              }
              if(snapshot.hasError){
                return const Text("Error: Something went wrong");
              }

              if(snapshot.hasData){
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:[
                    Text(
                      'Daily Quotes : ', style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20),

                    Text(
                      snapshot.data!.text,
                      style: TextStyle(fontSize: 18,fontStyle: FontStyle.italic,color: Colors.black87),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                      snapshot.data!.name,
                      style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),
                    ),
                      ],
                    ),
                    SizedBox(height: 20),

                    Center(
                    child: Image.network(
                      snapshot.data!.image,
                      width: 200,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                    )
                  ],
                );
              }
              return const Text("No data exist");
            }
          )
        ),
      )
      );
  }
}
