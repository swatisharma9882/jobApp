import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/model/response_model/dropdown_list_response.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/dialogs/genric_bottom_sheet.dart';

class JobSelector {
  /// Shows bottom sheet to choose a job from a list
  static Future<String?> show({
    required List<DropDownMenuItem> jobs,
    required Function(String selectedJobId) onSelected,
    required Function(String jobId) onDelete,
  }) async {
    if (jobs.isEmpty) return null;

    String selectedJobId = jobs[0].sId ?? '';

    final result = await BottomSheetUtil.show<String>(
      isScrollControlled: true,
      height: Get.height * 0.4,
      dismissible: false,
      child: _JobSelectorView(
        jobs: jobs,
        onSelected: (id) {
          selectedJobId = id;
          onSelected(id);
        },
        onDelete: onDelete,
      ),
    );

    return result ?? selectedJobId;
  }
}

class _JobSelectorView extends StatelessWidget {
  final List<DropDownMenuItem> jobs;
  final Function(String selectedId) onSelected;
  final Function(String jobId) onDelete;

  const _JobSelectorView({required this.jobs, required this.onSelected, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: SizeConfig.getHeight(8),
        horizontal: SizeConfig.getWidth(24),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(SizeConfig.getWidth(40)),
          topRight: Radius.circular(SizeConfig.getWidth(40)),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                S.of(context).selectJob,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontSize: SizeConfig.responsiveTextSize(18)),
              ),
              IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: Icon(Icons.close),
              ),
            ],
          ),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: jobs.length,
              separatorBuilder: (_, __) => Divider(height: 1, color: Colors.grey.shade300),
              itemBuilder: (_, index) {
                final job = jobs[index];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  hoverColor: AppColors.lightGrey,
                  title: Text(
                    job.title ?? '',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontSize: SizeConfig.responsiveTextSize(14),
                      color: Colors.black87,
                    ),
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      Get.back();
                      _confirmDelete(job, context);
                    },
                  ),

                  onTap: () {
                    onSelected(job.sId ?? '');
                    Get.back(result: job.sId ?? '');
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(DropDownMenuItem job, BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Title
              Text(
                S.of(context).deleteJob,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: SizeConfig.responsiveTextSize(20),
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 12),

              // Description
              Text(
                S.of(context).areYouSureYouWantToRemovenjobtitle(job.title ?? ''),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: SizeConfig.responsiveTextSize(15),
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.grey.shade400),
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(
                        S.current.cancel,
                        style: TextStyle(
                          fontSize: SizeConfig.responsiveTextSize(14),
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 12),

                  // Delete Button
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        Get.back();
                        onDelete(job.sId ?? "");
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(
                        S.current.delete,
                        style: TextStyle(
                          fontSize: SizeConfig.responsiveTextSize(14),
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
