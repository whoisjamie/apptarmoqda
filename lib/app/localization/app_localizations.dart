import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

final class AppLocalizations {
  const AppLocalizations(this.locale);

  static const supportedLocales = [
    Locale.fromSubtags(languageCode: 'uz', scriptCode: 'Latn'),
    Locale.fromSubtags(languageCode: 'uz', scriptCode: 'Cyrl'),
    Locale('en'),
    Locale('ru'),
  ];

  static const delegate = _AppLocalizationsDelegate();

  final Locale locale;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        const AppLocalizations(
          Locale.fromSubtags(languageCode: 'uz', scriptCode: 'Latn'),
        );
  }

  String text(String source) {
    if (_isUzbekLatin) return source;
    final translation = _translations[source];
    if (translation != null) {
      final localized = translation[_localeKey];
      if (localized != null) return localized;
    }
    final dynamicTranslation = _translateDynamic(source);
    if (dynamicTranslation != null) return dynamicTranslation;
    return _isUzbekCyrillic ? _toCyrillic(source) : source;
  }

  String textKnown(String source) {
    if (_isUzbekLatin) return source;
    final translation = _translations[source];
    if (translation != null) {
      final localized = translation[_localeKey];
      if (localized != null) return localized;
      if (_isUzbekCyrillic) return _toCyrillic(source);
    }
    return _translateDynamic(source) ?? source;
  }

  bool get _isUzbekLatin =>
      locale.languageCode == 'uz' && locale.scriptCode != 'Cyrl';
  bool get _isUzbekCyrillic =>
      locale.languageCode == 'uz' && locale.scriptCode == 'Cyrl';
  String get _localeKey =>
      locale.languageCode == 'uz' ? 'uzCyrl' : locale.languageCode;

  String? _translateDynamic(String source) {
    final greeting = RegExp(r'^Salom, (.+)$').firstMatch(source);
    if (greeting != null) {
      final name = greeting.group(1)!;
      if (_isUzbekCyrillic) return 'Салом, $name';
      if (locale.languageCode == 'ru') return 'Здравствуйте, $name';
      if (locale.languageCode == 'en') return 'Hello, $name';
    }
    final count = RegExp(r'^(\d+) ta (.+)$').firstMatch(source);
    if (count != null) {
      final amount = count.group(1)!;
      final noun = count.group(2)!;
      if (_isUzbekCyrillic) return '$amount та ${_toCyrillic(noun)}';
      if (locale.languageCode == 'ru') {
        return '$amount ${_russianCountNoun(noun)}';
      }
      if (locale.languageCode == 'en') {
        return '$amount ${_englishCountNoun(noun)}';
      }
    }
    final code = RegExp(
      r'^(.+) raqamiga yuborilgan kodni kiriting\.$',
    ).firstMatch(source);
    if (code != null) {
      final phone = code.group(1)!;
      if (_isUzbekCyrillic) return '$phone рақамига юборилган кодни киритинг.';
      if (locale.languageCode == 'ru') {
        return 'Введите код, отправленный на номер $phone.';
      }
      if (locale.languageCode == 'en') return 'Enter the code sent to $phone.';
    }
    final openJobs = RegExp(r'^(\d+) ochiq vakansiya$').firstMatch(source);
    if (openJobs != null) {
      final amount = openJobs.group(1)!;
      if (_isUzbekCyrillic) return '$amount очиқ вакансия';
      if (locale.languageCode == 'ru') return '$amount открытых вакансий';
      if (locale.languageCode == 'en') return '$amount open jobs';
    }
    final region = RegExp(r'^Region (.+)$').firstMatch(source);
    if (region != null) {
      final value = region.group(1)!;
      if (_isUzbekCyrillic) return 'Ҳудуд $value';
      if (locale.languageCode == 'ru') return 'Регион $value';
      if (locale.languageCode == 'en') return 'Region $value';
    }
    final field = RegExp(r'^Soha (.+)$').firstMatch(source);
    if (field != null) {
      final value = field.group(1)!;
      if (_isUzbekCyrillic) return 'Соҳа $value';
      if (locale.languageCode == 'ru') return 'Сфера $value';
      if (locale.languageCode == 'en') return 'Field $value';
    }
    final timestamp = RegExp(
      r'^(Yuborilgan|Yangilangan): (.+)$',
    ).firstMatch(source);
    if (timestamp != null) {
      final label = timestamp.group(1)!;
      final value = timestamp.group(2)!;
      if (_isUzbekCyrillic) return '${_toCyrillic(label)}: $value';
      if (locale.languageCode == 'ru') {
        return '${label == 'Yuborilgan' ? 'Отправлено' : 'Обновлено'}: $value';
      }
      if (locale.languageCode == 'en') {
        return '${label == 'Yuborilgan' ? 'Submitted' : 'Updated'}: $value';
      }
    }
    return null;
  }

  String _englishCountNoun(String noun) {
    return switch (noun) {
      'vakansiya' => 'jobs',
      'ariza' => 'applications',
      'hisobot' => 'reports',
      'bildirishnoma' => 'notifications',
      'o‘qilmagan xabar' => 'unread messages',
      'tajriba' => 'experience entries',
      'ta’lim' || 'ta’lim ma’lumoti.' => 'education entries',
      'ko‘nikma' => 'skills',
      'kompaniya' => 'companies',
      _ => noun,
    };
  }

  String _russianCountNoun(String noun) {
    return switch (noun) {
      'vakansiya' => 'вакансий',
      'ariza' => 'откликов',
      'hisobot' => 'жалоб',
      'bildirishnoma' => 'уведомлений',
      'o‘qilmagan xabar' => 'непрочитанных сообщений',
      'tajriba' => 'записей об опыте',
      'ta’lim' || 'ta’lim ma’lumoti.' => 'записей об образовании',
      'ko‘nikma' => 'навыков',
      'kompaniya' => 'компаний',
      _ => noun,
    };
  }

  String _toCyrillic(String source) {
    var value = source;
    const replacements = <String, String>{
      'O‘': 'Ў',
      'o‘': 'ў',
      'G‘': 'Ғ',
      'g‘': 'ғ',
      'Sh': 'Ш',
      'sh': 'ш',
      'Ch': 'Ч',
      'ch': 'ч',
      'Ya': 'Я',
      'ya': 'я',
      'Yo': 'Ё',
      'yo': 'ё',
      'Yu': 'Ю',
      'yu': 'ю',
      'Ng': 'Нг',
      'ng': 'нг',
      'A': 'А',
      'a': 'а',
      'B': 'Б',
      'b': 'б',
      'D': 'Д',
      'd': 'д',
      'E': 'Е',
      'e': 'е',
      'F': 'Ф',
      'f': 'ф',
      'G': 'Г',
      'g': 'г',
      'H': 'Ҳ',
      'h': 'ҳ',
      'I': 'И',
      'i': 'и',
      'J': 'Ж',
      'j': 'ж',
      'K': 'К',
      'k': 'к',
      'L': 'Л',
      'l': 'л',
      'M': 'М',
      'm': 'м',
      'N': 'Н',
      'n': 'н',
      'O': 'О',
      'o': 'о',
      'P': 'П',
      'p': 'п',
      'Q': 'Қ',
      'q': 'қ',
      'R': 'Р',
      'r': 'р',
      'S': 'С',
      's': 'с',
      'T': 'Т',
      't': 'т',
      'U': 'У',
      'u': 'у',
      'V': 'В',
      'v': 'в',
      'X': 'Х',
      'x': 'х',
      'Y': 'Й',
      'y': 'й',
      'Z': 'З',
      'z': 'з',
      '’': 'ъ',
    };
    for (final entry in replacements.entries) {
      value = value.replaceAll(entry.key, entry.value);
    }
    return value;
  }
}

extension AppLocalizationBuildContext on BuildContext {
  String tr(String source) => AppLocalizations.of(this).text(source);

