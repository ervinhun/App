import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:app/core/featureflags/feature_flags.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/theme/app_palette.dart';
import 'package:app/features/auth/presentation/auth_controller.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/core/utils/ids.dart';
import 'package:app/features/food/data/food_items_controller.dart';
import 'package:app/features/food/data/product_catalog_api.dart';
import 'package:app/features/food/domain/food_item.dart';
import 'package:app/features/food/domain/product_type.dart';
import 'package:app/features/food/presentation/widgets/product_type_picker.dart';
import 'package:app/features/fridges/data/fridge_spaces_controller.dart';
import 'package:app/features/scanning/domain/scanned_product.dart';
import 'package:app/features/scanning/presentation/scan_flow.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/l10n/product_names.dart';

/// "Add manual": type in something that wasn't scanned, or change [editing].
///
/// Pops with the new or changed [FoodItem] once it's been saved.
class AddFoodScreen extends ConsumerStatefulWidget {
  const AddFoodScreen({
    super.key,
    this.storage = StorageLocation.fridge,
    this.initialProduct,
    this.editing,
  });

  /// The food being changed, if this edits rather than adds.
  final FoodItem? editing;

  /// A product the user scanned before coming here.
  final ScannedProduct? initialProduct;

  /// Where it goes unless the user picks somewhere else.
  final StorageLocation storage;

  @override
  ConsumerState<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends ConsumerState<AddFoodScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _amount = TextEditingController();
  final _subcategory = TextEditingController();
  // The fridge space's storage only, if there is one: a guest, or offline
  // before the spaces loaded, has all three.
  late final _storages =
      ref.read(fridgeSpacesProvider).value?.current?.storages ??
      StorageLocation.values;
  late StorageLocation _storage =
      widget.editing?.storage ??
      (_storages.contains(widget.storage) ? widget.storage : _storages.first);
  ProductType? _type;
  DateTime? _bestBefore;

  /// Whether the user picked the date, rather than taking the suggestion.
  bool _datePicked = false;
  bool _showTypeError = false;

  /// Why the type was cleared, after the user moved it somewhere it isn't
  /// kept.
  String? _typeNote;

  /// The type moving it cleared, which comes back if it's moved somewhere the
  /// type is kept.
  ProductType? _clearedType;

  bool _editingNameFilled = false;

  DateTime get _today => _daysFromToday(0);

