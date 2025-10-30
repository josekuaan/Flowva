class CompareToolsResponse {
  List<FeatureMatrix>? featureMatrix;
  String? verdict;
  double? rating;
  List<CompareTools>? tools;

  CompareToolsResponse({this.featureMatrix, this.tools, this.rating,this.verdict});

  CompareToolsResponse.fromJson(Map<String, dynamic> json) {
    // print(json['tools']);
    print('========');
    print(json['verdict']);
    print(json['rating']);
    print('========');
    print(json['featureMatrix']);
    print('========');
    featureMatrix = List<FeatureMatrix>.from(
      json['featureMatrix'].map((e) => FeatureMatrix.fromJson(e)),
    );
    verdict = json['verdict'];
    rating = json['rating'];
    tools = List<CompareTools>.from(
      json['tools'].map((e) => CompareTools.fromJson(e)),
    );
  }
}

class FeatureMatrix {
  String? feature;
  String? name;
  String? toolA;
  String? toolB;

  FeatureMatrix({this.feature, this.name});

  FeatureMatrix.fromJson(Map<String, dynamic> json) {

    json.forEach((key, value) {
      name=value;
      print('Key: $key, Value: $value');
    });
    // name = json['name'];
    feature = json['feature'];
  }
}

class CompareTools {
  String? name;
  String? overview;
  String? pricing;
  String? bestFor;
  List<String>? pros;
  List<String>? cons;

  CompareTools({
    this.name,
    this.overview,
    this.pricing,
    this.bestFor,
    this.pros,
    this.cons,
  });

  CompareTools.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    overview = json['overview'];
    pricing = json['pricing'];
    bestFor = json['bestFor'];
    // pros=List<String>.from(json['pros']);
    // cons=List<String>.from(json['cons']);
  }
}
