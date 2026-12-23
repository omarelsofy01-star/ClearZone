import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/clearzone_catalog_repository.dart';
import '../../../../domain/models/consultation_request.dart';
import '../../../../l10n/clearzone_localized_catalog.dart';
import '../../../../l10n/clearzone_strings.dart';
import '../../../core/theme/clearzone_theme.dart';
import '../../../core/widgets/brand_primitives.dart';
import '../../shell/view_models/app_shell_view_model.dart';
import '../view_models/requests_view_model.dart';

class RequestsView extends StatefulWidget {
  const RequestsView({
    super.key,
    required this.viewModel,
    required this.shellViewModel,
  });

  final RequestsViewModel viewModel;
  final AppShellViewModel shellViewModel;

  @override
  State<RequestsView> createState() => _RequestsViewState();
}

class _RequestsViewState extends State<RequestsView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _sizeController = TextEditingController();
  final _dateController = TextEditingController();
  final _notesController = TextEditingController();

  String _selectedCountry = ClearzoneCatalogRepository.supportedCountries.first;
  String _selectedSectorId = 'residential';
  final Set<String> _selectedServiceIds = {'commercial-cleaning'};

  @override
  void initState() {
    super.initState();
    _applyPendingPrefill();
    widget.shellViewModel.addListener(_applyPendingPrefill);
  }

  void _applyPendingPrefill() {
    final pendingService = widget.shellViewModel.pendingServiceId;
    final pendingProperty = widget.shellViewModel.pendingPropertyType;
    if (pendingService == null && pendingProperty == null) return;

    setState(() {
      if (pendingService != null) {
        _selectedServiceIds
          ..clear()
          ..add(pendingService);
      }
      if (pendingProperty != null) {
        final matching = ClearzoneLocalizedCatalog.findSectorById(
          pendingProperty,
          ClearzoneStrings.of(context).language,
        );
        if (matching != null) {
          _selectedSectorId = matching.id;
        }
      }
    });
    widget.shellViewModel.clearPendingPrefill();
  }

  @override
  void dispose() {
    widget.shellViewModel.removeListener(_applyPendingPrefill);
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _sizeController.dispose();
    _dateController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = ClearzoneStrings.of(context);
    if (!_formKey.currentState!.validate()) return;
    if (_selectedServiceIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.selectOneServiceSnackbar),
        ),
      );
      return;
    }

    final created = await widget.viewModel.submitRequest(
      clientName: _nameController.text,
      email: _emailController.text,
      phone: _phoneController.text,
      country: _selectedCountry,
      propertyType: _selectedSectorId,
      propertySize: _sizeController.text,
      serviceIds: _selectedServiceIds.toList(),
      preferredDate: _dateController.text,
      notes: _notesController.text,
    );

    if (!mounted) return;
    _formKey.currentState!.reset();
    _nameController.clear();
    _emailController.clear();
    _phoneController.clear();
    _sizeController.clear();
    _dateController.clear();
    _notesController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          l10n.savedRequestMessage(created.id, ClearzoneCatalogRepository.email),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 900;

            final formCard = _buildFormCard(context, l10n);
            final listSection = _buildRequestsList(context, l10n);

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                isWide ? 36 : 18,
                isWide ? 30 : 20,
                isWide ? 36 : 18,
                40,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: ClearzoneTheme.maxContentWidth,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AccentBarHeading(
                        title: l10n.requestsTitle,
                        subtitle: l10n.requestsSubtitle,
                        fontSize: 22,
                      ),
                      const SizedBox(height: 22),
                      if (isWide)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 12, child: formCard),
                            const SizedBox(width: 24),
                            Expanded(flex: 10, child: listSection),
                          ],
                        )
                      else ...[
                        formCard,
                        const SizedBox(height: 28),
                        listSection,
                      ],
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildFormCard(BuildContext context, ClearzoneStrings l10n) {
    final sectors = ClearzoneLocalizedCatalog.sectorsFor(l10n.language);
    final services = ClearzoneLocalizedCatalog.servicesFor(l10n.language);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: ClearzoneColors.forestSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: ClearzoneColors.forestBorder),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.newBriefLabel,
              style: l10n.displayStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.5,
                color: ClearzoneColors.mint,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: l10n.fieldNameLabel,
                hintText: l10n.fieldNameHint,
                prefixIcon: const Icon(
                  Icons.person_outline,
                  color: ClearzoneColors.mint,
                ),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? l10n.requiredError : null,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: l10n.fieldEmailLabel,
                      hintText: 'you@company.com',
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return l10n.requiredError;
                      }
                      if (!v.contains('@')) return l10n.invalidEmailError;
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: l10n.fieldPhoneLabel,
                      hintText: '+20 1...',
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? l10n.requiredError
                        : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _selectedCountry,
              dropdownColor: ClearzoneColors.forestDarker,
              decoration: InputDecoration(
                labelText: l10n.fieldCountryLabel,
                prefixIcon: const Icon(
                  Icons.public_rounded,
                  color: ClearzoneColors.mint,
                ),
              ),
              items: [
                for (final country
                    in ClearzoneCatalogRepository.supportedCountries)
                  DropdownMenuItem(
                    value: country,
                    child: Text(l10n.countryName(country)),
                  ),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _selectedCountry = value);
              },
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              key: ValueKey('sector-dropdown-${l10n.language.code}'),
              initialValue: sectors.any((s) => s.id == _selectedSectorId)
                  ? _selectedSectorId
                  : sectors.first.id,
              isExpanded: true,
              dropdownColor: ClearzoneColors.forestDarker,
              decoration: InputDecoration(
                labelText: l10n.fieldPropertyTypeLabel,
                prefixIcon: const Icon(
                  Icons.apartment_rounded,
                  color: ClearzoneColors.mint,
                ),
              ),
              items: [
                for (final sector in sectors)
                  DropdownMenuItem(
                    value: sector.id,
                    child: Text(
                      sector.title,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedSectorId = value);
                }
              },
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _sizeController,
                    decoration: InputDecoration(
                      labelText: l10n.fieldSizeLabel,
                      hintText: l10n.fieldSizeHint,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _dateController,
                    decoration: InputDecoration(
                      labelText: l10n.fieldDateLabel,
                      hintText: l10n.fieldDateHint,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              l10n.fieldServicesLabel,
              style: l10n.displayStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.3,
                color: ClearzoneColors.mint,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final service in services)
                  FilterChip(
                    label: Text(service.shortTitle.replaceAll('\n', ' ')),
                    selected: _selectedServiceIds.contains(service.id),
                    selectedColor: ClearzoneColors.emerald,
                    checkmarkColor: ClearzoneColors.deepForest,
                    backgroundColor: ClearzoneColors.forestDarker,
                    side: BorderSide(
                      color: _selectedServiceIds.contains(service.id)
                          ? ClearzoneColors.emerald
                          : ClearzoneColors.forestBorder,
                    ),
                    labelStyle: l10n.bodyStyle(
                      fontSize: 12.5,
                      fontWeight: _selectedServiceIds.contains(service.id)
                          ? FontWeight.w600
                          : FontWeight.w400,
                      color: _selectedServiceIds.contains(service.id)
                          ? ClearzoneColors.deepForest
                          : ClearzoneColors.textBody,
                    ),
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedServiceIds.add(service.id);
                        } else {
                          _selectedServiceIds.remove(service.id);
                        }
                      });
                    },
                  ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notesController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: l10n.fieldNotesLabel,
                hintText: l10n.fieldNotesHint,
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: EmeraldPrimaryButton(
                label: widget.viewModel.isSubmitting
                    ? l10n.savingRequest
                    : l10n.submitRequest,
                icon: Icons.send_rounded,
                onPressed: widget.viewModel.isSubmitting ? () {} : _submit,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRequestsList(BuildContext context, ClearzoneStrings l10n) {
    final requests = widget.viewModel.requests;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 4,
          children: [
            Text(
              l10n.yourRequestsHeader(requests.length),
              style: l10n.displayStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.5,
                color: ClearzoneColors.mint,
              ),
            ),
            Text(
              l10n.tapToUpdateStatus,
              style: l10n.bodyStyle(
                fontSize: 11.5,
                color: ClearzoneColors.textMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (widget.viewModel.isLoading)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: CircularProgressIndicator(color: ClearzoneColors.emerald),
            ),
          )
        else if (requests.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: ClearzoneColors.forestDarker,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: ClearzoneColors.forestBorder),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.assignment_outlined,
                  size: 38,
                  color: ClearzoneColors.mint,
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.noRequestsYet,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.noRequestsHint,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          )
        else
          Column(
            children: [
              for (var i = 0; i < requests.length; i++) ...[
                _RequestCard(
                  request: requests[i],
                  onCycleStatus: () =>
                      widget.viewModel.cycleStatus(requests[i].id),
                  onDelete: () =>
                      widget.viewModel.deleteRequest(requests[i].id),
                ),
                if (i < requests.length - 1) const SizedBox(height: 14),
              ],
            ],
          ),
      ],
    );
  }
}

