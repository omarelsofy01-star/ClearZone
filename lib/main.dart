import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:material_ui/material_ui.dart' hide GlobalMaterialLocalizations;
import 'data/repositories/consultation_repository.dart';
import 'data/services/local_storage_service.dart';
import 'l10n/app_language.dart';
import 'l10n/clearzone_strings.dart';
import 'l10n/locale_controller.dart';
import 'ui/core/theme/clearzone_theme.dart';
import 'ui/features/requests/view_models/requests_view_model.dart';
import 'ui/features/sectors/view_models/sectors_view_model.dart';
import 'ui/features/services/view_models/services_view_model.dart';
import 'ui/features/shell/view_models/app_shell_view_model.dart';
import 'ui/features/shell/views/app_shell_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: ClearzoneColors.forestDarker,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const ClearzoneApp());
}

class ClearzoneApp extends StatefulWidget {
  const ClearzoneApp({
    super.key,
    this.skipSplash = false,
    this.initialLanguage = AppLanguage.en,
  });

  final bool skipSplash;
  final AppLanguage initialLanguage;

  @override
  State<ClearzoneApp> createState() => _ClearzoneAppState();
}

class _ClearzoneAppState extends State<ClearzoneApp> {
  late final AppShellViewModel _shellViewModel;
  late final LocaleController _localeController;
  late final ServicesViewModel _servicesViewModel;
  late final SectorsViewModel _sectorsViewModel;
  late final RequestsViewModel _requestsViewModel;

  @override
  void initState() {
    super.initState();
    final storage = LocalStorageService();
    _shellViewModel = AppShellViewModel();
    if (widget.skipSplash) {
      _shellViewModel.dismissSplash();
    }
    _localeController = LocaleController(
      storageService: storage,
      initialLanguage: widget.initialLanguage,
    )..loadSavedLanguage();
    _servicesViewModel = ServicesViewModel();
    _sectorsViewModel = SectorsViewModel();
    _requestsViewModel = RequestsViewModel(
      repository: ConsultationRepository(storageService: storage),
    )..load();
  }

  @override
  void dispose() {
    _shellViewModel.dispose();
    _localeController.dispose();
    _servicesViewModel.dispose();
    _sectorsViewModel.dispose();
    _requestsViewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _localeController,
      builder: (context, _) {
        final l10n = ClearzoneStrings.forLanguage(_localeController.language);
        return MaterialApp(
          title: l10n.appTitle,
          debugShowCheckedModeBanner: false,
          locale: _localeController.locale,
          supportedLocales: [
            for (final lang in AppLanguage.values) lang.locale,
          ],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: ClearzoneTheme.darkTheme(language: _localeController.language),
          home: AppShellView(
            shellViewModel: _shellViewModel,
            localeController: _localeController,
            servicesViewModel: _servicesViewModel,
            sectorsViewModel: _sectorsViewModel,
            requestsViewModel: _requestsViewModel,
          ),
        );
      },
    );
  }
}
