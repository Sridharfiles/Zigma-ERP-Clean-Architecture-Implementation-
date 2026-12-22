import 'package:material_ui/material_ui.dart';

import '../../core/theme/zigma_theme.dart';

/// Advanced search and filter console for the Zigma employee directory.
class EmployeeFilterBar extends StatelessWidget {
  const EmployeeFilterBar({
    super.key,
    required this.searchController,
    required this.onSearchChanged,
    required this.companies,
    required this.selectedCompany,
    required this.onCompanyChanged,
    required this.cities,
    required this.selectedCity,
    required this.onCityChanged,
    required this.hasActiveFilters,
    required this.onClearFilters,
    required this.resultCount,
    required this.totalCount,
  });

  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final List<String> companies;
  final String? selectedCompany;
  final ValueChanged<String?> onCompanyChanged;
  final List<String> cities;
  final String? selectedCity;
  final ValueChanged<String?> onCityChanged;
  final bool hasActiveFilters;
  final VoidCallback onClearFilters;
  final int resultCount;
  final int totalCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: ZigmaTheme.surfaceElevated,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: ZigmaTheme.borderSubtle),
        boxShadow: ZigmaTheme.cardShadow,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 820;

          final searchField = TextField(
            controller: searchController,
            onChanged: onSearchChanged,
            decoration: InputDecoration(
              hintText: 'Search employees by name, email, @username, company, or city...',
              hintStyle: const TextStyle(
                color: ZigmaTheme.textMuted,
                fontSize: 14,
              ),
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: ZigmaTheme.accentIndigo,
              ),
              suffixIcon: searchController.text.isNotEmpty
                  ? IconButton(
                      tooltip: 'Clear search',
                      onPressed: () {
                        searchController.clear();
                        onSearchChanged('');
                      },
                      icon: const Icon(Icons.close_rounded, size: 18),
                    )
                  : null,
            ),
          );

          final companyDropdown = _FilterDropdown(
            label: 'Company',
            icon: Icons.business_rounded,
            value: selectedCompany,
            items: companies,
            allLabel: 'All Companies',
            onChanged: onCompanyChanged,
          );

          final cityDropdown = _FilterDropdown(
            label: 'City',
            icon: Icons.location_on_outlined,
            value: selectedCity,
            items: cities,
            allLabel: 'All Cities',
            onChanged: onCityChanged,
          );

          final clearButton = hasActiveFilters
              ? FilledButton.tonalIcon(
                  onPressed: () {
                    searchController.clear();
                    onClearFilters();
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: ZigmaTheme.accentIndigoSoft,
                    foregroundColor: ZigmaTheme.accentIndigo,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.filter_alt_off_rounded, size: 18),
                  label: const Text(
                    'Reset',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                )
              : null;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.tune_rounded,
                        size: 18,
                        color: ZigmaTheme.accentIndigo,
                      ),
                      SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'Directory Search & Filters',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: ZigmaTheme.textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: ZigmaTheme.surfaceMuted,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: ZigmaTheme.borderSubtle),
                    ),
                    child: Text(
                      '$resultCount of $totalCount employees',
                      style: const TextStyle(
                        color: ZigmaTheme.textSecondary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              if (isWide)
                Row(
                  children: [
                    Expanded(flex: 4, child: searchField),
                    const SizedBox(width: 12),
                    Expanded(flex: 2, child: companyDropdown),
                    const SizedBox(width: 12),
                    Expanded(flex: 2, child: cityDropdown),
                    if (clearButton != null) ...[
                      const SizedBox(width: 10),
                      clearButton,
                    ],
                  ],
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    searchField,
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        SizedBox(
                          width: constraints.maxWidth > 460
                              ? (constraints.maxWidth - 12) / 2
                              : constraints.maxWidth,
                          child: companyDropdown,
                        ),
                        SizedBox(
                          width: constraints.maxWidth > 460
                              ? (constraints.maxWidth - 12) / 2
                              : constraints.maxWidth,
                          child: cityDropdown,
                        ),
                        ?clearButton,
                      ],
                    ),
                  ],
                ),
              if (hasActiveFilters) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (searchController.text.trim().isNotEmpty)
                      _ActiveFilterPill(
                        label: 'Search: "${searchController.text.trim()}"',
                        onRemove: () {
                          searchController.clear();
                          onSearchChanged('');
                        },
                      ),
                    if (selectedCompany != null)
                      _ActiveFilterPill(
                        label: 'Company: $selectedCompany',
                        onRemove: () => onCompanyChanged(null),
                      ),
                    if (selectedCity != null)
                      _ActiveFilterPill(
                        label: 'City: $selectedCity',
                        onRemove: () => onCityChanged(null),
                      ),
                  ],
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _FilterDropdown extends StatelessWidget {
  const _FilterDropdown({
    required this.label,
    required this.icon,
    required this.value,
    required this.items,
    required this.allLabel,
    required this.onChanged,
  });

  final String label;
  final IconData icon;
  final String? value;
  final List<String> items;
  final String allLabel;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String?>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 18, color: ZigmaTheme.textMuted),
      ),
      items: [
        DropdownMenuItem<String?>(
          value: null,
          child: Text(allLabel, overflow: TextOverflow.ellipsis),
        ),
        ...items.map(
          (item) => DropdownMenuItem<String?>(
            value: item,
            child: Text(item, overflow: TextOverflow.ellipsis),
          ),
        ),
      ],
      onChanged: onChanged,
    );
  }
}

class _ActiveFilterPill extends StatelessWidget {
  const _ActiveFilterPill({
    required this.label,
    required this.onRemove,
  });

  final String label;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return InputChip(
      label: Text(label),
      onDeleted: onRemove,
      deleteIcon: const Icon(Icons.close_rounded, size: 15),
      deleteIconColor: ZigmaTheme.accentIndigo,
      backgroundColor: ZigmaTheme.accentIndigoSoft,
      side: BorderSide(
        color: ZigmaTheme.accentIndigo.withValues(alpha: 0.2),
      ),
    );
  }
}
