import 'package:flutter_test/flutter_test.dart';
import 'package:image_processing/features/image_editor/domain/entities/filter_type.dart';
import 'package:image_processing/features/image_editor/domain/entities/image_entity.dart';
import 'package:image_processing/features/image_editor/domain/repositories/image_repository.dart';
import 'package:image_processing/features/image_editor/domain/usecases/apply_grayscale.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'apply_grayscale_test.mocks.dart';

// Generate mock for ImageRepository
@GenerateMocks([ImageRepository])
void main() {
  late ApplyGrayscaleUseCase useCase;
  late MockImageRepository mockRepository;

  setUp(() {
    mockRepository = MockImageRepository();
    useCase = ApplyGrayscaleUseCase(mockRepository);
  });

  group('ApplyGrayscaleUseCase', () {
    const testImagePath = '/path/to/test/image.jpg';
    final testImageEntity = ImageEntity(
      id: 'test-id',
      path: '/path/to/grayscale/image.jpg',
      width: 1920,
      height: 1080,
      sizeBytes: 500000,
      appliedFilters: ['Grayscale'],
    );

    test('should apply grayscale filter through repository', () async {
      // Arrange
      when(mockRepository.applyFilter(
        imagePath: anyNamed('imagePath'),
        filter: anyNamed('filter'),
        parameters: anyNamed('parameters'),
      )).thenAnswer((_) async => testImageEntity);

      // Act
      final result = await useCase.execute(testImagePath);

      // Assert
      expect(result, equals(testImageEntity));
      verify(mockRepository.applyFilter(
        imagePath: testImagePath,
        filter: FilterType.grayscale,
      )).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return image entity with grayscale in applied filters', () async {
      // Arrange
      when(mockRepository.applyFilter(
        imagePath: anyNamed('imagePath'),
        filter: anyNamed('filter'),
        parameters: anyNamed('parameters'),
      )).thenAnswer((_) async => testImageEntity);

      // Act
      final result = await useCase.execute(testImagePath);

      // Assert
      expect(result.appliedFilters, contains('Grayscale'));
    });

    test('should throw exception when repository fails', () async {
      // Arrange
      when(mockRepository.applyFilter(
        imagePath: anyNamed('imagePath'),
        filter: anyNamed('filter'),
        parameters: anyNamed('parameters'),
      )).thenThrow(Exception('Failed to apply filter'));

      // Act & Assert
      expect(
        () => useCase.execute(testImagePath),
        throwsException,
      );
    });
  });
}

