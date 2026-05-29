import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_exception.dart';
import '../../domain/usecases/search_companies_use_case.dart';
import 'companies_state.dart';

final companiesControllerProvider =
    StateNotifierProvider<CompaniesController, CompaniesState>((ref) {
      return CompaniesController(
        searchCompaniesUseCase: ref.watch(searchCompaniesUseCaseProvider),
      );
    });

final class CompaniesController extends StateNotifier<CompaniesState> {
  CompaniesController({required SearchCompaniesUseCase searchCompaniesUseCase})
    : _searchCompaniesUseCase = searchCompaniesUseCase,
      super(const CompaniesState());

  final SearchCompaniesUseCase _searchCompaniesUseCase;

  Future<void> search({String? query}) async {
    final searchText = query ?? state.search;
    state = state.copyWith(
      isLoading: true,
      clearError: true,
      search: searchText,
    );
    try {
      final result = await _searchCompaniesUseCase(search: searchText);
      state = state.copyWith(
        isLoading: false,
        companies: result.companies,
        total: result.total,
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _messageFor(error),
      );
    }
  }

  String _messageFor(Object error) {
    if (error is ApiException) {
      if (error.statusCode != null && error.statusCode! >= 500) {
        return 'Serverda vaqtinchalik muammo bor. Keyinroq urinib ko‘ring.';
      }
      return error.message;
    }
    return 'Kompaniyalarni yuklab bo‘lmadi. Internet aloqasini tekshiring.';
  }
}
