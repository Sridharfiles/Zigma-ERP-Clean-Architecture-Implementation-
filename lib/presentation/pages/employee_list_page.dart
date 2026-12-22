import 'package:material_ui/material_ui.dart';

import '../../core/theme/zigma_theme.dart';
import '../../domain/entities/employee.dart';
import '../view_models/employee_list_view_model.dart';
import '../widgets/employee_card.dart';
import '../widgets/employee_filter_bar.dart';
import '../widgets/employee_stats_bar.dart';
import '../widgets/zigma_logo.dart';
import 'employee_detail_page.dart';

/// Executive homepage for the Zigma Employee Management System.
class EmployeeListPage extends StatefulWidget {
  const EmployeeListPage({
    super.key,
    required this.viewModel,
  });

  final EmployeeListViewModel viewModel;

  @override
  State<EmployeeListPage> createState() => _EmployeeListPageState();
}

class _EmployeeListPageState extends State<EmployeeListPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    widget.viewModel.loadEmployees();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openEmployeeDetails(Employee employee) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EmployeeDetailPage(employee: employee),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListenableBuilder(
        listenable: widget.viewModel,
        builder: (context, _) {
          final vm = widget.viewModel;

          return CustomScrollView(
            slivers: [
              _ZigmaHeaderAppBar(
                totalCount: vm.allEmployees.length,
                isLoading: vm.isLoading,
                onRefresh: () => vm.loadEmployees(forceRefresh: true),
              ),
              if (vm.isLoading && vm.allEmployees.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 18),
                          Text(
                            'Syncing Zigma employee directory...',
                            style: TextStyle(
                              color: ZigmaTheme.textPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Fetching live workforce records',
                            style: TextStyle(
                              color: ZigmaTheme.textMuted,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else if (vm.errorMessage != null && vm.allEmployees.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 440),
                        child: Container(
                          padding: const EdgeInsets.all(28),
                          decoration: BoxDecoration(
                            color: ZigmaTheme.surfaceElevated,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: ZigmaTheme.borderSubtle),
                            boxShadow: ZigmaTheme.cardShadow,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: ZigmaTheme.errorRose
                                      .withValues(alpha: 0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.cloud_off_rounded,
                                  size: 36,
                                  color: ZigmaTheme.errorRose,
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'Unable to Load Employees',
                                style: TextStyle(
                                  color: ZigmaTheme.textPrimary,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                vm.errorMessage!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: ZigmaTheme.textSecondary,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 20),
                              FilledButton.icon(
                                onPressed: () =>
                                    vm.loadEmployees(forceRefresh: true),
                                icon: const Icon(Icons.refresh_rounded),
                                label: const Text('Try Again'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              else ...[
                SliverToBoxAdapter(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: ZigmaTheme.maxContentWidth,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
                        child: EmployeeStatsBar(
                          totalEmployees: vm.allEmployees.length,
                          filteredCount: vm.filteredEmployees.length,
                          companyCount: vm.availableCompanies.length,
                          cityCount: vm.availableCities.length,
                        ),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: ZigmaTheme.maxContentWidth,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
                        child: EmployeeFilterBar(
                          searchController: _searchController,
                          onSearchChanged: vm.updateSearchQuery,
                          companies: vm.availableCompanies,
                          selectedCompany: vm.selectedCompany,
                          onCompanyChanged: vm.selectCompany,
                          cities: vm.availableCities,
                          selectedCity: vm.selectedCity,
                          onCityChanged: vm.selectCity,
                          hasActiveFilters: vm.hasActiveFilters,
                          onClearFilters: vm.clearFilters,
                          resultCount: vm.filteredEmployees.length,
                          totalCount: vm.allEmployees.length,
                        ),
                      ),
                    ),
                  ),
                ),
                if (vm.filteredEmployees.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Container(
                          padding: const EdgeInsets.all(28),
                          decoration: BoxDecoration(
                            color: ZigmaTheme.surfaceElevated,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: ZigmaTheme.borderSubtle),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.search_off_rounded,
                                size: 44,
                                color: ZigmaTheme.textMuted,
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'No matching employees found',
                                style: TextStyle(
                                  color: ZigmaTheme.textPrimary,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Try adjusting your search query or clearing active filters.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: ZigmaTheme.textSecondary,
                                  fontSize: 14,
                                ),
                              ),
                              if (vm.hasActiveFilters) ...[
                                const SizedBox(height: 16),
                                FilledButton.tonalIcon(
                                  onPressed: () {
                                    _searchController.clear();
                                    vm.clearFilters();
                                  },
                                  icon: const Icon(Icons.filter_alt_off_rounded),
                                  label: const Text('Clear all filters'),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                else
                  SliverToBoxAdapter(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: ZigmaTheme.maxContentWidth,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              final width = constraints.maxWidth;
                              if (width <= ZigmaTheme.mobileBreakpoint) {
                                return ListView.separated(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: vm.filteredEmployees.length,
                                  separatorBuilder: (_, _) =>
                                      const SizedBox(height: 14),
                                  itemBuilder: (context, index) {
                                    final employee =
                                        vm.filteredEmployees[index];
                                    return SizedBox(
                                      height: 244,
                                      child: EmployeeCard(
                                        employee: employee,
                                        onTap: () =>
                                            _openEmployeeDetails(employee),
                                      ),
                                    );
                                  },
                                );
                              }

                              return GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    const SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: 420,
                                  mainAxisSpacing: 16,
                                  crossAxisSpacing: 16,
                                  mainAxisExtent: 244,
                                ),
                                itemCount: vm.filteredEmployees.length,
                                itemBuilder: (context, index) {
                                  final employee = vm.filteredEmployees[index];
                                  return EmployeeCard(
                                    employee: employee,
                                    onTap: () => _openEmployeeDetails(employee),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _ZigmaHeaderAppBar extends StatelessWidget {
  const _ZigmaHeaderAppBar({
    required this.totalCount,
    required this.isLoading,
    required this.onRefresh,
  });

  final int totalCount;
  final bool isLoading;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      toolbarHeight: 66,
      backgroundColor: ZigmaTheme.primaryObsidian,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              ZigmaTheme.primaryObsidian,
              ZigmaTheme.primaryIndigoDeep,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
      title: const Row(
        children: [
          ZigmaLogo(size: 40),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Zigma ERP',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                  ),
                ),
                Text(
                  'Enterprise Workforce Management',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFFC7D2FE),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        if (totalCount > 0)
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.16),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: Color(0xFF34D399),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  '$totalCount Live',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(width: 6),
        IconButton(
          tooltip: 'Refresh directory',
          onPressed: isLoading ? null : onRefresh,
          icon: const Icon(Icons.refresh_rounded),
        ),
        const SizedBox(width: 10),
      ],
    );
  }
}
