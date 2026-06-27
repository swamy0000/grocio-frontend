import '../../../../core/network/api_exception.dart';
import '../../../../core/network/api_result.dart';

import '../models/home_response.dart';
import '../services/home_service.dart';

class HomeRepository {
  HomeRepository({
    HomeService? homeService,
  }) : _homeService = homeService ?? HomeService();

  final HomeService _homeService;

  // ==========================================================
  // HOME
  // ==========================================================

  Future<ApiResult<HomeResponse>> getHome() async {
    try {
      final response = await _homeService.getHome();

      return Success(response);
    } on ApiException catch (e) {
      return Failure(
        e.message,
        statusCode: e.statusCode,
      );
    } catch (_) {
      return const Failure(
        "Unable to load home data.",
      );
    }
  }
}