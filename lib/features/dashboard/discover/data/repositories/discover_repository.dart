import 'package:dartz/dartz.dart';
import 'package:flowva/features/dashboard/discover/data/models/default_tools_response.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DisCoveryRepository{

  final supabase = Supabase.instance.client;

  Future<Either<String, DefaultToolsResponse>> fetchDefaultTools() async {
    try {
      final response = await supabase
          .from("default_tools")
          .select("*");

      print(response);
      if (response.isNotEmpty) {
        DefaultToolsResponse defaultToolsResponse=DefaultToolsResponse.fromJson({'data':response});
        return Right(defaultToolsResponse);
      } else {
        return Left("Something went wrong");
      }
    } catch (e) {
      print(e);
      return Left("Unexpected error: $e");
    }
  }
}