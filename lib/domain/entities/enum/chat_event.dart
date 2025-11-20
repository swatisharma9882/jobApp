enum ChatMenuAction {
  block,
  unblock,
  clear,
}

enum BlockStatusType {
  youBlocked,
  blockedYou,
  none,
}

extension BlockStatusTypeExtension on BlockStatusType {
  String get key {
    switch (this) {
      case BlockStatusType.youBlocked:
        return 'you_blocked';
      case BlockStatusType.blockedYou:
        return 'blocked_you';
      case BlockStatusType.none:
        return '';
    }
  }

  bool get canSendMessage => this == BlockStatusType.none;

  bool get isBlockedByMe => this == BlockStatusType.youBlocked;

  bool get isBlockedByOther => this == BlockStatusType.blockedYou;

  String get localizedLabel {
    switch (this) {
      case BlockStatusType.youBlocked:
        return 'You blocked this user';
      case BlockStatusType.blockedYou:
        return 'This user has blocked you';
      case BlockStatusType.none:
        return '';
    }
  }
}

