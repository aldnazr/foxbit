import 'package:dio/dio.dart';
import 'package:foxbit/core/error/app_failure.dart';
import 'package:foxbit/core/network/dio_error_mapper.dart';
import 'package:foxbit/data/api/endpoint.dart';
import 'package:foxbit/shared/models/rwa_models.dart';

class RwaRemoteSource {
  final Dio dio;

  RwaRemoteSource(this.dio);

  Future<List<RwaSummary>> fetchList() async {
    try {
      final res = await dio.get(Endpoint.rwaList());
      final data = res.data is List ? res.data as List : const [];
      return data
          .whereType<Map>()
          .map((e) => RwaSummary.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<List<RwaMarket>> fetchMarkets({
    String? assetType,
    int page = 1,
    int perPage = 50,
  }) async {
    try {
      final res = await dio.get(
        Endpoint.rwaMarkets(
          assetType: assetType,
          page: page,
          perPage: perPage,
        ),
      );
      final data = res.data is List ? res.data as List : const [];
      final items = <RwaMarket>[];
      for (final entry in data.whereType<Map>()) {
        try {
          items.add(RwaMarket.fromJson(Map<String, dynamic>.from(entry)));
        } catch (_) {
          // Satu baris tanpa data pasar token tidak boleh menghapus
          // seluruh daftar.
        }
      }
      return items;
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<RwaDetail> fetchDetail(String id) async {
    try {
      final res = await dio.get(Endpoint.rwaDetails(id));
      final data = res.data is Map
          ? Map<String, dynamic>.from(res.data as Map)
          : null;
      if (data == null) throw const AppFailure('Respons RWA tidak valid');
      return RwaDetail.fromJson(data);
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<List<RwaIssuerSummary>> fetchIssuers() async {
    try {
      final res = await dio.get(Endpoint.rwaIssuers());
      final data = res.data is List ? res.data as List : const [];
      return data
          .whereType<Map>()
          .map((e) => RwaIssuerSummary.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<RwaIssuerDetail> fetchIssuer(String id) async {
    try {
      final res = await dio.get(Endpoint.rwaIssuerDetails(id));
      final data = res.data is Map
          ? Map<String, dynamic>.from(res.data as Map)
          : null;
      if (data == null) throw const AppFailure('Respons penerbit tidak valid');
      return RwaIssuerDetail.fromJson(data);
    } catch (e) {
      throw mapDioError(e);
    }
  }
}
