import 'package:bengrinews/model/domain/bycategory.dart';
import 'package:bengrinews/model/domain/sources.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class Repository {

  Dio dio =  Dio();


  Future<List<Sources>> gettingTopHeadliners() async{
    String mainrequest = "https://newsapi.org/v2/top-headlines?country=us&apiKey=9d49b512f829462da41f0eb8971b2834";
    var response = await dio.get("${mainrequest}");


  

    final result =  response.data;
    final mainresponce = result['articles'] as List;
    final data = response.data; // JSON
        final articles = data['articles'] as List; // массив статей

        // Преобразуем каждую статью в объект Sources
        List<Sources> sourcesList = articles.map((article) {
          final sourceData = article['source'];

          final source = Source(
            id: sourceData['id'],
            name: sourceData['name'],
          );

          return Sources(
            source: source,
            author: article['author'],
            title: article['title'],
            description: article['description'],
            url: article['url'],
            urlToImage: article['urlToImage'],
            publishedAt: article['publishedAt'],
            content: article['content'],
          );
        }).toList();

        return sourcesList;


  }
  
  Future<List<Bycategory>> gettingByCategoty(String  category) async{ 
    String request =  "https://newsapi.org/v2/top-headlines/sources?category=${category}&apiKey=9d49b512f829462da41f0eb8971b2834";
    final response = await dio.get(request);
    final result = response.data;
    final listresult =  result['sources'] as List;


    var articles =  listresult.map((eachElement){
      return Bycategory(
      id: eachElement['id'], 
      name: eachElement['name'], 
      description: eachElement['description'], 
      url: eachElement['url'],
      category: eachElement['category'], 
      language: eachElement['language'],
      country: eachElement['country']
       );
    }).toList();

    return articles;

  }
  Future<List<Sources>> gettingByCategotyandus(String  category) async{ 
    String request =  "https://newsapi.org/v2/top-headlines?country=us&category=${category}&apiKey=9d49b512f829462da41f0eb8971b2834";
    var response = await dio.get("${request}");


  

    final result =  response.data;
    final mainresponce = result['articles'] as List;
    final data = response.data; 
        final articles = data['articles'] as List;
        List<Sources> sourcesList = articles.map((article) {
          final sourceData = article['source'];

          final source = Source(
            id: sourceData['id'],
            name: sourceData['name'],
          );

          return Sources(
            source: source,
            author: article['author'],
            title: article['title'],
            description: article['description'],
            url: article['url'],
            urlToImage: article['urlToImage'],
            publishedAt: article['publishedAt'],
            content: article['content'],
          );
        }).toList();

        return sourcesList;
  }

}