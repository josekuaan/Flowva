
class DefaultToolsResponse{
  List<Tools> ?tools;
  DefaultToolsResponse({this.tools});
  DefaultToolsResponse.fromJson(Map<String, dynamic> json){
    tools=List<Tools>.from(json['data'].map((e)=>Tools.fromJson(e)));
  }
}

class Tools {
  String? id;
  String? title;
  String? description;
  List<String>? category;
  String? iconUrl;
  String? url;
  bool? featured;

  Tools({
    this.id,
    this.description,
    this.category,
    this.featured,
    this.iconUrl,
    this.title,
    this.url,
  });

  Tools.fromJson(Map<String, dynamic> json) {
    print(json['category']);
    if (json['title'] != null) {
      title = json['title'];
    }
    if (json['description'] != null) {
      description = json['description'];
    }
    if (json['featured'] != null) {
      featured = json['featured'];
    }
    if (json['icon_url'] != null) {
      iconUrl = json['icon_url'];
    }
    if (json['url'] != null) {
      url = json['url'];
    }
    if (json['category'] != null) {
      category = List<String>.from(json['category']);
    }
  }
}