class _RequestCard extends StatelessWidget {
  const _RequestCard({
    required this.request,
    required this.onCycleStatus,
    required this.onDelete,
  });

  final ConsultationRequest request;
  final VoidCallback onCycleStatus;
  final VoidCallback onDelete;

  Color _statusColor(RequestStatus status) => switch (status) {
        RequestStatus.underReview => ClearzoneColors.warningAmber,
        RequestStatus.scheduled => ClearzoneColors.infoTeal,
        RequestStatus.proposalSent => ClearzoneColors.emerald,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    final badgeColor = _statusColor(request.status);
    final localizedSectorTitle =
        ClearzoneLocalizedCatalog.sectorTitleForStoredValue(
      request.propertyType,
      l10n.language,
    );

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: ClearzoneColors.forestDarker,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: ClearzoneColors.forestBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(
                    request.id,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: l10n.displayStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.0,
                      color: ClearzoneColors.textMuted,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                flex: 0,
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: onCycleStatus,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: badgeColor.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: badgeColor.withValues(alpha: 0.6),
                      ),
                    ),
                    child: Text(
                      l10n.statusLabel(request.status),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: l10n.displayStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: badgeColor,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              IconButton(
                onPressed: onDelete,
                tooltip: l10n.deleteTooltip,
                visualDensity: VisualDensity.compact,
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  size: 18,
                  color: ClearzoneColors.textMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            request.clientName,
            style: l10n.displayStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: ClearzoneColors.textWhite,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${l10n.countryName(request.country)}  •  $localizedSectorTitle',
            style: l10n.bodyStyle(
              fontSize: 12.5,
              color: ClearzoneColors.mint,
            ),
          ),
          if (request.propertySize.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              l10n.areaLabel(request.propertySize, request.preferredDate),
              style: l10n.bodyStyle(
                fontSize: 12,
                color: ClearzoneColors.textMuted,
              ),
            ),
          ],
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final id in request.serviceIds)
                if (ClearzoneLocalizedCatalog.findServiceById(
                  id,
                  l10n.language,
                )
                    case final service?)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: ClearzoneColors.forestSurface,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      service.shortTitle.replaceAll('\n', ' '),
                      style: l10n.bodyStyle(
                        fontSize: 11.5,
                        color: ClearzoneColors.textBody,
                      ),
                    ),
                  ),
            ],
          ),
          if (request.notes.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              request.notes,
              style: l10n.bodyStyle(
                fontSize: 12.5,
                color: ClearzoneColors.textBody,
                height: 1.45,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
