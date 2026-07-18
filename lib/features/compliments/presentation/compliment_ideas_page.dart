import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rose/core/icons/lucide_icons.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_snackbar.dart';
import '../../../shared/widgets/category_chip.dart';
import '../../../shared/widgets/pill_button.dart';
import 'compliment_data.dart';
import 'cubit/compliment_ideas_cubit.dart';

/// Full page of tappable compliment ideas. Pops with the chosen line.
class ComplimentIdeasPage extends StatelessWidget {
  const ComplimentIdeasPage({super.key});

  static Future<String?> push(BuildContext context, {String category = 'Flirty'}) {
    return Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => ComplimentIdeasCubit(initialCategory: category),
          child: const ComplimentIdeasPage(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: BlocBuilder<ComplimentIdeasCubit, ComplimentIdeasState>(
        builder: (context, state) {
          final cubit = context.read<ComplimentIdeasCubit>();
          return Column(
            children: [
              _Header(),
              const SizedBox(height: 16),
              _categoryChips(context, state, cubit),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
                  itemCount: state.lines.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, i) {
                    final line = state.lines[i];
                    final selected = line == state.selectedLine;
                    return _ComplimentTile(
                      text: line,
                      selected: selected,
                      onTap: () {
                        cubit.selectLine(line);
                        AppSnackbar.show(context, 'Compliment added ✨');
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar:
          BlocBuilder<ComplimentIdeasCubit, ComplimentIdeasState>(
        builder: (context, state) {
          if (state.selectedLine == null) return const SizedBox.shrink();
          return SafeArea(
            minimum: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: PillButton(
              label: 'Use this compliment',
              onTap: () => Navigator.of(context).pop(state.selectedLine),
            ),
          );
        },
      ),
    );
  }

  Widget _categoryChips(
    BuildContext context,
    ComplimentIdeasState state,
    ComplimentIdeasCubit cubit,
  ) {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: ComplimentData.categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final cat = ComplimentData.categories[i];
          return CategoryChip(
            label: cat,
            selected: cat == state.category,
            onTap: () => cubit.selectCategory(cat),
          );
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(gradient: AppColors.ideasHeader),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 8,
        bottom: 24,
        left: 16,
        right: 16,
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: AppConstants.softShadow,
                ),
                alignment: Alignment.center,
                child: const Icon(LucideIcons.chevronLeft,
                    size: 22, color: AppColors.textPrimary),
              ),
            ),
          ),
          const SizedBox(height: 8),
          _speechBubble(),
          const SizedBox(height: 14),
          Text('Compliment Ideas', style: AppTextStyles.screenTitle),
          const SizedBox(height: 6),
          Text(
            'pick one to make a great first impression',
            style: AppTextStyles.chip.copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _speechBubble() {
    return Container(
      width: 72,
      height: 66,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.textPrimary, width: 2),
        boxShadow: const [
          BoxShadow(
              color: Color(0x1A000000), blurRadius: 14, offset: Offset(0, 6)),
        ],
      ),
      alignment: Alignment.center,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          3,
          (i) => Container(
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.textPrimary,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}

class _ComplimentTile extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const _ComplimentTile({
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: AppConstants.colorTween,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? AppColors.primarySoft : AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.primary : Colors.transparent,
            width: 1.5,
          ),
          boxShadow: const [
            BoxShadow(
                color: Color(0x0D000000), blurRadius: 12, offset: Offset(0, 4)),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: AppTextStyles.tileValue.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  height: 1.35,
                ),
              ),
            ),
            if (selected) ...[
              const SizedBox(width: 12),
              Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(LucideIcons.check, size: 13, color: Colors.white),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
