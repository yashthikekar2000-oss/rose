import 'package:flutter/material.dart';
import 'package:rose/core/icons/lucide_icons.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/pill_button.dart';
import '../../../compliments/presentation/compliment_ideas_page.dart';

/// Result returned by the sheet so the caller can run the post-send flow.
enum ComplimentResult { dismissed, send }

/// Compliment bottom sheet opened by the 🌹 FAB. Keyboard-aware; the "Try"
/// button pushes the Ideas screen and prefills on return.
class ComplimentSheet {
  static Future<ComplimentResult> show(
    BuildContext context, {
    String title = 'Prompt',
    String? prefilled,
    bool roseOn = false,
  }) async {
    final result = await showModalBottomSheet<ComplimentResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      builder: (_) => _ComplimentSheetBody(
        title: title,
        prefilled: prefilled,
        roseOn: roseOn,
      ),
    );
    return result ?? ComplimentResult.dismissed;
  }
}

class _ComplimentSheetBody extends StatefulWidget {
  final String title;
  final String? prefilled;
  final bool roseOn;

  const _ComplimentSheetBody({
    required this.title,
    this.prefilled,
    required this.roseOn,
  });

  @override
  State<_ComplimentSheetBody> createState() => _ComplimentSheetBodyState();
}

class _ComplimentSheetBodyState extends State<_ComplimentSheetBody> {
  late final TextEditingController _controller;
  final FocusNode _focus = FocusNode();
  late String _title;
  late bool _roseOn;

  static const int _maxChars = 140;

  @override
  void initState() {
    super.initState();
    _title = widget.title;
    _roseOn = widget.roseOn;
    _controller = TextEditingController(text: widget.prefilled ?? '');
    _controller.addListener(() => setState(() {}));
    // Autofocus so the keyboard opens with the sheet.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focus.requestFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  bool get _canSend => _controller.text.trim().isNotEmpty || _roseOn;
  int get _count => _controller.text.characters.length;

  Future<void> _openIdeas() async {
    final line = await ComplimentIdeasPage.push(context, category: 'Flirty');
    if (line != null && mounted) {
      setState(() {
        _controller.text = line;
        _title = 'About';
        _roseOn = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: viewInsets),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.bgSheet,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCDC7C2),
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'COMPLIMENTING',
                style: AppTextStyles.sectionLabel.copyWith(
                  color: const Color(0xFFB98A97),
                  letterSpacing: 1.0,
                ),
              ),
              const SizedBox(height: 4),
              Text(_title, style: AppTextStyles.cardTitle),
              const SizedBox(height: 16),
              _statsRow(),
              const SizedBox(height: 16),
              _textField(),
              const SizedBox(height: 14),
              _pillsRow(),
              const SizedBox(height: 6),
              Align(
                alignment: Alignment.centerRight,
                child: Text('$_count/$_maxChars', style: AppTextStyles.caption),
              ),
              const SizedBox(height: 12),
              _bottomRow(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statsRow() {
    Widget chip(String emoji, String text) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text('$emoji  $text',
              style: AppTextStyles.chip.copyWith(fontSize: 12)),
        );
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          chip('💬', '3 comments'),
          const SizedBox(width: 8),
          chip('🌹', '2 roses'),
          const SizedBox(width: 8),
          chip('🪙', '5,258 balance'),
        ],
      ),
    );
  }

  Widget _textField() {
    final focused = _focus.hasFocus;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: focused ? AppColors.primary : Colors.transparent,
          width: 1.5,
        ),
      ),
      padding: const EdgeInsets.fromLTRB(14, 12, 12, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _controller,
            focusNode: _focus,
            minLines: 3,
            maxLines: 5,
            maxLength: _maxChars,
            onChanged: (_) => setState(() {}),
            onTap: () => setState(() {}),
            cursorColor: AppColors.primary,
            style: AppTextStyles.body.copyWith(fontSize: 14.5),
            decoration: InputDecoration(
              isDense: true,
              counterText: '',
              border: InputBorder.none,
              hintText: 'Write a sweet compliment…',
              hintStyle: AppTextStyles.body.copyWith(
                color: AppColors.textSecondary,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: _openIdeas,
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: const Color(0x1F000000)),
                ),
                child: Text('💡 Try',
                    style: AppTextStyles.chip
                        .copyWith(color: AppColors.primary, fontSize: 12)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pillsRow() {
    return Row(
      children: [
        _rosePill(),
        const SizedBox(width: 10),
        _giftPill(),
      ],
    );
  }

  Widget _rosePill() {
    return GestureDetector(
      onTap: () => setState(() => _roseOn = !_roseOn),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: AppConstants.colorTween,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: _roseOn ? AppColors.primarySoft : AppColors.surface,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: _roseOn ? AppColors.primary : const Color(0x14000000),
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🌹', style: TextStyle(fontSize: 15)),
            const SizedBox(width: 6),
            Text('Rose', style: AppTextStyles.chip),
            const SizedBox(width: 8),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: _roseOn ? AppColors.primary : const Color(0xFFD9D4CF),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: _roseOn
                  ? const Icon(LucideIcons.check, size: 12, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _giftPill() {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: const Color(0x14000000)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🎁', style: TextStyle(fontSize: 15)),
            const SizedBox(width: 6),
            Text('Select Gift', style: AppTextStyles.chip),
          ],
        ),
      ),
    );
  }

  Widget _bottomRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Like button
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.primary, width: 1.5),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🩷', style: TextStyle(fontSize: 18)),
              Text('Like',
                  style: AppTextStyles.caption.copyWith(
                      color: AppColors.primary,
                      fontSize: 10,
                      fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: PillButton(
            label: _canSend ? 'Send 🌹 + 💬' : 'Send Compliment',
            variant:
                _canSend ? PillButtonVariant.filled : PillButtonVariant.disabled,
            onTap: _canSend
                ? () => Navigator.of(context).pop(ComplimentResult.send)
                : null,
          ),
        ),
      ],
    );
  }
}
