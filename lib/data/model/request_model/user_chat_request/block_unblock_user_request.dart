class BlockUnblockUserRequest {
  final String blockedUserId;

  BlockUnblockUserRequest({required this.blockedUserId});

  Map<String, dynamic> toJson() {
    return {'blockedUserId': blockedUserId};
  }
}
