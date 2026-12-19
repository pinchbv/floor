import 'package:analyzer/dart/constant/value.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:source_gen/source_gen.dart';

extension DartTypeChecker on DartType {
  /// Whether this [DartType] is either
  /// - String
  /// - bool
  /// - int
  /// - double
  /// - Uint8List
  bool get isDefaultSqlType {
    return const TypeChecker.any([
      _stringTypeChecker,
      _boolTypeChecker,
      _intTypeChecker,
      _doubleTypeChecker,
      _uint8ListTypeChecker,
    ]).isExactlyType(this);
  }

  bool get isEnumType => element is EnumElement;

  bool get isUint8List => _uint8ListTypeChecker.isExactlyType(this);
}

extension StreamTypeChecker on DartType {
  bool get isStream =>
      !(this is VoidType) && _streamTypeChecker.isExactlyType(this);
}

extension FlattenUtil on DartType {
  DartType flatten() {
    return (this as ParameterizedType).typeArguments.first;
  }
}

extension AnnotationChecker on Element {
  bool hasAnnotation(Type type) {
    return _typeChecker(type).hasAnnotationOfExact(this);
  }

  /// Returns the first annotation object found of [type]
  /// or `null` if annotation of [type] not found
  DartObject? getAnnotation(Type type) {
    return _typeChecker(type).firstAnnotationOfExact(this);
  }
}

TypeChecker _typeChecker(Type type) =>
    TypeChecker.typeNamed(type, inPackage: 'floor_annotation');

const _stringTypeChecker = TypeChecker.fromUrl('dart:core#String');

const _boolTypeChecker = TypeChecker.fromUrl('dart:core#bool');

const _intTypeChecker = TypeChecker.fromUrl('dart:core#int');

const _doubleTypeChecker = TypeChecker.fromUrl('dart:core#double');

const _uint8ListTypeChecker = TypeChecker.fromUrl('dart:typed_data#Uint8List');

const _streamTypeChecker = TypeChecker.fromUrl('dart:async#Stream');
