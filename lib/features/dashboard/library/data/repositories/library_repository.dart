import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flowva/features/dashboard/library/data/models/compare_tools_response.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:http/http.dart' as http;

Map<String, dynamic> AIComparisonResult = {
  'tools': {
    'name': 'string',
    'overview': 'string',
    'pricing': 'string',
    'bestFor': 'string',
    'pros': 'string[]',
    'cons': 'string[]',
  },
  'featureMatrix': {
    'feature': 'string',
    '[toolName: string]': 'string', // dynamic keys like Zoom, ChatGPT
  },
  'verdict': 'string',
};

class LibraryRepository {
  final supabase = Supabase.instance.client;

  Future<Either<String, CompareToolsResponse>> compareTools(List<String>tools) async {
    try {
      final res = await supabase.auth.currentSession;


      if (res!.isExpired) return Left('Not Authorized');
      final token = res.accessToken;
      print(tools);
      print(res);
      print(token);
      final response = await supabase.functions.invoke(
        'ai-tools-compare',
        headers: {
          "Content-Type": "application/json",
          'apikey':
              "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImtqZGdud29rb3hheHdmcHZweXJ1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzUxMzc1MTEsImV4cCI6MjA1MDcxMzUxMX0.RKVdjI7ZAbmKCFGwGyWqFweyqVBp4mQly6OtphHknqg",
          'Authorization': "Bearer ${token}",
        },
        body:{ 'toolNames': tools },
      );
      print(response.data);
      if (response.status == 200) {
        CompareToolsResponse compareToolsResponse=CompareToolsResponse.fromJson(response.data['result']);
        return Right(compareToolsResponse);
      } else {
        return Left('Something went wrong');
      }
    } catch (e) {
      return Left(e.toString());
    }
  }
  Future<Either<String, CompareToolsResponse>> fetchBrand() async {
    try {
      final domains = ['apple.com', 'google.com', 'microsoft.com'];
      List<Map<String, dynamic>> brands = [];

      for (final domain in domains) {
        final url = Uri.parse('https://api.brandfetch.io/v2/brands/$domain');
        final response = await http.get(url, headers: {
          'Authorization': 'Bearer 1nHQBODg58xGwhQ7d/WvZytUEX6+BA83sbJ9CkFHUKc=',
        });


        print(response.body);
        print(response.statusCode);

        if (response.statusCode == 200) {
          // CompareToolsResponse compareToolsResponse=CompareToolsResponse.fromJson(response.data['result']);
          final data = jsonDecode(response.body);
          brands.add(data);
          return Right(CompareToolsResponse());
        } else {
          return Left('Something went wrong');
        }
      }
      return Right(CompareToolsResponse());
    } catch (e) {
      return Left(e.toString());
    }
  }
}





