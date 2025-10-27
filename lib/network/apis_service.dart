import 'package:dio/dio.dart';
import 'package:news/models/articles_model.dart';
import 'package:news/models/source_model.dart';
import 'package:news/network/network_consts.dart';

class ApisService {
  static Dio _dio = Dio(BaseOptions(baseUrl: NetworkConsts.baseUrl));
  static Future<SourceModel?> getSources(String category) async {
    try {
      Response response = await _dio.get(
        NetworkConsts.sourcesEndPoint,
        queryParameters: {"apiKey": NetworkConsts.apiKey, "category": category},
      );
      SourceModel sourceModel = SourceModel.fromJson(response.data);
      if (response.statusCode == 200 && sourceModel.status == 'ok') {
        return sourceModel;
      } else {
        throw sourceModel.message ?? "something went wrong";
      }
    } on DioException catch (e) {
      throw e.message ?? "something went Wrong";
    } catch (e) {
      throw e.toString();
    }

    //response
  }

  static Future<ArticlesModel> getArticles(String sourceId) async {
    try {
      Response response = await _dio.get(
        NetworkConsts.articlesEndPoint,
        queryParameters: {"sources": sourceId, "apiKey": NetworkConsts.apiKey},
      );
      ArticlesModel articlesModel = ArticlesModel.fromJson(response.data);
      if (articlesModel.status == 'ok' && response.statusCode == 200) {
        return articlesModel;
      } else {
        throw articlesModel.massage ?? 'somthing went wrong';
      }
    } on DioException catch (e) {
      throw e.message ?? "something went wrong";
    } catch (e) {
      throw e.toString();
    }
  }
}
