import 'package:flutter/material.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/model/response_model/activity_user_response.dart';
import 'package:nas_iii/domain/entities/enum/activity_status.dart';
import 'package:nas_iii/generated/l10n.dart';

class PendingItemCard extends StatelessWidget {
  final Pending? pendingAssistance;
  final Function(Pending data)? onTap;

  const PendingItemCard(this.pendingAssistance, this.onTap, {super.key});

  @override
  Widget build(BuildContext context) {
    final assistant = pendingAssistance;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.getWidth(16),
        vertical: SizeConfig.getHeight(12),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.ultraLightGrey),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            assistant?.jobId?.title ?? '_',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontSize: SizeConfig.responsiveTextSize(16),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: SizeConfig.getHeight(6)),
          Text(
            S.of(context).bywithvalue(pendingAssistance?.hirerId.name ?? '_'),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.darkGrey,
              fontSize: SizeConfig.responsiveTextSize(14),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: SizeConfig.getHeight(10)),
          if (pendingAssistance?.status == ActivityStatusEnum.pending)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.getWidth(16),
                    vertical: SizeConfig.getHeight(8),
                  ),
                  decoration: BoxDecoration(
                    color: pendingAssistance?.status.backgroundColor,
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Text(
                    pendingAssistance?.status.label ?? '',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppColors.white,
                      fontSize: SizeConfig.responsiveTextSize(14),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () => onTap?.call(pendingAssistance!),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(32),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.getWidth(16),
                      vertical: SizeConfig.getHeight(8),
                    ),
                    minimumSize: Size.zero,
                  ),
                  child: Text(
                    S.of(context).withdrawJob,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppColors.white,
                      fontSize: SizeConfig.responsiveTextSize(14),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

