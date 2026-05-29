import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/resume_repository_impl.dart';
import '../repositories/resume_repository.dart';

final uploadAvatarUseCaseProvider = Provider<UploadAvatarUseCase>((ref) {
  return UploadAvatarUseCase(ref.watch(resumeRepositoryProvider));
});

final class UploadAvatarUseCase {
  const UploadAvatarUseCase(this._repository);

  final ResumeRepository _repository;

  Future<String> call({required String filePath, required String fileName}) {
    return _repository.uploadAvatar(filePath: filePath, fileName: fileName);
  }
}
