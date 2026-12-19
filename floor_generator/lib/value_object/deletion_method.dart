import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:floor_generator/value_object/change_method.dart';
import 'package:floor_generator/value_object/entity.dart';

class DeletionMethod extends ChangeMethod {
  DeletionMethod(
    MethodElement methodElement,
    String name,
    DartType returnType,
    DartType flattenedReturnType,
    FormalParameterElement parameterElement,
    Entity entity,
  ) : super(
        methodElement,
        name,
        returnType,
        flattenedReturnType,
        parameterElement,
        entity,
      );

  @override
  String toString() {
    return 'DeletionMethod{methodElement: $methodElement, name: $name, returnType: $returnType, flattenedReturnType: $flattenedReturnType, parameterElement: $parameterElement, entity: $entity}';
  }
}
