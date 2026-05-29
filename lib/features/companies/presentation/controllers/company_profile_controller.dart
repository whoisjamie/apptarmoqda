import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_exception.dart';
import '../../domain/usecases/get_company_jobs_use_case.dart';
import '../../domain/usecases/get_company_profile_use_case.dart';
import 'company_profile_state.dart';

final companyProfileControllerProvider = StateNotifierProvider.autoDispose
    .family<CompanyProfileController, CompanyProfileState, String>((ref, id) {
      return CompanyProfileController(
        companyId: id,
        getCompanyProfileUseCase: ref.watch(getCompanyProfileUseCaseProvider),
        getCompanyJobsUseCase: ref.watch(getCompanyJobsUseCaseProvider),
      )..load();
    });

final class CompanyProfileController
    extends StateNotifier<CompanyProfileState> {
  CompanyProfileController({
    required String companyId,
    required GetCompanyProfileUseCase getCompanyProfileUseCase,
    required GetCompanyJobsUseCase getCompanyJobsUseCase,
  }) : _companyId = companyId,
       _getCompanyProfileUseCase = getCompanyProfileUseCase,
       _getCompanyJobsUseCase = getCompanyJobsUseCase,
       super(const CompanyProfileState());

  final String _companyId;
  final GetCompanyProfileUseCase _getCompanyProfileUseCase;
  final GetCompanyJobsUseCase _getCompanyJobsUseCase;

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final company = await _getCompanyProfileUseCase(_companyId);
      final jobs = await _getCompanyJobsUseCase(id: _companyId);
      state = state.copyWith(isLoading: false, company: company, jobs: jobs);
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _messageFor(error),
      );
    }
  }

  String _messageFor(Object error) {
    if (error is ApiException) {
      if (error.statusCode == 404) {
        return 'Kompaniya profili topilmadi.';
      }
      if (error.statusCode != null && error.statusCode! >= 500) {
        return 'Serverda vaqtinchalik muammo bor. Keyinroq urinib ko‘ring.';
      }
      return error.message;
    }
    return 'Kompaniya ma’lumotlari yuklanmadi. Internet aloqasini tekshiring.';
  }
}
