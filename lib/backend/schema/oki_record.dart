import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OkiRecord extends FirestoreRecord {
  OkiRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "ses" field.
  String? _ses;
  String get ses => _ses ?? '';
  bool hasSes() => _ses != null;

  void _initializeFields() {
    _ses = snapshotData['ses'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('oki');

  static Stream<OkiRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => OkiRecord.fromSnapshot(s));

  static Future<OkiRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => OkiRecord.fromSnapshot(s));

  static OkiRecord fromSnapshot(DocumentSnapshot snapshot) => OkiRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static OkiRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      OkiRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'OkiRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is OkiRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createOkiRecordData({
  String? ses,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'ses': ses,
    }.withoutNulls,
  );

  return firestoreData;
}

class OkiRecordDocumentEquality implements Equality<OkiRecord> {
  const OkiRecordDocumentEquality();

  @override
  bool equals(OkiRecord? e1, OkiRecord? e2) {
    return e1?.ses == e2?.ses;
  }

  @override
  int hash(OkiRecord? e) => const ListEquality().hash([e?.ses]);

  @override
  bool isValidKey(Object? o) => o is OkiRecord;
}
