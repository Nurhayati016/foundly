import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/lost_item_model.dart';
import '../models/found_item_model.dart';

class DatabaseService {
  static final List<LostItemModel> lostItems = [];
  static final List<FoundItemModel> foundItems = [];

  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Initialize in-memory lists from Firestore. Call once after Firebase init.
  static Future<void> init() async {
    try {
      final lostSnap = await _db.collection('lost_items').get();
      lostItems.clear();
      for (final doc in lostSnap.docs) {
        final map = doc.data();
        lostItems.add(LostItemModel.fromMap(map));
      }

      final foundSnap = await _db.collection('found_items').get();
      foundItems.clear();
      for (final doc in foundSnap.docs) {
        final map = doc.data();
        foundItems.add(FoundItemModel.fromMap(map));
      }
    } catch (e) {
      // ignore errors but keep local lists available
      // In production, report/log this error.
    }
  }

  // LOST ITEMS
  static Future<void> addLostItem(LostItemModel item) async {
    LostItemModel newItem = item;

    lostItems.add(newItem);
    try {
      await _db.collection('lost_items').doc(newItem.id).set(newItem.toMap());
    } catch (e) {
      // ignore write errors for now
    }
  }

  static Future<void> deleteLostItem(String id) async {
    lostItems.removeWhere((item) => item.id == id);
    try {
      await _db.collection('lost_items').doc(id).delete();
    } catch (_) {
      // ignore delete errors for now
    }
  }

  static List<LostItemModel> getLostItems() {
    return lostItems;
  }

  // FOUND ITEMS
  static Future<void> addFoundItem(FoundItemModel item) async {
    FoundItemModel newItem = item;

    foundItems.add(newItem);
    try {
      await _db.collection('found_items').doc(newItem.id).set(newItem.toMap());
    } catch (e) {
      // ignore
    }
  }

  static Future<void> deleteFoundItem(String id) async {
    foundItems.removeWhere((item) => item.id == id);
    try {
      await _db.collection('found_items').doc(id).delete();
    } catch (_) {
      // ignore
    }
  }

  static List<FoundItemModel> getFoundItems() {
    return foundItems;
  }
}
