import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/resume_repository_impl.dart';
import '../repositories/resume_repository.dart';

final uploadResumeFileUseCaseProvider = Provider<UploadResumeFileUseCase>((
  ref,
) {
  return UploadResumeFileUseCase(ref.watch(resumeRepositoryProvider));
});

final class UploadResumeFileUseCase {
  const UploadResumeFileUseCase(this._repository);

  final ResumeRepository _repository;

  Future<String> call({required String filePath, required String fileName}) {
    return _repository.uploadResumeFile(filePath: filePath, fileName: fileName);
  }
}
