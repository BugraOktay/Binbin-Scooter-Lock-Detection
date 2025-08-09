// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OkiStruct extends FFFirebaseStruct {
  OkiStruct({
    double? tam,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _tam = tam,
        super(firestoreUtilData);

  // "tam" field.
  double? _tam;
  double get tam => _tam ?? 0.0;
  set tam(double? val) => _tam = val;

  void incrementTam(double amount) => tam = tam + amount;

  bool hasTam() => _tam != null;

  static OkiStruct fromMap(Map<String, dynamic> data) => OkiStruct(
        tam: castToType<double>(data['tam']),
      );

  static OkiStruct? maybeFromMap(dynamic data) =>
      data is Map ? OkiStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'tam': _tam,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'tam': serializeParam(
          _tam,
          ParamType.double,
        ),
      }.withoutNulls;

  static OkiStruct fromSerializableMap(Map<String, dynamic> data) => OkiStruct(
        tam: deserializeParam(
          data['tam'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'OkiStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is OkiStruct && tam == other.tam;
  }

  @override
  int get hashCode => const ListEquality().hash([tam]);
}

OkiStruct createOkiStruct({
  double? tam,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    OkiStruct(
      tam: tam,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

OkiStruct? updateOkiStruct(
  OkiStruct? oki, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    oki
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addOkiStructData(
  Map<String, dynamic> firestoreData,
  OkiStruct? oki,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (oki == null) {
    return;
  }
  if (oki.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue && oki.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final okiData = getOkiFirestoreData(oki, forFieldValue);
  final nestedData = okiData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = oki.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getOkiFirestoreData(
  OkiStruct? oki, [
  bool forFieldValue = false,
]) {
  if (oki == null) {
    return {};
  }
  final firestoreData = mapToFirestore(oki.toMap());

  // Add any Firestore field values
  oki.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getOkiListFirestoreData(
  List<OkiStruct>? okis,
) =>
    okis?.map((e) => getOkiFirestoreData(e, true)).toList() ?? [];
