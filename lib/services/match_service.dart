//match_service.dart
import 'dart:math';
import '../models/user_model.dart';

class MatchService {
  // Calculates the Jaccard similarity between two sets of movie IDs.
  // Jaccard Index = |A intersect B| / |A union B|
  // The match rate is this index expressed as a percentage.
  double calculateMatchPercentage(List<int> listA, List<int> listB) {
    if (listA.isEmpty && listB.isEmpty) {
      return 100.0; // 100% match if both lists are empty
    }
    if (listA.isEmpty || listB.isEmpty) {
      return 0.0; // 0% match if one is empty and the other is not
    }

    final setA = listA.toSet();
    final setB = listB.toSet();

    // Intersection: common elements
    final intersection = setA.intersection(setB);
    
    // Union: all unique elements
    final union = setA.union(setB);

    // Jaccard Index
    final jaccardIndex = intersection.length / union.length;

    return jaccardIndex * 100.0;
  }

  // Finds users who have a match percentage >= 75% with the current user.
  List<UserModel> findMatches(UserModel currentUser, List<UserModel> allUsers) {
    final matches = <UserModel>[];
    
    for (final user in allUsers) {
      // Skip the current user and users who are not active
      if (user.uid == currentUser.uid || !user.isActive) {
        continue;
      }

      final matchRate = calculateMatchPercentage(
        currentUser.favoriteMovieIds,
        user.favoriteMovieIds,
      );

      // Check the 75% threshold
      if (matchRate >= 75.0) {
        matches.add(user);
      }
    }

    return matches;
  }
}
