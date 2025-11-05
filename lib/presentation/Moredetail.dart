import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MyBrowser extends StatefulWidget {
  final String link;

  const MyBrowser({super.key, required this.link}); // 👈 правильный конструктор

  @override
  State<MyBrowser> createState() => _MyBrowserState();
}

class _MyBrowserState extends State<MyBrowser> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(widget.link)); // 👈 доступ через widget.link
  }

  @override
  Widget build(BuildContext context) {
    return (
      SafeArea(child:Scaffold(
        body:  WebViewWidget(controller: _controller),
        appBar: AppBar(
            title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                    SizedBox(
                        
                    ) ,

                    SizedBox(
                        child: Row(
                            children: [
                                GestureDetector(
                                    child: Icon(Icons.share_outlined) ,
                                    onTap: () => {},
                                )
                                ,
                                GestureDetector(
                                    child:  Icon(Icons.more_vert_rounded),
                                    onTap: () => {},
                                )
                               
                            ],
                        ),
                    )

                ],
            ),
        )  ,
      
      )
      ) 
      
    );
  }
}
