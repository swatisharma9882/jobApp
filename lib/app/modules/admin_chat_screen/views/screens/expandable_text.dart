import 'package:flutter/material.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/generated/l10n.dart';

class ExpandableMessageBox extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final bool isRTL;

  const ExpandableMessageBox({
    super.key,
    required this.text,
    this.style,
    this.isRTL = false,
  });

  @override
  State<ExpandableMessageBox> createState() => _ExpandableMessageBoxState();
}

class _ExpandableMessageBoxState extends State<ExpandableMessageBox> {
  bool _isExpanded = false;
  bool _isOverflow = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final text = widget.text.trim();
        final span = TextSpan(text: text, style: widget.style);
        final tp = TextPainter(
          text: span,
          maxLines: 4,
          textDirection:
          widget.isRTL ? TextDirection.rtl : TextDirection.ltr,
        );

        tp.layout(maxWidth: constraints.maxWidth);
        _isOverflow = tp.didExceedMaxLines;

        return Column(
          crossAxisAlignment:
          widget.isRTL ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedCrossFade(
              firstChild: Text(
                text,
                style: widget.style,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                textAlign:
                widget.isRTL ? TextAlign.right : TextAlign.left,
              ),
              secondChild: Text(
                text,
                style: widget.style,
                textAlign:
                widget.isRTL ? TextAlign.right : TextAlign.left,
              ),
              crossFadeState: _isExpanded ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 200),
            ),

            if (_isOverflow)
              InkWell(
                onTap: () => setState(() => _isExpanded = !_isExpanded),
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    _isExpanded ? S.of(context).showLess : S.of(context).readMore,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.barColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
