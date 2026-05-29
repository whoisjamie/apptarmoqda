import 'package:flutter_test/flutter_test.dart';
import 'package:tarmoqda_candidate/features/messaging/data/models/conversation_dto.dart';
import 'package:tarmoqda_candidate/features/messaging/data/models/message_dto.dart';
import 'package:tarmoqda_candidate/features/messaging/data/models/send_message_request_dto.dart';
import 'package:tarmoqda_candidate/features/notifications/data/models/notification_dto.dart';
import 'package:tarmoqda_candidate/features/notifications/data/models/notifications_response_dto.dart';

void main() {
  group('ConversationDto', () {
    test('parses missing fields with safe defaults', () {
      final dto = ConversationDto.fromJson(<String, dynamic>{});

      expect(dto.id, isEmpty);
      expect(dto.title, 'Suhbat');
      expect(dto.unreadCount, 0);
      expect(dto.messages, isEmpty);
    });

    test('parses lastMessage object and unread list', () {
      final dto = ConversationDto.fromJson({
        '_id': 'c1',
        'participants': [
          {'name': 'Uzum Market'},
        ],
        'jobTitle': 'Android Developer',
        'lastMessage': {'_id': 'm1', 'text': 'Salom', 'senderName': 'HR'},
        'unread': ['m1', 'm2'],
      });

      expect(dto.id, 'c1');
      expect(dto.title, 'Uzum Market');
      expect(dto.lastMessagePreview, 'Salom');
      expect(dto.unreadCount, 2);
      expect(dto.messages, hasLength(1));
    });
  });

  group('MessageDto', () {
    test('parses string, object, and null safely', () {
      expect(MessageDto.fromJson('Oddiy xabar').text, 'Oddiy xabar');
      expect(MessageDto.fromJson({'body': 'Body xabar'}).text, 'Body xabar');
      expect(MessageDto.fromJson(null).text, isEmpty);
    });
  });

  group('SendMessageRequestDto', () {
    test('serializes only supported message fields', () {
      final json = const SendMessageRequestDto(text: 'Hello').toJson();

      expect(json, {
        'text': 'Hello',
        'messageType': 'text',
        'metadata': <String, dynamic>{},
      });
    });
  });

  group('NotificationDto', () {
    test('parses read values defensively', () {
      expect(NotificationDto.fromJson({'read': true}).isRead, isTrue);
      expect(NotificationDto.fromJson({'read': 1}).isRead, isTrue);
      expect(NotificationDto.fromJson({'read': 'read'}).isRead, isTrue);
      expect(NotificationDto.fromJson({'read': false}).isRead, isFalse);
    });
  });

  group('NotificationsResponseDto', () {
    test('parses list and total fallback', () {
      final dto = NotificationsResponseDto.fromJson({
        'notifications': [
          {'_id': 'n1', 'title': 'Yangi xabar'},
        ],
      });

      expect(dto.notifications, hasLength(1));
      expect(dto.total, 1);
      expect(dto.toDomainList().single.title, 'Yangi xabar');
    });
  });
}
