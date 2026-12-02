import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class UserDataExportService {
  UserDataExportService({required FirebaseFirestore firestore})
    : _firestore = firestore;

  static const _collectionNames = [
    'figures',
    'places',
    'renfos',
    'trainingDone',
    'trainingPlanned',
    'journalEntries',
    'renfoDone',
    'generalNote',
    'weeklyActivities',
  ];

  final FirebaseFirestore _firestore;

  Future<Map<String, dynamic>> exportUserData(String userId) async {
    final userDocument = _firestore.collection('users').doc(userId);
    final results = await Future.wait([
      userDocument.get(),
      ..._collectionNames.map((name) => userDocument.collection(name).get()),
    ]);
    final rootSnapshot =
        results.first as DocumentSnapshot<Map<String, dynamic>>;
    final collections = <String, dynamic>{};

    for (var index = 0; index < _collectionNames.length; index++) {
      final snapshot =
          results[index + 1] as QuerySnapshot<Map<String, dynamic>>;
      collections[_collectionNames[index]] = snapshot.docs
          .map(
            (document) => {
              'id': document.id,
              'data': _toJsonValue(document.data()),
            },
          )
          .toList();
    }

    return {
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
      'userId': userId,
      'userDocument': rootSnapshot.exists
          ? _toJsonValue(rootSnapshot.data())
          : null,
      'collections': collections,
    };
  }

  dynamic _toJsonValue(dynamic value) {
    if (value == null || value is String || value is num || value is bool) {
      return value;
    }
    if (value is Timestamp) return value.toDate().toUtc().toIso8601String();
    if (value is DateTime) return value.toUtc().toIso8601String();
    if (value is GeoPoint) {
      return {'latitude': value.latitude, 'longitude': value.longitude};
    }
    if (value is DocumentReference) return value.path;
    if (value is Blob) return {'base64': base64Encode(value.bytes)};
    if (value is Map) {
      return value.map(
        (key, nestedValue) =>
            MapEntry(key.toString(), _toJsonValue(nestedValue)),
      );
    }
    if (value is Iterable) return value.map(_toJsonValue).toList();
    return value.toString();
  }
}