  /// Calendar days, not 24-hour periods, so it stays on midnight across a
  /// daylight-saving change.
  DateTime _daysFromToday(int days) {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day + days);
  }

  @override
  void initState() {
    super.initState();
    final scanned = widget.initialProduct;
    if (scanned != null) _fill(scanned);
    if (widget.editing case final item?) {
      _amount.text = item.amount;
      _subcategory.text = item.subcategory ?? '';
      _bestBefore = item.bestBefore;
      _datePicked = true;
      // Food of a type the catalogue no longer has needs a type again.
      _type = (ref.read(productTypesProvider).value ?? const [])
          .where(
            (t) =>
                t.name == item.productType &&
                t.category == item.productCategory,
          )
          .firstOrNull;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // In the app's language while it's the type's name (see foodName), which
    // needs the context, so not in initState.
    if (widget.editing case final item? when !_editingNameFilled) {
      _editingNameFilled = true;
      _name.text = context.foodName(item);
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _amount.dispose();
    _subcategory.dispose();
    super.dispose();
  }

  /// [type]'s name as shown, which is also what the name field is filled with.
  String? _typeName(ProductType? type) =>
      type == null ? null : context.typeName(type.category, type.name);

  Future<void> _pickType() async {
    final type = await showProductTypePicker(
      context,
      storage: _storage,
      category: _type?.category,
    );
    if (type == null || !mounted) return;
    setState(() {
      // Keep a name the user typed; replace one we filled in.
      if (_name.text.trim().isEmpty || _name.text == _typeName(_type)) {
        _name.text = _typeName(type)!;
      }
      _type = type;
      _clearedType = null;
      _showTypeError = false;
      _typeNote = null;
      _suggestDate();
    });
  }

  /// Suggests when it's best before from its type and where it goes, unless
  /// the user picked a date.
  void _suggestDate() {
    final days = _type?.expiryDaysIn(_storage);
    if (days == null || _datePicked) return;
    _bestBefore = _daysFromToday(days);
  }

  /// The picker only offers what's kept in [storage], so a type that isn't is
  /// cleared, along with what was filled in from it. It comes back when the
  /// food goes back somewhere the type is kept.
  void _changeStorage(StorageLocation storage) {
    setState(() {
      _storage = storage;
      if (_clearedType case final cleared? when _type == null) {
        if (cleared.keepsIn(storage)) {
          if (_name.text.trim().isEmpty) _name.text = _typeName(cleared)!;
          _type = cleared;
          _clearedType = null;
          _typeNote = null;
        } else {
          _typeNote = context.l10n.addFoodTypeNotKeptIn(
            storage.name,
            _typeName(cleared)!,
          );
        }
      }
      final type = _type;
      if (type == null || type.keepsIn(storage)) {
        _suggestDate();
        return;
      }
      if (_name.text == _typeName(type)) _name.clear();
      if (!_datePicked) _bestBefore = null;
      _type = null;
      _clearedType = type;
      _typeNote = context.l10n.addFoodTypeNotKeptIn(
        storage.name,
        _typeName(type)!,
      );
    });
  }

  Future<void> _pickDate() async {
    final today = _today;
    final date = await showDatePicker(
      context: context,
      initialDate: _bestBefore ?? today,
      // Food being changed may be older than that.
      firstDate: [
        _daysFromToday(-30),
        ?_bestBefore,
      ].reduce((a, b) => a.isBefore(b) ? a : b),
      lastDate: _daysFromToday(365 * 5),
      helpText: context.l10n.addFoodBestBefore,
    );
    if (date == null) return;
    setState(() {
      _bestBefore = date;
      _datePicked = true;
    });
  }

  /// Fills in the name, amount and type of a scanned barcode.
  Future<void> _scan() async {
    final product = await scanProduct(context);
    if (product == null || !mounted) return;
    setState(() => _fill(product));
  }

  void _fill(ScannedProduct product) {
    _name.text = product.name;
    // Replaces the amount too: it belonged to the product before.
    _amount.text = product.quantity;
    _subcategory.clear();
    final type = product.type;
    _clearedType = null;
    if (type != null && type.keepsIn(_storage)) {
      _type = type;
      _showTypeError = false;
      _typeNote = null;
      _suggestDate();
    } else {
      // The old type belongs to another product.
      _type = null;
      if (!_datePicked) _bestBefore = null;
      _typeNote = type == null
          ? null
          : context.l10n.addFoodTypeNotKeptIn(_storage.name, _typeName(type)!);
    }
  }

  void _save() {
    final type = _type;
    final valid = _formKey.currentState!.validate();
    setState(() => _showTypeError = type == null);
    if (!valid || type == null) return;

    final editing = widget.editing;
    final bestBefore =
        _bestBefore ??
        _daysFromToday(type.expiryDaysIn(_storage) ?? type.defaultExpiryDays);
    final openedExpiresOn = editing?.openedExpiresOn;
    final item = FoodItem(
      id: editing?.id ?? newId(),
      // Kept in English while it's the type's name as filled in, so it shows
      // in whichever language the app is in (see foodName).
      name: _name.text.trim() == _typeName(type)
          ? type.name
          : _name.text.trim(),
      amount: _amount.text.trim(),
      category: type.group,
      productCategory: type.category,
      productType: type.name,
      subcategory: _subcategory.text.trim().isEmpty
          ? null
          : _subcategory.text.trim(),
      storage: _storage,
      bestBefore: bestBefore,
      // The backend dates additions in UTC, so this does too.
      addedOn: editing == null ? DateTime.now().toUtc() : editing.addedOn,
      openedOn: editing?.openedOn,
      // Opened food still has to be eaten by its printed date.
      openedExpiresOn:
          openedExpiresOn != null && bestBefore.isBefore(openedExpiresOn)
          ? bestBefore
          : openedExpiresOn,
    );
    final food = ref.read(foodItemsProvider.notifier);
    editing == null ? food.add(item) : food.replace(item);
    context.pop(item);
  }

  @override
  Widget build(BuildContext context) {
    final bestBefore = _bestBefore;
    final l10n = context.l10n;
    // Scanning is a feature flag (by country), and only for signed-in users.
    final canScan =
        ref.watch(authControllerProvider).value != null &&
        (ref.watch(featureEnabledProvider('barcodeScanning')).value ?? false);
    return Scaffold(
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: Theme.of(context).brightness == Brightness.dark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 14, 24, 28),
              children: [
                Row(
                  children: [
                    Expanded(child: _BackButton(onTap: () => context.pop())),
                    if (canScan)
                      IconButton(
                        tooltip: l10n.scanTitle,
                        icon: Icon(
                          LucideIcons.scanBarcode,
                          color: context._brand,
                        ),
                        onPressed: _scan,
                      ),
                  ],
                ),
                const SizedBox(height: 7),
                Text(
                  widget.editing == null
                      ? l10n.addFoodTitle
                      : l10n.editFoodTitle,
                  style: AppText.nunito(
                    32,
                    FontWeight.w900,
                    context._text,
                    height: 1.12,
                  ).copyWith(letterSpacing: -0.8),
                ),
                const SizedBox(height: 7),
                Text(
                  l10n.addFoodSubtitle,
                  style: AppText.nunito(
                    13,
                    FontWeight.w400,
                    context._text,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 24),
                _FormCard(
                  children: [
                    _Field(
                      label: l10n.addFoodWhereDoesItGo,
                      child: _StorageChoices(
                        storages: _storages,
                        selected: _storage,
                        onSelected: _changeStorage,
                      ),
                    ),
                    _Field(
                      label: l10n.addFoodWhatIsIt,
                      error: _showTypeError ? l10n.addFoodTypeRequired : null,
                      note: _typeNote,
                      child: _TypeField(type: _type, onTap: _pickType),
                    ),
                    _Field(
                      label: l10n.addFoodName,
                      child: _TextInput(
                        controller: _name,
                        hint: l10n.addFoodNameHint,
                        textCapitalization: TextCapitalization.sentences,
                        validator: (value) =>
                            value == null || value.trim().isEmpty
                            ? l10n.addFoodNameRequired
                            : null,
                      ),
                    ),
                    _Field(
                      label: l10n.addFoodSubcategory,
                      child: _TextInput(
                        controller: _subcategory,
                        hint: l10n.addFoodSubcategoryHint,
                        textCapitalization: TextCapitalization.sentences,
                      ),
                    ),
                    _Field(
                      label: l10n.addFoodAmount,
                      child: _TextInput(
                        controller: _amount,
                        hint: l10n.addFoodAmountHint,
                      ),
                    ),
                    _Field(
                      label: l10n.addFoodBestBefore,
                      child: _DateField(
                        date: bestBefore,
                        suggested: bestBefore != null && !_datePicked,
                        onTap: _pickDate,
                      ),
                    ),
                    _PrimaryButton(
                      label: widget.editing == null
                          ? l10n.addFoodAddTo(_storage.name)
                          : l10n.editFoodSave,
                      onPressed: _save,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Back to My food: just the arrow, with a full-size tap target.
class _BackButton extends StatelessWidget {
  const _BackButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: IconButton(
      onPressed: onTap,
      tooltip: context.l10n.commonBack,
      icon: const Icon(LucideIcons.arrowLeft, size: 24),
      color: context.palette.brandPrimary,
      // Lines the arrow up with the title below.
      style: IconButton.styleFrom(padding: EdgeInsets.zero),
      constraints: const BoxConstraints.tightFor(width: 40, height: 40),
      alignment: Alignment.centerLeft,
    ),
  );
}

/// The white, rounded panel the form sits in.
class _FormCard extends StatelessWidget {
  const _FormCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: context._surface,
      borderRadius: BorderRadius.circular(24),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0D0D4F6B),
          offset: Offset(0, 4),
          blurRadius: 16,
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: children,
    ),
  );
}

/// A small label above a control, and an error under it.
class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.child,
    this.error,
    this.note,
  });

  final String label;
  final Widget child;
  final String? error;

  /// A hint under the control, shown when there's no [error].
  final String? note;

  @override
  Widget build(BuildContext context) {
    final error = this.error;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: AppText.nunito(11, FontWeight.w800, context._text)),
        const SizedBox(height: 6),
        child,
        if (error != null) ...[
          const SizedBox(height: 4),
          Text(
            error,
            style: AppText.nunito(11, FontWeight.w600, AppColors.statusSoon),
          ),
        ] else if (note case final note?) ...[
          const SizedBox(height: 4),
          Text(
            note,
            style: AppText.nunito(11, FontWeight.w600, context._brand),
          ),
        ],
      ],
    );
  }
}

