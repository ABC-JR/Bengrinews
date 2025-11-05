import 'package:bengrinews/model/domain/sources.dart';

import 'package:bengrinews/presentation/Moredetail.dart';
import 'package:flutter/material.dart';

class Seeallscreen extends StatefulWidget {
  List<Sources>? resultlist;

  Seeallscreen({super.key, required this.resultlist});
  @override
  State<Seeallscreen> createState() =>
      _SeeallscreenState(resultlist: resultlist);
}

class _SeeallscreenState extends State<Seeallscreen> {
  List<Sources>? resultlist;
  _SeeallscreenState({required this.resultlist});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Title(color: Colors.black, child: Row(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox()
             , 
          Text("Trending") ,
          Icon(Icons.more_vert_rounded)
        ],)),
      ),
      body: ListView.builder(
        itemCount: resultlist?.length,
        itemBuilder: (BuildContext context, int index) {
          return SeeAll(context, resultlist?[index]);
        },
      ),
    );
  }

  GestureDetector SeeAll(BuildContext context, articles) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MyBrowser(link: articles.url),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10) ,
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              articles.urlToImage ?? "",
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            articles.author ?? "Unknown Author",
            style: const TextStyle(fontWeight: FontWeight.w400),
          ),
          const SizedBox(height: 4),
          Text(articles.title ?? "", style: const TextStyle(fontSize: 15)),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                children: [
                  const Icon(Icons.newspaper, size: 18),
                  const SizedBox(width: 5),
                  Text(
                    articles.source.name ?? "",
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),

                  // const SizedBox(width: 20),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.access_time_rounded, size: 16),
                  const SizedBox(width: 4),

                  Text(
                    Convering(articles.publishedAt),
                    style: const TextStyle(fontWeight: FontWeight.w400),
                  ),
                ],
              ),

              // const SizedBox(width: 10),
              Icon(Icons.more_horiz_rounded),
            ],
          ),
          SizedBox(height: 10) 
        ],
      ),
    );
  }

  String Convering(String publishedAt) {
    DateTime givenTime = DateTime.parse(publishedAt);
    DateTime now = DateTime.now().toUtc();
    Duration difference = now.difference(givenTime);

    if (difference.inDays >= 1) {
      return "${difference.inDays} days ago";
    } else if (difference.inHours >= 1) {
      return "${difference.inHours} hours ago";
    } else if (difference.inMinutes >= 1) {
      return "${difference.inMinutes} minutes ago";
    } else {
      return "${difference.inSeconds} sec ago";
    }
  }
}
