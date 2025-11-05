import 'package:bengrinews/model/domain/bycategory.dart';
import 'package:bengrinews/model/domain/sources.dart';
import 'package:bengrinews/model/repository/repository.dart';
import 'package:bengrinews/presentation/Moredetail.dart';
import 'package:bengrinews/presentation/Seeall.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Sources>? articles;
  List<Bycategory>? gettingbycategory;
  List<Sources>? gettingbycategoryandus;
  final ScrollController _scrollController = ScrollController();

  String whichisclicked = "business";

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    var result = await Repository().gettingTopHeadliners();
    var listofnews = await Repository().gettingByCategoty(whichisclicked);
    var listofnewsus = await Repository().gettingByCategotyandus(
      whichisclicked,
    );

    setState(() {
      articles = result;
      gettingbycategory = listofnews;
      gettingbycategoryandus = listofnewsus;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset("lib/images/Vector.png", height: 30),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomePage()),
                );
              },
              child: const Icon(Icons.notifications_none_outlined),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔍 Поиск
              TextField(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Searching...",
                  hintText: "Trump again",
                  suffixIcon: Icon(Icons.filter_list),
                  prefixIcon: Icon(Icons.search),
                ),
                onSubmitted: (value) => debugPrint(value),
              ),
              const SizedBox(height: 10),

              // 📰 Trending section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Trending",
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),

                  GestureDetector(
                    child: Text(
                      "See all",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            Seeallscreen(resultlist: articles),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              if (articles == null)
                const Center(child: CircularProgressIndicator())
              else
                SeeAll(context, articles![0]),
              const SizedBox(height: 20),

              // 🧩 Latest section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Latest",
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                  GestureDetector(
                    child: Text(
                      "See all",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),

                    onTap: () {
                      _scrollController.animateTo(
                        _scrollController.offset + 300, // сколько пикселей вниз
                        duration: Duration(milliseconds: 500), // плавность
                        curve: Curves.easeInOut, // кривая анимации
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Категории
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _buildCategory("business"),
                    _buildCategory("entertainment"),
                    _buildCategory("general"),
                    _buildCategory("health"),
                    _buildCategory("science"),
                    _buildCategory("sports"),
                    _buildCategory("technology"),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Новости по категории
              if (gettingbycategoryandus == null)
                const Center(child: CircularProgressIndicator())
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: gettingbycategoryandus!.length,
                  itemBuilder: (context, index) {
                    var item = gettingbycategoryandus![index];
                    return GestureDetector(
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Image.network(
                              item.urlToImage != null
                                  ? item.urlToImage
                                  : "https://www.adobe.com/acrobat/hub/media_173d13651460eb7e12c0ef4cf8410e0960a20f0ee.jpg?width=750&format=jpg&optimize=medium",
                              height: 100,
                              width: 100,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text("US"),
                                  Text(
                                    item.title ?? "No title",
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 15),
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Expanded(
                                        // 👈 allows it to take only available space
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.newspaper,
                                              size: 18,
                                            ),
                                            const SizedBox(width: 5),
                                            Flexible(
                                              child: Text(
                                                item.source.name ?? "",
                                                overflow: TextOverflow
                                                    .ellipsis, // prevent overflow
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.access_time_rounded,
                                            size: 16,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            Convering(item.publishedAt),
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Icon(Icons.more_horiz_rounded),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MyBrowser(link: item.url),
                          ),
                        );
                      },
                    );
                  },
                ),
            ],
          ),
        ),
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
        ],
      ),
    );
  }

  // 🔸 Отдельный виджет для категории
  Widget _buildCategory(String category) {
    return GestureDetector(
      onTap: () async {
        setState(() {
          whichisclicked = category;
          gettingbycategoryandus = null;
        });
        await loadData();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Text(
          category,
          style: TextStyle(
            fontWeight: whichisclicked == category
                ? FontWeight.w700
                : FontWeight.w400,
            fontSize: 15,
            color: whichisclicked == category ? Colors.black : Colors.grey[700],
          ),
        ),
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
