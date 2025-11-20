import 'package:flutter/material.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/assets.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/ratting_card.dart';

class AssignedJobDialog extends StatelessWidget {
  final String assignedName;
  final double rating;
  final VoidCallback onCall;
  final VoidCallback onChat;
  final VoidCallback onClose;
  final VoidCallback onWhatsApp;

  const AssignedJobDialog({
    super.key,
    required this.assignedName,
    required this.rating,
    required this.onCall,
    required this.onChat,
    required this.onClose,
    required this.onWhatsApp,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: SizeConfig.getHeight(60)),
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
        width: SizeConfig.getWidth(347),
        height: SizeConfig.getWidth(363),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 22),
              decoration: BoxDecoration(
                color: AppColors.dialogHeaderColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18),
                ),
              ),
              child: Column(
                spacing: SizeConfig.getHeight(8),
                children: [
                  Text(
                    S.of(context).youAreAllSet,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: SizeConfig.responsiveTextSize(20),
                      color: AppColors.selectAssistanceDescriptionColor,
                    ),
                  ),
                  Text(
                    S.of(context).yourLifestyleAssistantWillnCallYouInABit,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontSize: SizeConfig.responsiveTextSize(16),

                      color: AppColors.selectAssistanceDescriptionColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(24)),
                child: Column(
                  spacing: SizeConfig.getHeight(12),
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            spacing: SizeConfig.getHeight(4),
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                S.of(context).assignedTo,
                                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey,
                                  fontSize: SizeConfig.responsiveTextSize(16),
                                ),
                              ),
                              Text(
                                assignedName,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontSize: SizeConfig.responsiveTextSize(18),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        // Stars
                        StarRatingCard(rating: rating, size: SizeConfig.getHeight(28)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: onClose,
                          child: Text(
                            S.of(context).close,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.selectAssistanceCloseColor,
                              fontSize: SizeConfig.responsiveTextSize(18),
                            ),
                          ),
                        ),

                        Container(
                          width: SizeConfig.getWidth(193),
                          height: SizeConfig.getHeight(60),
                          decoration: BoxDecoration(
                            color: AppColors.darkGreen,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              GestureDetector(
                                onTap: onChat,
                                child: Image.asset(Assets.imagesMessageImage, scale: 4),
                              ),

                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8.0),
                                child: VerticalDivider(),
                              ),

                              GestureDetector(
                                onTap: onCall,

                                child: Image.asset(Assets.imagesCallIcon, scale: 4),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8.0),
                                child: VerticalDivider(),
                              ),

                              GestureDetector(
                                onTap: onWhatsApp,
                                child: Image.asset(Assets.imagesWhatsAppLogo, scale: 4),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
