import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/app_theme.dart';

class MovementInputWidget extends StatelessWidget {
  final String movement;
  final bool? hasFullRange;
  final int? degrees;
  final ValueChanged<bool> onHasFullRangeChanged;
  final ValueChanged<int?> onDegreesChanged;

  const MovementInputWidget({
    super.key,
    required this.movement,
    required this.hasFullRange,
    required this.degrees,
    required this.onHasFullRangeChanged,
    required this.onDegreesChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Does the athlete have full range of motion?',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _buildOptionButton(
                    context,
                    'Yes',
                    Icons.check_circle_outline,
                    hasFullRange == true,
                    () => onHasFullRangeChanged(true),
                    AppTheme.lowRiskColor,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildOptionButton(
                    context,
                    'No',
                    Icons.cancel_outlined,
                    hasFullRange == false,
                    () => onHasFullRangeChanged(false),
                    AppTheme.highRiskColor,
                  ),
                ),
              ],
            ),
            if (hasFullRange == false) ...[
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 16),
              Text(
                'Enter the measured degrees:',
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              _buildDegreeInput(context),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildOptionButton(
    BuildContext context,
    String text,
    IconData icon,
    bool isSelected,
    VoidCallback onTap,
    Color color,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : AppTheme.backgroundColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? color : AppTheme.dividerColor,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 40,
              color: isSelected ? color : AppTheme.textSecondary,
            ),
            const SizedBox(height: 8),
            Text(
              text,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: isSelected ? color : AppTheme.textSecondary,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDegreeInput(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: () {
              final current = degrees ?? 0;
              if (current > 0) {
                onDegreesChanged(current - 5);
              }
            },
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.remove,
                color: AppTheme.primaryColor,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Container(
            width: 100,
            child: TextField(
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: AppTheme.primaryColor,
                  ),
              decoration: InputDecoration(
                suffixText: '°',
                suffixStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppTheme.primaryColor,
                    ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
              controller: TextEditingController(
                text: degrees?.toString() ?? '',
              )..selection = TextSelection.fromPosition(
                  TextPosition(offset: degrees?.toString().length ?? 0),
                ),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(3),
              ],
              onChanged: (value) {
                final parsed = int.tryParse(value);
                if (parsed != null && parsed <= 180) {
                  onDegreesChanged(parsed);
                } else if (value.isEmpty) {
                  onDegreesChanged(null);
                }
              },
            ),
          ),
          const SizedBox(width: 16),
          IconButton(
            onPressed: () {
              final current = degrees ?? 0;
              if (current < 180) {
                onDegreesChanged(current + 5);
              }
            },
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add,
                color: AppTheme.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}