  String trKnown(String source) => AppLocalizations.of(this).textKnown(source);
}

final class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return locale.languageCode == 'uz' ||
        locale.languageCode == 'en' ||
        locale.languageCode == 'ru';
  }

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture(AppLocalizations(locale));
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

const _translations = <String, Map<String, String>>{
  'Bosh sahifa': {'en': 'Home', 'ru': 'Главная'},
  'Qidirish': {'en': 'Search', 'ru': 'Поиск'},
  'Saqlangan': {'en': 'Saved', 'ru': 'Сохранённые'},
  'Saqlanganlar': {'en': 'Saved jobs', 'ru': 'Сохранённые'},
  'Xabarlar': {'en': 'Messages', 'ru': 'Сообщения'},
  'Profil': {'en': 'Profile', 'ru': 'Профиль'},
  'Sozlamalar': {'en': 'Settings', 'ru': 'Настройки'},
  'Til': {'en': 'Language', 'ru': 'Язык'},
  'Ilova tili': {'en': 'App language', 'ru': 'Язык приложения'},
  'Akkaunt': {'en': 'Account', 'ru': 'Аккаунт'},
  'Akkaunt va sessiya': {'en': 'Account and session', 'ru': 'Аккаунт и сессия'},
  'Yordam': {'en': 'Help', 'ru': 'Помощь'},
  'Yordam va qo‘llab-quvvatlash': {
    'en': 'Help and support',
    'ru': 'Помощь и поддержка',
  },
  'Bildirishnomalar': {'en': 'Notifications', 'ru': 'Уведомления'},
  'Xavfsizlik': {'en': 'Safety', 'ru': 'Безопасность'},
  'Hisobotlar': {'en': 'Reports', 'ru': 'Жалобы'},
  'Mening hisobotlarim': {'en': 'My reports', 'ru': 'Мои жалобы'},
  'Kirish': {'en': 'Sign in', 'ru': 'Войти'},
  'Chiqish': {'en': 'Sign out', 'ru': 'Выйти'},
  'Tizimdan chiqish': {'en': 'Sign out', 'ru': 'Выйти'},
  'Ish qidirish': {'en': 'Search jobs', 'ru': 'Поиск работы'},
  'O‘zbekistondagi ish imkoniyatlari': {
    'en': 'Job opportunities in Uzbekistan',
    'ru': 'Возможности работы в Узбекистане',
  },
  'Bekor qilish': {'en': 'Cancel', 'ru': 'Отмена'},
  'Saqlash': {'en': 'Save', 'ru': 'Сохранить'},
  'O‘chirish': {'en': 'Delete', 'ru': 'Удалить'},
  'Yuborish': {'en': 'Send', 'ru': 'Отправить'},
  'Qayta urinish': {'en': 'Try again', 'ru': 'Повторить'},
  'Yuklanmoqda...': {'en': 'Loading...', 'ru': 'Загрузка...'},
  'Sessiya tekshirilmoqda...': {
    'en': 'Checking session...',
    'ru': 'Проверка сессии...',
  },
  'Xatolik yuz berdi': {'en': 'Something went wrong', 'ru': 'Произошла ошибка'},
  'Tizimga kiring': {'en': 'Sign in', 'ru': 'Войдите в аккаунт'},
  'Bu sahifa topilmadi.': {
    'en': 'This page was not found.',
    'ru': 'Страница не найдена.',
  },
  'Barchasi': {'en': 'All', 'ru': 'Все'},
  'O‘qilmagan': {'en': 'Unread', 'ru': 'Непрочитанные'},
  'O‘qildi': {'en': 'Read', 'ru': 'Прочитано'},
  'Yangilash': {'en': 'Refresh', 'ru': 'Обновить'},
  'Filtrlar': {'en': 'Filters', 'ru': 'Фильтры'},
  'Arizalar': {'en': 'Applications', 'ru': 'Отклики'},
  'Suhbatlar': {'en': 'Interviews', 'ru': 'Собеседования'},
  'Suhbat': {'en': 'Conversation', 'ru': 'Диалог'},
  'Vakansiya': {'en': 'Job', 'ru': 'Вакансия'},
  'Kompaniya': {'en': 'Company', 'ru': 'Компания'},
  'Kompaniyalar': {'en': 'Companies', 'ru': 'Компании'},
  'Xavfsiz ish qidirish': {
    'en': 'Safe job search',
    'ru': 'Безопасный поиск работы',
  },
  'Asosiy ma’lumotlar': {
    'en': 'Basic information',
    'ru': 'Основная информация',
  },
  'Aloqa': {'en': 'Contact', 'ru': 'Контакты'},
  'Tajriba': {'en': 'Experience', 'ru': 'Опыт'},
  'Ta’lim': {'en': 'Education', 'ru': 'Образование'},
  'Ko‘nikmalar': {'en': 'Skills', 'ru': 'Навыки'},
  'Ko‘nikmalar va tillar': {
    'en': 'Skills and languages',
    'ru': 'Навыки и языки',
  },
  'Ish xohishlari': {'en': 'Job preferences', 'ru': 'Пожелания по работе'},
  'Rezyume fayli': {'en': 'Resume file', 'ru': 'Файл резюме'},
  'Rezyume yuklash': {'en': 'Upload resume', 'ru': 'Загрузить резюме'},
  'Shikoyat yuborish': {'en': 'Submit a report', 'ru': 'Отправить жалобу'},
  'Sabab': {'en': 'Reason', 'ru': 'Причина'},
  'Izoh': {'en': 'Comment', 'ru': 'Комментарий'},
  'Arxivlash': {'en': 'Archive', 'ru': 'Архивировать'},
  'Arxiv': {'en': 'Archived', 'ru': 'Архив'},
  'Shikoyat qilish': {'en': 'Report', 'ru': 'Пожаловаться'},
  'Ulashish': {'en': 'Share', 'ru': 'Поделиться'},
  'Yangi xabarlar': {'en': 'New messages', 'ru': 'Новые сообщения'},
  'Ariza yangiliklari': {
    'en': 'Application updates',
    'ru': 'Обновления откликов',
  },
  'Suhbat eslatmalari': {
    'en': 'Interview reminders',
    'ru': 'Напоминания о собеседованиях',
  },
  'Xavfsizlik eslatmalari': {
    'en': 'Safety notices',
    'ru': 'Уведомления о безопасности',
  },
  'Tizimga kirish': {'en': 'Sign in', 'ru': 'Вход'},
  'Ro‘yxatdan o‘tish': {'en': 'Sign up', 'ru': 'Регистрация'},
  'Telefon orqali ro‘yxatdan o‘tish': {
    'en': 'Sign up with phone',
    'ru': 'Регистрация по телефону',
  },
  'Mehmon sifatida ko‘rish': {
    'en': 'Browse as guest',
    'ru': 'Продолжить как гость',
  },
  'Ish qidirishni boshlang': {
    'en': 'Start your job search',
    'ru': 'Начните поиск работы',
  },
  'Telefon raqam': {'en': 'Phone number', 'ru': 'Номер телефона'},
  'Telefon raqam va parolingizni kiriting.': {
    'en': 'Enter your phone number and password.',
    'ru': 'Введите номер телефона и пароль.',
  },
  'Tasdiqlash kodi SMS orqali yuboriladi.': {
    'en': 'A verification code will be sent by SMS.',
    'ru': 'Код подтверждения будет отправлен по SMS.',
  },
  'Kod yuborish': {'en': 'Send code', 'ru': 'Отправить код'},
  'Akkauntingiz bormi? Kirish': {
    'en': 'Already have an account? Sign in',
    'ru': 'Уже есть аккаунт? Войти',
  },
  'Tasdiqlash': {'en': 'Verification', 'ru': 'Подтверждение'},
  'SMS kod': {'en': 'SMS code', 'ru': 'Код из SMS'},
  'Kodni tasdiqlash': {'en': 'Verify code', 'ru': 'Подтвердить код'},
  'Kodni qayta yuborish': {'en': 'Resend code', 'ru': 'Отправить код ещё раз'},
  'Profil yaratish': {'en': 'Create profile', 'ru': 'Создать профиль'},
  'Akkaunt ma’lumotlari': {'en': 'Account details', 'ru': 'Данные аккаунта'},
  'Ism': {'en': 'First name', 'ru': 'Имя'},
  'Familiya': {'en': 'Last name', 'ru': 'Фамилия'},
  'Tekshirish': {'en': 'Check', 'ru': 'Проверить'},
  'Parol': {'en': 'Password', 'ru': 'Пароль'},
  'Akkaunt yaratish': {'en': 'Create account', 'ru': 'Создать аккаунт'},
  'Parolni unutdingizmi?': {'en': 'Forgot password?', 'ru': 'Забыли пароль?'},
  'Yangi akkaunt yaratish': {
    'en': 'Create a new account',
    'ru': 'Создать новый аккаунт',
  },
  'Parolni tiklash': {'en': 'Reset password', 'ru': 'Восстановление пароля'},
  'Parolni tiklash kodi SMS orqali yuboriladi.': {
    'en': 'A password reset code will be sent by SMS.',
    'ru': 'Код восстановления пароля будет отправлен по SMS.',
  },
  'Tiklash kodini yuborish': {
    'en': 'Send reset code',
    'ru': 'Отправить код восстановления',
  },
  'Tiklash kodi': {'en': 'Reset code', 'ru': 'Код восстановления'},
  'Yangi parol': {'en': 'New password', 'ru': 'Новый пароль'},
  'Parolni yangilash': {'en': 'Update password', 'ru': 'Обновить пароль'},
  'Yangi parol kamida 8 ta belgidan iborat bo‘lsin.': {
    'en': 'The new password must contain at least 8 characters.',
    'ru': 'Новый пароль должен содержать не менее 8 символов.',
  },
  'Parolni takrorlang': {'en': 'Confirm password', 'ru': 'Повторите пароль'},
  'Diqqat': {'en': 'Attention', 'ru': 'Внимание'},
  'Tayyor': {'en': 'Done', 'ru': 'Готово'},
  'Parolni ko‘rsatish': {'en': 'Show password', 'ru': 'Показать пароль'},
  'Parolni yashirish': {'en': 'Hide password', 'ru': 'Скрыть пароль'},
  'Salom': {'en': 'Hello', 'ru': 'Здравствуйте'},
  'Bugun sizga mos ishlarni ko‘rib chiqing.': {
    'en': 'Explore jobs that fit you today.',
    'ru': 'Посмотрите подходящие вам вакансии.',
  },
  'Tavsiya etilgan ishlar': {
    'en': 'Recommended jobs',
    'ru': 'Рекомендованные вакансии',
  },
  'Tavsiyalar topilmadi': {
    'en': 'No recommendations found',
    'ru': 'Рекомендаций пока нет',
  },
  'Yangi mos vakansiyalar paydo bo‘lsa shu yerda chiqadi.': {
    'en': 'New matching jobs will appear here.',
    'ru': 'Новые подходящие вакансии появятся здесь.',
  },
  'Mehmon rejimi': {'en': 'Guest mode', 'ru': 'Гостевой режим'},
  'Tizimga kirish talab qilinadi': {
    'en': 'Sign-in required',
    'ru': 'Требуется вход',
  },
  'Vakansiyalarni tizimga kirmasdan ko‘rishingiz mumkin.': {
    'en': 'You can browse jobs without signing in.',
    'ru': 'Вы можете смотреть вакансии без входа.',
  },
  'Vakansiyalar yuklanmoqda...': {
    'en': 'Loading jobs...',
    'ru': 'Загрузка вакансий...',
  },
  'Vakansiya yuklanmoqda...': {
    'en': 'Loading job...',
    'ru': 'Загрузка вакансии...',
  },
  'Vakansiya topilmadi': {'en': 'Job not found', 'ru': 'Вакансия не найдена'},
  'Bu vakansiya o‘chirilgan yoki mavjud emas.': {
    'en': 'This job was removed or is unavailable.',
    'ru': 'Эта вакансия удалена или недоступна.',
  },
  'Qidiruv so‘zini yoki filtrlarni o‘zgartirib ko‘ring.': {
    'en': 'Try changing the search term or filters.',
    'ru': 'Попробуйте изменить запрос или фильтры.',
  },
  'Kalit so‘z, format va maosh bo‘yicha mos ishlarni toping.': {
    'en': 'Find matching jobs by keyword, format, and salary.',
    'ru': 'Найдите вакансии по ключевым словам, формату и зарплате.',
  },
  'Lavozim yoki kompaniya': {
    'en': 'Position or company',
    'ru': 'Должность или компания',
  },
  'Ish turi': {'en': 'Job type', 'ru': 'Тип занятости'},
  'Ish formati': {'en': 'Work format', 'ru': 'Формат работы'},
  'Tajriba darajasi': {'en': 'Experience level', 'ru': 'Уровень опыта'},
  'Hammasi': {'en': 'All', 'ru': 'Все'},
  'Min maosh': {'en': 'Minimum salary', 'ru': 'Минимальная зарплата'},
  'Max maosh': {'en': 'Maximum salary', 'ru': 'Максимальная зарплата'},
  'Minimal maosh': {'en': 'Minimum salary', 'ru': 'Минимальная зарплата'},
  'Maksimal maosh': {'en': 'Maximum salary', 'ru': 'Максимальная зарплата'},
  'Tozalash': {'en': 'Clear', 'ru': 'Очистить'},
  'Qo‘llash': {'en': 'Apply', 'ru': 'Применить'},
  'Maosh filtri': {'en': 'Salary filter', 'ru': 'Фильтр зарплаты'},
  'Ariza yuborish': {'en': 'Apply', 'ru': 'Откликнуться'},
  'Saqlash uchun tizimga kiring': {
    'en': 'Sign in to save jobs',
    'ru': 'Войдите, чтобы сохранять вакансии',
  },
  'Ariza yuborish uchun tizimga kiring': {
    'en': 'Sign in to apply',
    'ru': 'Войдите, чтобы откликнуться',
  },
  'Keyinroq': {'en': 'Later', 'ru': 'Позже'},
  'Vakansiya saqlandi.': {'en': 'Job saved.', 'ru': 'Вакансия сохранена.'},
  'Vakansiya saqlanganlardan olindi.': {
    'en': 'Job removed from saved jobs.',
    'ru': 'Вакансия удалена из сохранённых.',
  },
  'Vakansiya saqlanganlardan olib tashlandi.': {
    'en': 'Job removed from saved jobs.',
    'ru': 'Вакансия удалена из сохранённых.',
  },
  'Saqlanganlardan olib tashlash': {
    'en': 'Remove from saved jobs',
    'ru': 'Удалить из сохранённых',
  },
  'Ishni saqlash': {'en': 'Save job', 'ru': 'Сохранить вакансию'},
  'Ish haqida': {'en': 'About the job', 'ru': 'О вакансии'},
  'Talablar': {'en': 'Requirements', 'ru': 'Требования'},
  'Vazifalar': {'en': 'Responsibilities', 'ru': 'Обязанности'},
  'Tavsif ko‘rsatilmagan.': {
    'en': 'Description not provided.',
    'ru': 'Описание не указано.',
  },
  'Xavfsizlik eslatmasi': {
    'en': 'Safety notice',
    'ru': 'Напоминание о безопасности',
  },
  'Hech qachon ishga kirish uchun pul to‘lamang.': {
    'en': 'Never pay money to get a job.',
    'ru': 'Никогда не платите за трудоустройство.',
  },
  'Ulashish keyingi bosqichda qo‘shiladi.': {
    'en': 'Sharing will be added in a later version.',
    'ru': 'Поделиться можно будет в следующей версии.',
  },
  'Kompaniya profili mavjud emas': {
    'en': 'Company profile is unavailable',
    'ru': 'Профиль компании недоступен',
  },
  'Amal bajarilmadi. Qayta urinib ko‘ring.': {
    'en': 'The action failed. Please try again.',
    'ru': 'Не удалось выполнить действие. Попробуйте ещё раз.',
  },
  'Amal bajarilmadi.': {
    'en': 'The action failed.',
    'ru': 'Не удалось выполнить действие.',
  },
  'Saqlanganlar yuklanmoqda...': {
    'en': 'Loading saved jobs...',
    'ru': 'Загрузка сохранённых вакансий...',
  },
  'Hali vakansiya saqlanmagan': {
    'en': 'No saved jobs yet',
    'ru': 'Сохранённых вакансий пока нет',
  },
  'Saqlangan vakansiyalar': {'en': 'Saved jobs', 'ru': 'Сохранённые вакансии'},
  'Saqlangan vakansiyalarni ko‘rish uchun tizimga kiring': {
    'en': 'Sign in to view saved jobs',
    'ru': 'Войдите, чтобы посмотреть сохранённые вакансии',
  },
  'Bosh sahifa yuklanmoqda...': {
    'en': 'Loading home...',
    'ru': 'Загрузка главной...',
  },
  'Ariza': {'en': 'Application', 'ru': 'Отклик'},
  'Ariza yuklanmoqda...': {
    'en': 'Loading application...',
    'ru': 'Загрузка отклика...',
  },
  'Ariza topilmadi': {'en': 'Application not found', 'ru': 'Отклик не найден'},
  'Bu ariza mavjud emas yoki o‘chirilgan.': {
    'en': 'This application is unavailable or was removed.',
    'ru': 'Этот отклик недоступен или удалён.',
  },
  'Arizani qaytarib olish': {
    'en': 'Withdraw application',
    'ru': 'Отозвать отклик',
  },
  'Qaytarib olish': {'en': 'Withdraw', 'ru': 'Отозвать'},
  'Ariza qaytarib olindi.': {
    'en': 'Application withdrawn.',
    'ru': 'Отклик отозван.',
  },
  'Izohlar': {'en': 'Notes', 'ru': 'Примечания'},
  'Javoblar': {'en': 'Answers', 'ru': 'Ответы'},
  'Javob': {'en': 'Answer', 'ru': 'Ответ'},
  'Arizalar yuklanmoqda...': {
    'en': 'Loading applications...',
    'ru': 'Загрузка откликов...',
  },
  'Arizalar yo‘q': {'en': 'No applications yet', 'ru': 'Откликов пока нет'},
  'Arizalarni ko‘rish uchun tizimga kiring': {
    'en': 'Sign in to view applications',
    'ru': 'Войдите, чтобы посмотреть отклики',
  },
  'Ariza yuborildi': {'en': 'Application sent', 'ru': 'Отклик отправлен'},
  'Arizani kuzatish': {'en': 'Track application', 'ru': 'Отслеживать отклик'},
  'Profilingiz ishlatiladi': {
    'en': 'Your profile will be used',
    'ru': 'Будет использован ваш профиль',
  },
  'Qo‘shimcha savollar yo‘q': {
    'en': 'No additional questions',
    'ru': 'Дополнительных вопросов нет',
  },
  'Screening savollari': {'en': 'Screening questions', 'ru': 'Вопросы отбора'},
  'Ariza yuborilmadi': {
    'en': 'Application was not sent',
    'ru': 'Отклик не отправлен',
  },
  'Suhbatlar yuklanmoqda...': {
    'en': 'Loading interviews...',
    'ru': 'Загрузка собеседований...',
  },
  'Yaqinlashayotgan suhbatlar': {
    'en': 'Upcoming interviews',
    'ru': 'Предстоящие собеседования',
  },
  'Suhbatlar yo‘q': {'en': 'No interviews yet', 'ru': 'Собеседований пока нет'},
  'Yuborilgan': {'en': 'Applied', 'ru': 'Отправлен'},
  'Ko‘rib chiqilmoqda': {'en': 'Screening', 'ru': 'На рассмотрении'},
  'Taklif': {'en': 'Offer', 'ru': 'Предложение'},
  'Ishga qabul': {'en': 'Hired', 'ru': 'Принят на работу'},
  'Rad etilgan': {'en': 'Rejected', 'ru': 'Отклонён'},
  'Jarayon': {'en': 'Progress', 'ru': 'Этапы'},
  'Xabarlar yuklanmoqda...': {
    'en': 'Loading messages...',
    'ru': 'Загрузка сообщений...',
  },
  'Suhbat yuklanmoqda...': {
    'en': 'Loading conversation...',
    'ru': 'Загрузка диалога...',
  },
  'Xabarlarni ko‘rish uchun tizimga kiring.': {
    'en': 'Sign in to view messages.',
    'ru': 'Войдите, чтобы посмотреть сообщения.',
  },
  'Hali xabarlar yo‘q': {'en': 'No messages yet', 'ru': 'Сообщений пока нет'},
  'Ish beruvchilar bilan yozishmalar': {
    'en': 'Messages with employers',
    'ru': 'Переписка с работодателями',
  },
  'Ish beruvchilar bilan suhbatlar shu yerda ko‘rinadi.': {
    'en': 'Conversations with employers will appear here.',
    'ru': 'Диалоги с работодателями появятся здесь.',
  },
  'Xabar yozing': {'en': 'Write a message', 'ru': 'Напишите сообщение'},
  'Xabar yuborildi.': {'en': 'Message sent.', 'ru': 'Сообщение отправлено.'},
  'Suhbat tarixi': {'en': 'Conversation history', 'ru': 'История диалога'},
  'Xabar yo‘q': {'en': 'No messages', 'ru': 'Нет сообщений'},
  'Suhbatni arxivlash': {
    'en': 'Archive conversation',
    'ru': 'Архивировать диалог',
  },
  'Tasdiqlang': {'en': 'Confirm', 'ru': 'Подтвердите'},
  'Suhbat arxivlandi.': {
    'en': 'Conversation archived.',
    'ru': 'Диалог перемещён в архив.',
  },
  'Bildirishnomalar yuklanmoqda...': {
    'en': 'Loading notifications...',
    'ru': 'Загрузка уведомлений...',
  },
  'Bildirishnomalarni ko‘rish uchun tizimga kiring.': {
    'en': 'Sign in to view notifications.',
    'ru': 'Войдите, чтобы посмотреть уведомления.',
  },
  'Bildirishnoma yo‘q': {'en': 'No notifications', 'ru': 'Уведомлений нет'},
  'Yangi bildirishnomalar shu yerda ko‘rinadi.': {
    'en': 'New notifications will appear here.',
    'ru': 'Новые уведомления появятся здесь.',
  },
  'O‘qilganlarni o‘chirish': {
    'en': 'Delete read notifications',
    'ru': 'Удалить прочитанные',
  },
  'Bildirishnoma o‘chirildi.': {
    'en': 'Notification deleted.',
    'ru': 'Уведомление удалено.',
  },
  'Profil yuklanmoqda...': {
    'en': 'Loading profile...',
    'ru': 'Загрузка профиля...',
  },
  'Profil bo‘limlari': {'en': 'Profile sections', 'ru': 'Разделы профиля'},
  'Tajriba qo‘shish': {'en': 'Add experience', 'ru': 'Добавить опыт'},
  'Tajribani tahrirlash': {'en': 'Edit experience', 'ru': 'Редактировать опыт'},
  'Ta’lim qo‘shish': {'en': 'Add education', 'ru': 'Добавить образование'},
  'Ta’limni tahrirlash': {
    'en': 'Edit education',
    'ru': 'Редактировать образование',
  },
  'Lavozim': {'en': 'Position', 'ru': 'Должность'},
  'Joylashuv': {'en': 'Location', 'ru': 'Местоположение'},
  'Boshlanish': {'en': 'Start', 'ru': 'Начало'},
  'Boshlanish yili': {'en': 'Start year', 'ru': 'Год начала'},
  'Tugash yili': {'en': 'End year', 'ru': 'Год окончания'},
  'Hozir': {'en': 'Present', 'ru': 'По настоящее время'},
  'Hozir ham ishlayman': {
    'en': 'I currently work here',
    'ru': 'Я всё ещё работаю здесь',
  },
  'O‘quv muassasasi': {
    'en': 'Educational institution',
    'ru': 'Учебное заведение',
  },
  'Daraja': {'en': 'Degree', 'ru': 'Степень'},
  'Yo‘nalish': {'en': 'Field of study', 'ru': 'Направление'},
  'Baho': {'en': 'Grade', 'ru': 'Оценка'},
  'Tahrirlash': {'en': 'Edit', 'ru': 'Редактировать'},
  'Qo‘shish': {'en': 'Add', 'ru': 'Добавить'},
  'Saqlandi.': {'en': 'Saved.', 'ru': 'Сохранено.'},
  'Saqlab bo‘lmadi.': {'en': 'Could not save.', 'ru': 'Не удалось сохранить.'},
  'O‘chirildi.': {'en': 'Deleted.', 'ru': 'Удалено.'},
  'O‘chirib bo‘lmadi.': {
    'en': 'Could not delete.',
    'ru': 'Не удалось удалить.',
  },
  'Fayl yuklandi.': {'en': 'File uploaded.', 'ru': 'Файл загружен.'},
  'Fayl yuklanmadi.': {
    'en': 'File could not be uploaded.',
    'ru': 'Не удалось загрузить файл.',
  },
  'Avatar yuklandi.': {
    'en': 'Avatar uploaded.',
    'ru': 'Фото профиля загружено.',
  },
  'Avatar yuklanmadi.': {
    'en': 'Avatar could not be uploaded.',
    'ru': 'Не удалось загрузить фото профиля.',
  },
  'Hisobot yuborildi. TARMOQDA jamoasi ko‘rib chiqadi.': {
    'en': 'Report sent. The TARMOQDA team will review it.',
    'ru': 'Жалоба отправлена. Команда TARMOQDA рассмотрит её.',
  },
  'Hisobotlar yuklanmoqda...': {
    'en': 'Loading reports...',
    'ru': 'Загрузка жалоб...',
  },
  'Hisobot yo‘q': {'en': 'No reports', 'ru': 'Жалоб нет'},
  'Firibgarlik': {'en': 'Scam', 'ru': 'Мошенничество'},
  'Noo‘rin kontent': {
    'en': 'Inappropriate content',
    'ru': 'Недопустимый контент',
  },
  'Takroriy e’lon': {'en': 'Duplicate listing', 'ru': 'Повторное объявление'},
  'Boshqa': {'en': 'Other', 'ru': 'Другое'},
  'Nima sababdan shikoyat qilyapsiz?': {
    'en': 'Why are you submitting a report?',
    'ru': 'Почему вы отправляете жалобу?',
  },
  'Kompaniya haqida': {'en': 'About the company', 'ru': 'О компании'},
  'Ochiq vakansiyalar': {'en': 'Open jobs', 'ru': 'Открытые вакансии'},
  'Ochiq vakansiya yo‘q': {'en': 'No open jobs', 'ru': 'Нет открытых вакансий'},
  'Tasdiqlangan kompaniya': {
    'en': 'Verified company',
    'ru': 'Проверенная компания',
  },
  'Kompaniyalar yuklanmoqda...': {
    'en': 'Loading companies...',
    'ru': 'Загрузка компаний...',
  },
  'Kompaniya topilmadi': {
    'en': 'Company not found',
    'ru': 'Компания не найдена',
  },
  'Kompaniya nomi': {'en': 'Company name', 'ru': 'Название компании'},
  'Ilova va akkaunt sozlamalarini boshqaring.': {
    'en': 'Manage app and account settings.',
    'ru': 'Управляйте настройками приложения и аккаунта.',
  },
  'Bildirishnomalar ro‘yxati': {
    'en': 'Notification list',
    'ru': 'Список уведомлений',
  },
  'Xavfsizlik qo‘llanmasi': {
    'en': 'Safety guide',
    'ru': 'Руководство по безопасности',
  },
  'Shartlar va maxfiylik': {
    'en': 'Terms and privacy',
    'ru': 'Условия и конфиденциальность',
  },
  'Keyingi versiyada qo‘shiladi': {
    'en': 'Coming in a future version',
    'ru': 'Будет добавлено в следующей версии',
  },
  'Til darhol yangilanadi': {
    'en': 'Language updates immediately',
    'ru': 'Язык меняется сразу',
  },
  'Tanlangan til shu qurilmada saqlanadi.': {
    'en': 'The selected language is saved on this device.',
    'ru': 'Выбранный язык сохраняется на этом устройстве.',
  },
  'Til sozlamasi saqlandi.': {
    'en': 'Language setting saved.',
    'ru': 'Настройка языка сохранена.',
  },
  'Bildirishnoma sozlamasi saqlandi.': {
    'en': 'Notification setting saved.',
    'ru': 'Настройка уведомлений сохранена.',
  },
  'Bu imkoniyat keyingi versiyada qo‘shiladi.': {
    'en': 'This feature will be added in a future version.',
    'ru': 'Эта функция будет добавлена в следующей версии.',
  },
  'Spam': {'en': 'Spam', 'ru': 'Спам'},
  'Noma’lum kompaniya': {'en': 'Unknown company', 'ru': 'Неизвестная компания'},
  'Nomsiz vakansiya': {'en': 'Untitled job', 'ru': 'Вакансия без названия'},
  'Hali xabar yo‘q': {'en': 'No messages yet', 'ru': 'Сообщений пока нет'},
  'Soha ko‘rsatilmagan': {
    'en': 'Industry not provided',
    'ru': 'Сфера не указана',
  },
  'Hajm ko‘rsatilmagan': {
    'en': 'Company size not provided',
    'ru': 'Размер компании не указан',
  },
  'Maosh ko‘rsatilmagan': {
    'en': 'Salary not provided',
    'ru': 'Зарплата не указана',
  },
  'Joylashuv ko‘rsatilmagan': {
    'en': 'Location not provided',
    'ru': 'Местоположение не указано',
  },
  'Format ko‘rsatilmagan': {
    'en': 'Format not provided',
    'ru': 'Формат не указан',
  },
  'Tur ko‘rsatilmagan': {'en': 'Type not provided', 'ru': 'Тип не указан'},
  'Tajriba ko‘rsatilmagan': {
    'en': 'Experience not provided',
    'ru': 'Опыт не указан',
  },
  'To‘liq stavka': {'en': 'Full-time', 'ru': 'Полная занятость'},
  'Yarim stavka': {'en': 'Part-time', 'ru': 'Частичная занятость'},
  'Shartnoma': {'en': 'Contract', 'ru': 'Контракт'},
  'Stajirovka': {'en': 'Internship', 'ru': 'Стажировка'},
  'Amaliyot': {'en': 'Internship', 'ru': 'Стажировка'},
  'Ofisda': {'en': 'On-site', 'ru': 'В офисе'},
  'Masofadan': {'en': 'Remote', 'ru': 'Удалённо'},
  'Gibrid': {'en': 'Hybrid', 'ru': 'Гибрид'},
  'Profil topilmadi': {'en': 'Profile not found', 'ru': 'Профиль не найден'},
  'Profil ma’lumotlarini yuklab bo‘lmadi.': {
    'en': 'Could not load profile details.',
    'ru': 'Не удалось загрузить данные профиля.',
  },
  'Profilni ko‘rish uchun tizimga kiring': {
    'en': 'Sign in to view your profile',
    'ru': 'Войдите, чтобы посмотреть профиль',
  },
  'Rezyume, aloqa va ish xohishlarini tahrirlash uchun akkaunt kerak.': {
    'en':
        'An account is required to edit your resume, contact details, and job preferences.',
    'ru':
        'Для редактирования резюме, контактов и пожеланий по работе нужен аккаунт.',
  },
  'Ism, lavozim, hudud va qisqa bio.': {
    'en': 'Name, position, region, and short bio.',
    'ru': 'Имя, должность, регион и краткая информация.',
  },
  'Telefon va professional havolalar.': {
    'en': 'Phone number and professional links.',
    'ru': 'Телефон и профессиональные ссылки.',
  },
  'Tajriba qo‘shilmagan': {
    'en': 'No experience added',
    'ru': 'Опыт не добавлен',
  },
  'Oldingi ish joylaringizni qo‘shing.': {
    'en': 'Add your previous workplaces.',
    'ru': 'Добавьте предыдущие места работы.',
  },
  'Ta’lim qo‘shilmagan': {
    'en': 'No education added',
    'ru': 'Образование не добавлено',
  },
  'Universitet, kurs yoki sertifikatlarni kiriting.': {
    'en': 'Add universities, courses, or certificates.',
    'ru': 'Добавьте университеты, курсы или сертификаты.',
  },
  'Tajribani o‘chirish': {'en': 'Delete experience', 'ru': 'Удалить опыт'},
  'Ta’limni o‘chirish': {'en': 'Delete education', 'ru': 'Удалить образование'},
  'Bu tajriba rezyumedan o‘chiriladi. Davom etasizmi?': {
    'en': 'This experience entry will be removed from your resume. Continue?',
    'ru': 'Эта запись об опыте будет удалена из резюме. Продолжить?',
  },
  'Bu ta’lim ma’lumoti rezyumedan o‘chiriladi. Davom etasizmi?': {
    'en': 'This education entry will be removed from your resume. Continue?',
    'ru': 'Эта запись об образовании будет удалена из резюме. Продолжить?',
  },
  'Ko‘nikma, til va qiziqishlarni chip sifatida kiriting.': {
    'en': 'Add skills, languages, and interests as chips.',
    'ru': 'Добавьте навыки, языки и интересы в виде тегов.',
  },
  'Tillar': {'en': 'Languages', 'ru': 'Языки'},
  'Qiziqishlar': {'en': 'Interests', 'ru': 'Интересы'},
  'Qiymat kiriting': {'en': 'Enter a value', 'ru': 'Введите значение'},
  'Masofaviy ishga ochiqman': {
    'en': 'I am open to remote work',
    'ru': 'Я открыт к удалённой работе',
  },
  'Soha': {'en': 'Field', 'ru': 'Сфера'},
  'Hudud': {'en': 'Region', 'ru': 'Регион'},
  'Format': {'en': 'Format', 'ru': 'Формат'},
  'Tug‘ilgan yil': {'en': 'Birth year', 'ru': 'Год рождения'},
  'Manzil': {'en': 'Address', 'ru': 'Адрес'},
  'Maqsad': {'en': 'Objective', 'ru': 'Цель'},
  'Tavsif': {'en': 'Description', 'ru': 'Описание'},
  'Rezyume fayli 5MB dan katta bo‘lmasligi kerak.': {
    'en': 'The resume file must not exceed 5MB.',
    'ru': 'Размер файла резюме не должен превышать 5 МБ.',
  },
  'Avatar fayli 6MB dan katta bo‘lmasligi kerak.': {
    'en': 'The avatar file must not exceed 6MB.',
    'ru': 'Размер фото профиля не должен превышать 6 МБ.',
  },
  'Fayl yuklash': {'en': 'Upload file', 'ru': 'Загрузить файл'},
  'Faylni almashtirish': {'en': 'Replace file', 'ru': 'Заменить файл'},
  'Yuklangan': {'en': 'Uploaded', 'ru': 'Загружен'},
  'Yuklanmagan': {'en': 'Not uploaded', 'ru': 'Не загружен'},
  'PDF, DOC yoki DOCX faylni yuklang. Maksimal hajm 5MB.': {
    'en': 'Upload a PDF, DOC, or DOCX file. Maximum size: 5MB.',
    'ru': 'Загрузите файл PDF, DOC или DOCX. Максимальный размер: 5 МБ.',
  },
  'CV parsing yo‘q': {
    'en': 'No CV parsing',
    'ru': 'Без автоматического разбора резюме',
  },
  'Bu bosqichda fayl faqat yuklanadi yoki almashtiriladi. Avtomatik tahlil qo‘shilmagan.': {
    'en':
        'At this stage, the file is only uploaded or replaced. Automatic parsing is not included.',
    'ru':
        'На этом этапе файл только загружается или заменяется. Автоматический разбор не поддерживается.',
  },
  'Akkaunt va sessiya ma’lumotlarini ko‘rish uchun kiring.': {
    'en': 'Sign in to view account and session details.',
    'ru': 'Войдите, чтобы посмотреть данные аккаунта и сессии.',
  },
  'Mobil sessiyangiz xavfsiz saqlanadi.': {
    'en': 'Your mobile session is stored securely.',
    'ru': 'Ваша мобильная сессия хранится безопасно.',
  },
  'Sessiya xavfsizligi': {
    'en': 'Session security',
    'ru': 'Безопасность сессии',
  },
  'Kirish tokenlari qurilmaning xavfsiz xotirasida saqlanadi. Parol saqlanmaydi.': {
    'en':
        'Sign-in tokens are stored in secure device storage. Your password is not saved.',
    'ru':
        'Токены входа хранятся в защищённом хранилище устройства. Пароль не сохраняется.',
  },
  'Hisobni o‘chirish': {'en': 'Delete account', 'ru': 'Удалить аккаунт'},
  'Qo‘llab-quvvatlash': {'en': 'Support', 'ru': 'Поддержка'},
  'Tez-tez so‘raladigan savollar': {
    'en': 'Frequently asked questions',
    'ru': 'Частые вопросы',
  },
  'Bog‘lanish': {'en': 'Contact us', 'ru': 'Связаться'},
  'Muammo haqida xabar berish': {
    'en': 'Report a problem',
    'ru': 'Сообщить о проблеме',
  },
  'Xavfsizlik qo‘llanmasini ochish': {
    'en': 'Open the safety guide',
    'ru': 'Открыть руководство по безопасности',
  },
  'Telegram yordam': {'en': 'Telegram support', 'ru': 'Помощь в Telegram'},
  'Support bilan bog‘lanish': {
    'en': 'Contact support',
    'ru': 'Связаться с поддержкой',
  },
  'Vakansiyani qanday saqlayman?': {
    'en': 'How do I save a job?',
    'ru': 'Как сохранить вакансию?',
  },
  'Vakansiya kartasidagi saqlash belgisini bosing.': {
    'en': 'Tap the save icon on the job card.',
    'ru': 'Нажмите значок сохранения на карточке вакансии.',
  },
  'Arizalarim qayerda?': {
    'en': 'Where are my applications?',
    'ru': 'Где мои отклики?',
  },
  'Profil yoki bosh sahifadagi Arizalar bo‘limida.': {
    'en': 'In the Applications section on Profile or Home.',
    'ru': 'В разделе откликов в профиле или на главной.',
  },
  'Tasdiqlangan kompaniya nima?': {
    'en': 'What is a verified company?',
    'ru': 'Что такое проверенная компания?',
  },
  'Tekshiruvdan o‘tgan kompaniya profili.': {
    'en': 'A company profile that passed verification.',
    'ru': 'Профиль компании, прошедший проверку.',
  },
  'Muhim eslatma': {'en': 'Important reminder', 'ru': 'Важное напоминание'},
  'Shubhali holatlarda TARMOQDA orqali xabar qiling.': {
    'en': 'Report suspicious activity through TARMOQDA.',
    'ru': 'Сообщайте о подозрительных ситуациях через TARMOQDA.',
  },
  'Siz hali shikoyat yubormagansiz.': {
    'en': 'You have not submitted any reports yet.',
    'ru': 'Вы ещё не отправляли жалобы.',
  },
  'Sozlamalar yuklanmoqda...': {
    'en': 'Loading settings...',
    'ru': 'Загрузка настроек...',
  },
  'Serverda vaqtinchalik muammo bor. Keyinroq urinib ko‘ring.': {
    'en': 'The server is temporarily unavailable. Please try again later.',
    'ru': 'Временная проблема на сервере. Попробуйте позже.',
  },
  'So‘rov bajarilmadi. Internet aloqasini tekshirib ko‘ring.': {
    'en': 'The request failed. Check your internet connection.',
    'ru': 'Не удалось выполнить запрос. Проверьте подключение к интернету.',
  },
  'So‘rov bajarilmadi. Internet aloqasini tekshiring.': {
    'en': 'The request failed. Check your internet connection.',
    'ru': 'Не удалось выполнить запрос. Проверьте подключение к интернету.',
  },
  'Sessiya muddati tugagan. Qayta tizimga kiring.': {
    'en': 'Your session expired. Please sign in again.',
    'ru': 'Срок сессии истёк. Войдите снова.',
  },
  'Telefon raqam yoki parol noto‘g‘ri.': {
    'en': 'The phone number or password is incorrect.',
    'ru': 'Неверный номер телефона или пароль.',
  },
  'So‘rovlar ko‘payib ketdi. Birozdan keyin urinib ko‘ring.': {
    'en': 'Too many requests. Please try again shortly.',
    'ru': 'Слишком много запросов. Попробуйте немного позже.',
  },
  'Server javobi kutilgan formatda emas.': {
    'en': 'The server response has an unexpected format.',
    'ru': 'Ответ сервера имеет неожиданный формат.',
  },
  'Bu username band bo‘lishi mumkin.': {
    'en': 'This username may already be taken.',
    'ru': 'Возможно, это имя пользователя уже занято.',
  },
  'Telefon raqamni to‘g‘ri kiriting.': {
    'en': 'Enter a valid phone number.',
    'ru': 'Введите корректный номер телефона.',
  },
  'Parol kamida 8 ta belgi bo‘lsin.': {
    'en': 'The password must contain at least 8 characters.',
    'ru': 'Пароль должен содержать не менее 8 символов.',
  },
  'Username kamida 3 ta belgi bo‘lsin.': {
    'en': 'The username must contain at least 3 characters.',
    'ru': 'Имя пользователя должно содержать не менее 3 символов.',
  },
  'Username bo‘sh.': {
    'en': 'Username is available.',
    'ru': 'Имя пользователя доступно.',
  },
  'Bu username band yoki noto‘g‘ri.': {
    'en': 'This username is taken or invalid.',
    'ru': 'Это имя пользователя занято или некорректно.',
  },
  '6 xonali tasdiqlash kodini kiriting.': {
    'en': 'Enter the 6-digit verification code.',
    'ru': 'Введите 6-значный код подтверждения.',
  },
  'Parollar mos va kamida 8 ta belgi bo‘lishi kerak.': {
    'en': 'Passwords must match and contain at least 8 characters.',
    'ru': 'Пароли должны совпадать и содержать не менее 8 символов.',
  },
  'So‘nggi faollik': {'en': 'Recent activity', 'ru': 'Последняя активность'},
  'Hozircha yangi faollik yo‘q.': {
    'en': 'No new activity yet.',
    'ru': 'Новой активности пока нет.',
  },
  'Profil to‘ldirilishi': {
    'en': 'Profile completion',
    'ru': 'Заполнение профиля',
  },
  'To‘liq profil ish beruvchilar e’tiborini ko‘proq tortadi.': {
    'en': 'A complete profile gets more attention from employers.',
    'ru': 'Полный профиль привлекает больше внимания работодателей.',
  },
  'Filtrlarni tozalash': {'en': 'Clear filters', 'ru': 'Сбросить фильтры'},
  'Yoqqan ishlaringizni shu yerda saqlab boring.': {
    'en': 'Keep the jobs you like saved here.',
    'ru': 'Сохраняйте понравившиеся вакансии здесь.',
  },
  'Rezyume va ish xohishlaringizni boshqaring.': {
    'en': 'Manage your resume and job preferences.',
    'ru': 'Управляйте резюме и предпочтениями по работе.',
  },
  'Hali to‘ldirilmagan': {'en': 'Not filled in yet', 'ru': 'Пока не заполнено'},
  'Masofaviy': {'en': 'Remote', 'ru': 'Удалённо'},
  'Fayl yuklangan. Yangi fayl yuklasangiz, u almashtiriladi.': {
    'en': 'A file has been uploaded. Uploading a new file will replace it.',
    'ru': 'Файл загружен. При загрузке нового файла он будет заменён.',
  },
  'PDF, DOC yoki DOCX fayl yuklang. Maksimal hajm 5MB.': {
    'en': 'Upload a PDF, DOC, or DOCX file. Maximum size: 5MB.',
    'ru': 'Загрузите файл PDF, DOC или DOCX. Максимальный размер: 5 МБ.',
  },
  'Bu amal uchun akkauntingizga kirishingiz kerak.': {
    'en': 'You need to sign in to perform this action.',
    'ru': 'Для этого действия необходимо войти в аккаунт.',
  },
  'Bu ariza faol jarayondan olib tashlanadi. Davom etasizmi?': {
    'en': 'This application will be removed from the active process. Continue?',
    'ru': 'Этот отклик будет удалён из активного процесса. Продолжить?',
  },
  'Tasdiqlash kodi yuborildi.': {
    'en': 'Verification code sent.',
    'ru': 'Код подтверждения отправлен.',
  },
  'Kod tasdiqlandi.': {'en': 'Code verified.', 'ru': 'Код подтверждён.'},
  'Telefon raqam tasdiqlandi.': {
    'en': 'Phone number verified.',
    'ru': 'Номер телефона подтверждён.',
  },
  'Akkaunt yaratildi. Endi tizimga kiring.': {
    'en': 'Account created. You can now sign in.',
    'ru': 'Аккаунт создан. Теперь войдите.',
  },
  'Tizimga muvaffaqiyatli kirdingiz.': {
    'en': 'You signed in successfully.',
    'ru': 'Вы успешно вошли.',
  },
  'Parolni tiklash kodi yuborildi.': {
    'en': 'Password reset code sent.',
    'ru': 'Код восстановления пароля отправлен.',
  },
  'Parol yangilandi. Endi tizimga kiring.': {
    'en': 'Password updated. You can now sign in.',
    'ru': 'Пароль обновлён. Теперь войдите.',
  },
  'Avval telefon raqamni kiriting.': {
    'en': 'Enter your phone number first.',
    'ru': 'Сначала введите номер телефона.',
  },
  'Avval telefon raqamni tasdiqlang.': {
    'en': 'Verify your phone number first.',
    'ru': 'Сначала подтвердите номер телефона.',
  },
  'Arizangiz muvaffaqiyatli yuborildi.': {
    'en': 'Your application was sent successfully.',
    'ru': 'Ваш отклик успешно отправлен.',
  },
  'Arizangiz profil va rezyume ma’lumotlaringiz bilan yuboriladi.': {
    'en': 'Your application will be sent with your profile and resume details.',
    'ru': 'Отклик будет отправлен с данными профиля и резюме.',
  },
  'Bu vakansiyada qo‘shimcha savollar yo‘q.': {
    'en': 'This job has no additional questions.',
    'ru': 'Для этой вакансии нет дополнительных вопросов.',
  },
  'Bu vakansiyaga ariza allaqachon yuborilgan.': {
    'en': 'You have already applied to this job.',
    'ru': 'Вы уже откликнулись на эту вакансию.',
  },
  'Ariza yuborish uchun vakansiya ma’lumoti kerak.': {
    'en': 'Job details are required to apply.',
    'ru': 'Для отклика нужны данные вакансии.',
  },
  'Arizalarni ko‘rish uchun tizimga qayta kiring.': {
    'en': 'Sign in again to view applications.',
    'ru': 'Войдите снова, чтобы посмотреть отклики.',
  },
  'Ariza yuborish uchun tizimga qayta kiring.': {
    'en': 'Sign in again to apply.',
    'ru': 'Войдите снова, чтобы откликнуться.',
  },
  'Arizani ko‘rish uchun tizimga qayta kiring.': {
    'en': 'Sign in again to view the application.',
    'ru': 'Войдите снова, чтобы посмотреть отклик.',
  },
  'Profilni tahrirlash uchun tizimga qayta kiring.': {
    'en': 'Sign in again to edit your profile.',
    'ru': 'Войдите снова, чтобы редактировать профиль.',
  },
  'Xabar yuborish uchun tizimga kiring.': {
    'en': 'Sign in to send messages.',
    'ru': 'Войдите, чтобы отправлять сообщения.',
  },
  'Hisobot yuborish uchun tizimga kiring.': {
    'en': 'Sign in to submit a report.',
    'ru': 'Войдите, чтобы отправить жалобу.',
  },
  'Hisobotlaringizni ko‘rish uchun tizimga kiring.': {
    'en': 'Sign in to view your reports.',
    'ru': 'Войдите, чтобы посмотреть свои жалобы.',
  },
  'Vakansiya yuklanmadi. Internet aloqasini tekshiring.': {
    'en': 'Could not load the job. Check your internet connection.',
    'ru': 'Не удалось загрузить вакансию. Проверьте подключение к интернету.',
  },
  'Ishlar yuklanmadi. Internet aloqasini tekshiring.': {
    'en': 'Could not load jobs. Check your internet connection.',
    'ru': 'Не удалось загрузить вакансии. Проверьте подключение к интернету.',
  },
  'Xabarlarni yuklab bo‘lmadi. Internet aloqasini tekshiring.': {
    'en': 'Could not load messages. Check your internet connection.',
    'ru': 'Не удалось загрузить сообщения. Проверьте подключение к интернету.',
  },
  'Bildirishnomalarni yuklab bo‘lmadi. Internet aloqasini tekshiring.': {
    'en': 'Could not load notifications. Check your internet connection.',
    'ru':
        'Не удалось загрузить уведомления. Проверьте подключение к интернету.',
  },
  'Hisobotlar yuklanmadi. Internet aloqasini tekshiring.': {
    'en': 'Could not load reports. Check your internet connection.',
    'ru': 'Не удалось загрузить жалобы. Проверьте подключение к интернету.',
  },
  'Kompaniyalarni yuklab bo‘lmadi. Internet aloqasini tekshiring.': {
    'en': 'Could not load companies. Check your internet connection.',
    'ru': 'Не удалось загрузить компании. Проверьте подключение к интернету.',
  },
  'Kompaniya ma’lumotlari yuklanmadi. Internet aloqasini tekshiring.': {
    'en': 'Could not load company details. Check your internet connection.',
    'ru':
        'Не удалось загрузить данные компании. Проверьте подключение к интернету.',
  },
  'Sozlama xatosi': {'en': 'Settings error', 'ru': 'Ошибка настроек'},
  'Suhbat xatosi': {'en': 'Conversation error', 'ru': 'Ошибка диалога'},
  'Bildirishnoma xatosi': {
    'en': 'Notification error',
    'ru': 'Ошибка уведомлений',
  },
  'Xabarlarni yangilab bo‘lmadi': {
    'en': 'Could not refresh messages',
    'ru': 'Не удалось обновить сообщения',
  },
  'Shaxsiy tavsiyalar uchun': {
    'en': 'For personalized recommendations',
    'ru': 'Для персональных рекомендаций',
  },
  'Vakansiyalarni mehmon sifatida ko‘ring yoki tavsiyalar uchun tizimga kiring.': {
    'en': 'Browse jobs as a guest or sign in for recommendations.',
    'ru':
        'Просматривайте вакансии как гость или войдите для получения рекомендаций.',
  },
  'Yuborilgan arizalarni kuzatish': {
    'en': 'Track submitted applications',
    'ru': 'Отслеживать отправленные отклики',
  },
  'Rejalashtirilgan suhbatlar': {
    'en': 'Scheduled interviews',
    'ru': 'Запланированные собеседования',
  },
  'TARMOQDA yangiliklari va eslatmalari': {
    'en': 'TARMOQDA updates and reminders',
    'ru': 'Новости и напоминания TARMOQDA',
  },
  'Ish qidirishda xavfsizlik qoidalari': {
    'en': 'Job search safety guidelines',
    'ru': 'Правила безопасного поиска работы',
  },
  'Yuborilgan shikoyatlar holati': {
    'en': 'Status of submitted reports',
    'ru': 'Статус отправленных жалоб',
  },
  'Til, akkaunt va yordam bo‘limlari': {
    'en': 'Language, account, and help sections',
    'ru': 'Разделы языка, аккаунта и помощи',
  },
  'Headline qo‘shilmagan': {
    'en': 'Headline not added',
    'ru': 'Заголовок не добавлен',
  },
  'Aloqa ma’lumotlari qo‘shilmagan': {
    'en': 'Contact details not added',
    'ru': 'Контактные данные не добавлены',
  },
  'Kompaniya haqida ma’lumot ko‘rsatilmagan.': {
    'en': 'Company information not provided.',
    'ru': 'Информация о компании не указана.',
  },
  'Foydalanuvchi': {'en': 'User', 'ru': 'Пользователь'},
  'Tasdiqlash kutilmoqda': {
    'en': 'Verification pending',
    'ru': 'Ожидает проверки',
  },
  'Ma’lumot yetarli emas': {
    'en': 'Insufficient information',
    'ru': 'Недостаточно информации',
  },
  'Pasport yoki karta ma’lumotlarini begonalarga yubormang.': {
    'en': 'Do not send passport or card details to strangers.',
    'ru': 'Не отправляйте паспортные данные или данные карты незнакомым людям.',
  },
  'Shubhali ish beruvchini TARMOQDA orqali xabar qiling.': {
    'en': 'Report suspicious employers through TARMOQDA.',
    'ru': 'Сообщайте о подозрительных работодателях через TARMOQDA.',
  },
  'Tasdiqlangan kompaniyalarga ustunlik bering.': {
    'en': 'Prioritize verified companies.',
    'ru': 'Отдавайте предпочтение проверенным компаниям.',
  },
  'Bu kompaniya TARMOQDA tomonidan tekshiruvdan o‘tgan.': {
    'en': 'This company has been verified by TARMOQDA.',
    'ru': 'Эта компания проверена TARMOQDA.',
  },
  'Ehtiyot bo‘ling': {'en': 'Be careful', 'ru': 'Будьте осторожны'},
  'Kompaniya tasdiqlanmagan bo‘lsa, pul to‘lash yoki maxfiy ma’lumot yuborishdan saqlaning.': {
    'en':
        'If the company is not verified, avoid payments or sharing sensitive information.',
    'ru':
        'Если компания не проверена, не переводите деньги и не отправляйте конфиденциальные данные.',
  },
  'Hech qachon ishga kirish uchun pul to‘lamang va karta ma’lumotlarini begonalarga yubormang.': {
    'en': 'Never pay money to get a job or share card details with strangers.',
    'ru':
        'Никогда не платите за трудоустройство и не отправляйте данные карты незнакомым людям.',
  },
};
