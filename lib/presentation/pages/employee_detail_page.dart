import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/zigma_theme.dart';
import '../../domain/entities/employee.dart';
import '../widgets/zigma_logo.dart';

/// Dedicated executive profile page listing full details for a selected [Employee].
class EmployeeDetailPage extends StatelessWidget {
  const EmployeeDetailPage({
    super.key,
    required this.employee,
  });

  final Employee employee;

  void _copyField(BuildContext context, String label, String value) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$label copied to clipboard'),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final paddedId = employee.id.toString().padLeft(3, '0');

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            ZigmaLogo(size: 32),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Employee Profile',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
            ),
            child: Text(
              'ZIG-$paddedId',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 980),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _ProfileHeroCard(
                  employee: employee,
                  onCopyEmail: () =>
                      _copyField(context, 'Email', employee.email),
                  onCopyPhone: () =>
                      _copyField(context, 'Phone', employee.phone),
                ),
                const SizedBox(height: 18),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth >= 720;

                    final contactCard = _DetailSectionCard(
                      title: 'Contact & Digital Presence',
                      subtitle: 'Tap any value to copy',
                      icon: Icons.contact_mail_rounded,
                      accentColor: ZigmaTheme.accentIndigo,
                      children: [
                        _DetailField(
                          label: 'Email Address',
                          value: employee.email,
                          icon: Icons.email_outlined,
                          onCopy: () =>
                              _copyField(context, 'Email', employee.email),
                        ),
                        const SizedBox(height: 14),
                        _DetailField(
                          label: 'Phone Number',
                          value: employee.phone,
                          icon: Icons.phone_outlined,
                          onCopy: () =>
                              _copyField(context, 'Phone', employee.phone),
                        ),
                        const SizedBox(height: 14),
                        _DetailField(
                          label: 'Website',
                          value: employee.website,
                          icon: Icons.language_rounded,
                          onCopy: () =>
                              _copyField(context, 'Website', employee.website),
                        ),
                      ],
                    );

                    final strategyTags = employee.company.bs
                        .split(' ')
                        .where((word) => word.trim().isNotEmpty)
                        .toList();

                    final companyCard = _DetailSectionCard(
                      title: 'Company & Strategy',
                      subtitle: 'Organization profile',
                      icon: Icons.apartment_rounded,
                      accentColor: ZigmaTheme.accentViolet,
                      children: [
                        _DetailField(
                          label: 'Company Name',
                          value: employee.company.name,
                          icon: Icons.business_rounded,
                        ),
                        const SizedBox(height: 14),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: ZigmaTheme.accentIndigoSoft,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: ZigmaTheme.accentIndigo
                                  .withValues(alpha: 0.18),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'CATCH PHRASE',
                                style: TextStyle(
                                  color: ZigmaTheme.accentIndigo,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.8,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '“${employee.company.catchPhrase}”',
                                style: const TextStyle(
                                  color: ZigmaTheme.textPrimary,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (strategyTags.isNotEmpty) ...[
                          const SizedBox(height: 14),
                          const Text(
                            'Business Focus',
                            style: TextStyle(
                              color: ZigmaTheme.textMuted,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: strategyTags
                                .map(
                                  (tag) => Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: ZigmaTheme.surfaceMuted,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: ZigmaTheme.borderSubtle,
                                      ),
                                    ),
                                    child: Text(
                                      tag,
                                      style: const TextStyle(
                                        color: ZigmaTheme.textSecondary,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ],
                    );

                    final addressCard = _DetailSectionCard(
                      title: 'Address & Geo Location',
                      subtitle: 'Primary workplace & coordinates',
                      icon: Icons.location_on_rounded,
                      accentColor: ZigmaTheme.infoSky,
                      children: [
                        Wrap(
                          spacing: 24,
                          runSpacing: 16,
                          children: [
                            SizedBox(
                              width: isWide ? 240 : double.infinity,
                              child: _DetailField(
                                label: 'Street',
                                value: employee.address.street,
                                icon: Icons.signpost_outlined,
                              ),
                            ),
                            SizedBox(
                              width: isWide ? 200 : double.infinity,
                              child: _DetailField(
                                label: 'Suite / Unit',
                                value: employee.address.suite,
                                icon: Icons.meeting_room_outlined,
                              ),
                            ),
                            SizedBox(
                              width: isWide ? 200 : double.infinity,
                              child: _DetailField(
                                label: 'City',
                                value: employee.address.city,
                                icon: Icons.location_city_rounded,
                              ),
                            ),
                            SizedBox(
                              width: isWide ? 180 : double.infinity,
                              child: _DetailField(
                                label: 'Postal / Zip Code',
                                value: employee.address.zipcode,
                                icon: Icons.markunread_mailbox_outlined,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: ZigmaTheme.infoSkySoft,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: ZigmaTheme.infoSky.withValues(alpha: 0.2),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.public_rounded,
                                size: 20,
                                color: ZigmaTheme.infoSky,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Coordinates: Lat ${employee.address.geo.lat}, Lng ${employee.address.geo.lng}',
                                  style: const TextStyle(
                                    color: ZigmaTheme.textPrimary,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );

                    if (isWide) {
                      return Column(
                        children: [
                          IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(child: contactCard),
                                const SizedBox(width: 16),
                                Expanded(child: companyCard),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          addressCard,
                        ],
                      );
                    }

                    return Column(
                      children: [
                        contactCard,
                        const SizedBox(height: 16),
                        companyCard,
                        const SizedBox(height: 16),
                        addressCard,
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileHeroCard extends StatelessWidget {
  const _ProfileHeroCard({
    required this.employee,
    required this.onCopyEmail,
    required this.onCopyPhone,
  });

  final Employee employee;
  final VoidCallback onCopyEmail;
  final VoidCallback onCopyPhone;

  @override
  Widget build(BuildContext context) {
    final gradient = ZigmaTheme.avatarGradientFor(employee.id);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [ZigmaTheme.primaryObsidian, ZigmaTheme.primaryIndigoDeep],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: ZigmaTheme.cardShadow,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = constraints.maxWidth < 560;
          final avatar = Hero(
            tag: 'employee-avatar-${employee.id}',
            child: Container(
              width: 80,
              height: 80,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.25),
                  width: 2,
                ),
              ),
              child: Text(
                employee.initials,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 28,
                  decoration: TextDecoration.none,
                ),
              ),
            ),
          );

          final info = Column(
            crossAxisAlignment:
                isCompact ? CrossAxisAlignment.center : CrossAxisAlignment.start,
            children: [
              Text(
                employee.name,
                textAlign: isCompact ? TextAlign.center : TextAlign.start,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '@${employee.username}',
                style: const TextStyle(
                  color: Color(0xFFC7D2FE),
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment:
                    isCompact ? WrapAlignment.center : WrapAlignment.start,
                children: [
                  _HeroBadge(
                    icon: Icons.business_rounded,
                    label: employee.company.name,
                  ),
                  _HeroBadge(
                    icon: Icons.location_on_rounded,
                    label: employee.address.city,
                  ),
                  _HeroActionChip(
                    icon: Icons.copy_rounded,
                    label: 'Copy Email',
                    onTap: onCopyEmail,
                  ),
                  _HeroActionChip(
                    icon: Icons.phone_outlined,
                    label: 'Copy Phone',
                    onTap: onCopyPhone,
                  ),
                ],
              ),
            ],
          );

          if (isCompact) {
            return Column(
              children: [
                avatar,
                const SizedBox(height: 16),
                info,
              ],
            );
          }

          return Row(
            children: [
              avatar,
              const SizedBox(width: 22),
              Expanded(child: info),
            ],
          );
        },
      ),
    );
  }
}

class _HeroBadge extends StatelessWidget {
  const _HeroBadge({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroActionChip extends StatelessWidget {
  const _HeroActionChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ZigmaTheme.accentIndigo,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 14, color: Colors.white),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailSectionCard extends StatelessWidget {
  const _DetailSectionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.children,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ZigmaTheme.surfaceElevated,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: ZigmaTheme.borderSubtle),
        boxShadow: ZigmaTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, size: 20, color: accentColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: ZigmaTheme.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: ZigmaTheme.textMuted,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 24, color: ZigmaTheme.borderSubtle),
          ...children,
        ],
      ),
    );
  }
}

class _DetailField extends StatelessWidget {
  const _DetailField({
    required this.label,
    required this.value,
    required this.icon,
    this.onCopy,
  });

  final String label;
  final String value;
  final IconData icon;
  final VoidCallback? onCopy;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: ZigmaTheme.textMuted),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: ZigmaTheme.textMuted,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              SelectableText(
                value.isEmpty ? 'N/A' : value,
                style: const TextStyle(
                  color: ZigmaTheme.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        if (onCopy != null)
          IconButton(
            tooltip: 'Copy $label',
            onPressed: onCopy,
            icon: const Icon(
              Icons.copy_rounded,
              size: 16,
              color: ZigmaTheme.textMuted,
            ),
          ),
      ],
    );
  }
}
