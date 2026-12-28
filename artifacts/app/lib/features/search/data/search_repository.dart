import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gurme_client/gurme_client.dart';

import '../../../core/api/api_error.dart';
import '../../../core/api/api_providers.dart';

final searchRepositoryProvider = Provider<SearchRepository>(
  (ref) => SearchRepository(ref.watch(apiClientProvider).getSearchApi()),
);

/// Aramanın dışında açılan mekân sayfası (gerekirse sunucu analiz eder).
final venueProvider = FutureProvider.autoDispose.family<Venue, String>(
  (ref, placeId) => ref.watch(searchRepositoryProvider).venue(placeId),
);

class SearchException implements Exception {
  const SearchException(this.message, {this.code, this.quota});

  final String message;

  /// Sunucunun hata kodu: `auth_required`, `quota_exceeded`…
  final String? code;

  /// Kota aşıldıysa güncel durum.
  final QuotaStatus? quota;

  @override
  String toString() => message;
}

/// Google otomatik tamamlama oturumu için UUID v4. Aynı anahtarla giden
/// öneriler ve seçilen yerin konumu Google'da tek oturum sayılır.
String newSessionToken([Random? random]) {
  final r = random ?? Random.secure();
  final bytes = List<int>.generate(16, (_) => r.nextInt(256));
  bytes[6] = (bytes[6] & 0x0f) | 0x40;
  bytes[8] = (bytes[8] & 0x3f) | 0x80;
  final hex = [for (final b in bytes) b.toRadixString(16).padLeft(2, '0')];
  return '${hex.sublist(0, 4).join()}-${hex.sublist(4, 6).join()}-'
      '${hex.sublist(6, 8).join()}-${hex.sublist(8, 10).join()}-'
      '${hex.sublist(10).join()}';
}

final noFilters = SearchFilters(
  alcoholFree: false,
  helal: false,
  glutenFree: false,
  celiac: false,
);

class SearchRepository {
  SearchRepository(this._api);

  final SearchApi _api;

  Future<List<AutocompleteSuggestion>> autocomplete(
    String input, {
    String? sessionToken,
  }) async {
    if (input.trim().length < 2) return const [];
    return _guard(
      () async =>
          (await _api.autocompleteLocations(
                input: input.trim(),
                sessionToken: sessionToken,
              ))
              .data
              ?.suggestions ??
          const [],
    );
  }

  Future<SearchResponse> search({
    required String city,
    String? cityPlaceId,
    String? sessionToken,
    required String query,
    required SearchFilters filters,
  }) => _guard(
    () async => (await _api.searchVenues(
      searchRequest: SearchRequest(
        city: city,
        cityPlaceId: cityPlaceId,
        sessionToken: sessionToken,
        query: query,
        filters: filters,
      ),
    )).data!,
  );

  Future<InsightsResponse> insights(
    List<String> placeIds,
    SearchFilters filters,
  ) => _guard(
    () async => (await _api.getVenueInsights(
      insightsRequest: InsightsRequest(placeIds: placeIds, filters: filters),
    )).data!,
  );

  /// Bugünkü arama hakkı; arama yapmadan kalan hakkı göstermek için.
  Future<QuotaStatus> quota() =>
      _guard(() async => (await _api.getMyQuota()).data!);

  Future<Venue> venue(String placeId) =>
      _guard(() async => (await _api.getVenue(placeId: placeId)).data!);

  static Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      final data = e.response?.data;
      final quota = data is Map && data['quota'] is Map
          ? QuotaStatus.fromJson(
              Map<String, dynamic>.from(data['quota'] as Map),
            )
          : null;
      throw SearchException(
        apiErrorMessage(e),
        code: apiErrorCode(e),
        quota: quota,
      );
    }
  }
}
