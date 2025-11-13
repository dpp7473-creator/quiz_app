// data/models/category_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/category.dart';

part 'category_model.freezed.dart';
part 'category_model.g.dart';

@freezed
class CategoryModel with _$CategoryModel {
  const factory CategoryModel({
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'quiz_count') required int quizCount,
    @JsonKey(name: 'icon') required String icon,
  }) = _CategoryModel;

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  factory CategoryModel.fromEntity(Category entity) {
    return CategoryModel(
      name: entity.name,
      quizCount: entity.quizCount,
      icon: entity.icon,
    );
  }
}

extension CategoryModelX on CategoryModel {
  Category toEntity() {
    return Category(
      name: name,
      quizCount: quizCount,
      icon: icon,
    );
  }

}