BoxDecoration _outlined(BuildContext context, {bool error = false}) =>
    BoxDecoration(
      color: context._surface,
      border: Border.all(
        color: error ? AppColors.statusSoon : context._textSoft,
      ),
      borderRadius: BorderRadius.circular(12),
    );

class _TypeField extends StatelessWidget {
  const _TypeField({required this.type, required this.onTap});

  final ProductType? type;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final type = this.type;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Ink(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: _outlined(context),
          child: Row(
            spacing: 8,
            children: [
              if (type == null) ...[
                const SizedBox(width: 3),
                Icon(LucideIcons.search, size: 16, color: context._accent),
                Expanded(
                  child: Text(
                    context.l10n.addFoodChooseType,
                    style: AppText.nunito(
                      13,
                      FontWeight.w400,
                      context._textSoft,
                    ),
                  ),
                ),
              ] else ...[
                ProductTypeEmblem(type),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.typeName(type.category, type.name),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.nunito(
                          13,
                          FontWeight.w900,
                          context._text,
                        ),
                      ),
                      if (type.category.isNotEmpty)
                        Text(
                          context.categoryName(type.category),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.nunito(
                            11,
                            FontWeight.w400,
                            context._text,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
              Icon(LucideIcons.chevronDown, size: 14, color: context._accent),
              const SizedBox(width: 3),
            ],
          ),
        ),
      ),
    );
  }
}

