import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/post.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Collection name
  final String _collection = 'posts';

  // Get stream of posts (visible to everyone)
  Stream<List<Post>> getPosts() {
    return _db.collection(_collection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Post.fromFirestore(doc))
            .toList());
  }

  // Add post
  Future<void> addPost(Post post) {
    return _db.collection(_collection).add(post.toFirestore());
  }

  // Update post
  Future<void> updatePost(Post post) {
    return _db.collection(_collection).doc(post.id).update(post.toFirestore());
  }

  // Delete post
  Future<void> deletePost(String id) {
    return _db.collection(_collection).doc(id).delete();
  }
}
