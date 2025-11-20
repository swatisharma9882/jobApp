import 'package:flutter/animation.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/generated/l10n.dart';

enum ActivityStatusEnum {
  inProgress("in_progress"),
  pending("pending");

  final String value;

  const ActivityStatusEnum(this.value);

  /// Convert enum → String
  String toJson() => value;

  /// Human readable label
  String get label {
    switch (this) {
      case ActivityStatusEnum.inProgress:
        return S.current.inProgress;
      case ActivityStatusEnum.pending:
        return S.current.pending;
    }
  }

  Color get backgroundColor {
    switch (this) {
      case ActivityStatusEnum.inProgress:
        return AppColors.jobAcceptedColor;
      case ActivityStatusEnum.pending:
        return AppColors.pendingStatusColor;
    }
  }

  static ActivityStatusEnum fromJson(String value) {
    return ActivityStatusEnum.values.firstWhere(
      (e) => e.value == value,
      orElse: () => ActivityStatusEnum.inProgress,
    );
  }
}
