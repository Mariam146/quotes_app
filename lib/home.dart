import 'package:flutter/material.dart';
import 'package:random_quotes_app/quotespage.dart';
import 'package:random_quotes_app/utilities.dart';
import 'package:http/http.dart' as http;

import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' as parser;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> categories = ["humor", "truth", "life", "inspirational"];

  List quotes = [];
  List authors = [];

  bool isDataThere = false;
  @override
  void initState() {
    super.initState();
    getquotes();
  }

  getquotes() async {
    String url = "https://quotes.toscrape.com/";
    Uri uri = Uri.parse(url);
    http.Response response = await http.get(uri);
    dom.Document document = parser.parse(response.body);
    final quotesclass = document.getElementsByClassName("quote");
    //for (int i = 0; i < quotesclass.length; i++) {
      //quotes.add(quotesclass[i].getElementsByClassName("text")[0].innerHtml);
    //}
    quotes = quotesclass
    .map((e) => e.getElementsByClassName("text")[0].innerHtml).toList();
    authors = quotesclass
    .map((e) => e.getElementsByClassName("author")[0].innerHtml).toList();
    setState(() {
      isDataThere = true;
    });
    // Fetch quotes based on the category name
    // This is a placeholder for your actual implementation
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(190, 226, 255, 1),
      body: SingleChildScrollView(
        physics: ScrollPhysics(),
        child: Column(
          children: [
            Container(
              alignment: Alignment.center,
              margin: EdgeInsets.only(top: 70),
              child: Text(
                "Quotes App", 
                style: textStyle(22, Colors.black, FontWeight.w700)
                ),
            ),
            GridView.count(crossAxisCount: 2, 
            padding: EdgeInsets.only(left: 16, right: 16, top: 20),
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            children: categories.map(
              (category) {
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Quotespage(category),
                      )
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(33, 150, 243, 1),
                    borderRadius: BorderRadius.circular(20)
                  ),
                  child: Center(
                    child: Text(category.toUpperCase(),
                    style: 
                    textStyle(18, Colors.white, FontWeight.bold)
                    ))
                ),
              );
              }).toList(), 
              ),
              SizedBox(height: 10),
              isDataThere == false
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: quotes.length,
                      itemBuilder: (context, index) {
                        return Container(
                  padding: EdgeInsets.only(left: 16, right: 16, bottom: 16),
                  child: Card(
                    elevation: 10,
                    child: Column(
                      children: [
                    Padding(
                      padding: EdgeInsets.only(top: 16, bottom: 10, left: 8, right: 8),
                      child: Text(
                        quotes[index],
                      style: textStyle(18, Colors.black, FontWeight.w500),
                      textAlign: TextAlign.center,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: 8),
                      child: Text(
                        authors[index],
                        style: textStyle(14, Colors.black, FontWeight.w700),
                      ),
                    ),
                  ],
                  ),
                  ),
                );
              }
            ),
          ],
        )
      )
    );
  }
}
