import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../staffing/staffing_theme.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// Refer a business / friend (FR-REF-*, S-11). Mock codes only.
class ReferralPage extends StatelessWidget {
  const ReferralPage({super.key});

  static const _businessCode = 'AYAN-BIZ-150';
  static const _friendCode = 'AYAN-FRIEND';

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        title: Text(loc.uiReferrals, style: S.title(context)),
        backgroundColor: S.bg(context),
        foregroundColor: S.ink(context),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(
            loc.uiShareAyanlabAndEarnRewards,
            style: S.caption(context),
          ),
          const SizedBox(height: 16),
          _ReferCard(
            title: loc.dashQuickRefer,
            reward: loc.referReward,
            code: _businessCode,
            onCopy: () => _copy(context, _businessCode),
          ),
          const SizedBox(height: 12),
          _ReferCard(
            title: loc.uiReferAFriend,
            reward: AppLocalizations.of(context)!.uiBonusWhenTheyBook,
            code: _friendCode,
            onCopy: () => _copy(context, _friendCode),
          ),
        ],
      ),
    );
  }

  void _copy(BuildContext context, String code) {
    Clipboard.setData(ClipboardData(text: code));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context)!.copiedValue(code))),
    );
  }
}

class _ReferCard extends StatelessWidget {
  const _ReferCard({
    required this.title,
    required this.reward,
    required this.code,
    required this.onCopy,
  });

  final String title;
  final String reward;
  final String code;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: S.line(context)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: S.section(context)),
          const SizedBox(height: 4),
          Text(reward, style: S.caption(context)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  code,
                  style: S.body(context).copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              TextButton(onPressed: onCopy, child: Text(loc.uiCopy)),
            ],
          ),
        ],
      ),
    );
  }
}