class _TextInput extends StatelessWidget {
  const _TextInput({
    required this.controller,
    required this.hint,
    this.validator,
    this.textCapitalization = TextCapitalization.none,
  });

  final TextEditingController controller;
  final String hint;
  final FormFieldValidator<String>? validator;
  final TextCapitalization textCapitalization;

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(12)),
      borderSide: BorderSide(color: color),
    );
    return TextFormField(
      controller: controller,
      validator: validator,
      textCapitalization: textCapitalization,
      textInputAction: TextInputAction.next,
      cursorColor: context._accent,
      style: AppText.nunito(15, FontWeight.w900, context._text),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppText.nunito(13, FontWeight.w400, context._textSoft),
        errorStyle: AppText.nunito(11, FontWeight.w600, AppColors.statusSoon),
        isDense: true,
        filled: true,
        fillColor: context._surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
        border: border(context._textSoft),
        enabledBorder: border(context._textSoft),
        focusedBorder: border(context._accent),
        errorBorder: border(AppColors.statusSoon),
        focusedErrorBorder: border(AppColors.statusSoon),
      ),
    );
  }
}

/// Fridge / Freezer / Pantry pills, as on the Expiry Defaults screen.
class _StorageChoices extends StatelessWidget {
  const _StorageChoices({
    required this.storages,
    required this.selected,
    required this.onSelected,
  });

  final List<StorageLocation> storages;
  final StorageLocation selected;
  final ValueChanged<StorageLocation> onSelected;

  @override
  Widget build(BuildContext context) => Row(
    spacing: 8,
    children: [
      for (final storage in storages)
        Expanded(
          child: Semantics(
            selected: storage == selected,
            button: true,
            child: Material(
              color: storage == selected ? context._brand : context._pillIdle,
              shape: const StadiumBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => onSelected(storage),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    context.l10n.storage(storage.name),
                    textAlign: TextAlign.center,
                    style: AppText.nunito(
                      14,
                      FontWeight.w800,
                      storage == selected ? context._surface : context._text,
                      height: 20 / 14,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
    ],
  );
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.date,
    required this.suggested,
    required this.onTap,
  });

  final DateTime? date;

  /// Whether [date] came from the product type rather than the user.
  final bool suggested;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final date = this.date;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Ink(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: _outlined(context),
          child: Row(
            spacing: 8,
            children: [
              Icon(LucideIcons.calendar, size: 16, color: context._accent),
              Expanded(
                child: date == null
                    ? Text(
                        context.l10n.addFoodDatePlaceholder,
                        style: AppText.nunito(
                          13,
                          FontWeight.w400,
                          context._textSoft,
                        ),
                      )
                    : Text(
                        DateFormat.yMMMEd(context.l10n.localeName).format(date),
                        style: AppText.nunito(
                          15,
                          FontWeight.w900,
                          context._text,
                        ),
                      ),
              ),
              if (suggested)
                Text(
                  context.l10n.addFoodSuggested,
                  style: AppText.nunito(11, FontWeight.w400, context._textSoft),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Material(
    color: context._brand,
    borderRadius: BorderRadius.circular(16),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onPressed,
      child: SizedBox(
        height: 46,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            Icon(LucideIcons.check, size: 16, color: context._surface),
            Text(
              label,
              style: AppText.nunito(14, FontWeight.w900, context._surface),
            ),
          ],
        ),
      ),
    ),
  );
}

/// The form's colours from the theme, so it reads in the dark theme too.
extension on BuildContext {
  ColorScheme get _scheme => Theme.of(this).colorScheme;
  bool get _isDark => Theme.of(this).brightness == Brightness.dark;
  Color get _text => _scheme.onSurface;
  Color get _textSoft => _scheme.onSurfaceVariant;
  Color get _surface => _scheme.surface;
  Color get _brand => _scheme.primary;
  Color get _accent => _isDark ? _scheme.primary : AppColors.brandAccent;
  Color get _pillIdle =>
      _isDark ? AppColors.darkSurfaceBlue : AppColors.surfaceBlue;
}
