import 'package:collection/collection.dart';

enum ChoiceOfPreparation {
  spicy,
  classic,
  handmade,
}

extension FFEnumExtensions<T extends Enum> on T {
  String serialize() => name;
}

extension FFEnumListExtensions<T extends Enum> on Iterable<T> {
  T? deserialize(String? value) =>
      firstWhereOrNull((e) => e.serialize() == value);
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (ChoiceOfPreparation):
      return ChoiceOfPreparation.values.deserialize(value) as T?;
    default:
      return null;
  }
}
