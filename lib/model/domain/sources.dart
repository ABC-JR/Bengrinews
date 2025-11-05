class Sources {
  Source source;
  final author;
  final title;
  final description;
  final url;
  final urlToImage; 
  final publishedAt;
  final content;


  Sources(
    {
      required this.source , 
      required this.author , 
      required this.title , 
      required this.description , 
      required this.url , 
      required this.urlToImage , 
      required this.publishedAt , 
      required this.content
    }
  );



}



class Source{
  final id;
  final name;

  Source(
    {
      required this.id , 
      required this.name
    }
  );
}
