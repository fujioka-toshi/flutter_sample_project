import 'package:flutter_api_sample/data/models/post_dto.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PostDto', () {
    test('fromJson が JSON を正しくパースする', () {
      final dto = PostDto.fromJson({
        'id': 1,
        'userId': 10,
        'title': 'test title',
        'body': 'test body',
      });

      expect(dto.id, 1);
      expect(dto.userId, 10);
      expect(dto.title, 'test title');
      expect(dto.body, 'test body');
    });

    test('toEntity が Post エンティティに変換する', () {
      const dto = PostDto(
        id: 2,
        userId: 20,
        title: 'entity title',
        body: 'entity body',
      );

      final entity = dto.toEntity();

      expect(entity.id, 2);
      expect(entity.userId, 20);
      expect(entity.title, 'entity title');
      expect(entity.body, 'entity body');
    });
  });
}
