// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FoodItemsTable extends FoodItems
    with TableInfo<$FoodItemsTable, FoodItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<String> amount = GeneratedColumn<String>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<FoodCategory, String> category =
      GeneratedColumn<String>(
        'category',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<FoodCategory>($FoodItemsTable.$convertercategory);
  static const VerificationMeta _productCategoryMeta = const VerificationMeta(
    'productCategory',
  );
  @override
  late final GeneratedColumn<String> productCategory = GeneratedColumn<String>(
    'product_category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productTypeMeta = const VerificationMeta(
    'productType',
  );
  @override
  late final GeneratedColumn<String> productType = GeneratedColumn<String>(
    'product_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subcategoryMeta = const VerificationMeta(
    'subcategory',
  );
  @override
  late final GeneratedColumn<String> subcategory = GeneratedColumn<String>(
    'subcategory',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<StorageLocation, String> storage =
      GeneratedColumn<String>(
        'storage',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<StorageLocation>($FoodItemsTable.$converterstorage);
  static const VerificationMeta _bestBeforeMeta = const VerificationMeta(
    'bestBefore',
  );
  @override
  late final GeneratedColumn<DateTime> bestBefore = GeneratedColumn<DateTime>(
    'best_before',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _openedOnMeta = const VerificationMeta(
    'openedOn',
  );
  @override
  late final GeneratedColumn<DateTime> openedOn = GeneratedColumn<DateTime>(
    'opened_on',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openedExpiresOnMeta = const VerificationMeta(
    'openedExpiresOn',
  );
  @override
  late final GeneratedColumn<DateTime> openedExpiresOn =
      GeneratedColumn<DateTime>(
        'opened_expires_on',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _addedOnMeta = const VerificationMeta(
    'addedOn',
  );
  @override
  late final GeneratedColumn<DateTime> addedOn = GeneratedColumn<DateTime>(
    'added_on',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fridgeIdMeta = const VerificationMeta(
    'fridgeId',
  );
  @override
  late final GeneratedColumn<String> fridgeId = GeneratedColumn<String>(
    'fridge_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  @override
  late final GeneratedColumn<String> ownerId = GeneratedColumn<String>(
    'owner_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _onServerMeta = const VerificationMeta(
    'onServer',
  );
  @override
  late final GeneratedColumn<bool> onServer = GeneratedColumn<bool>(
    'on_server',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("on_server" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    amount,
    category,
    productCategory,
    productType,
    subcategory,
    storage,
    bestBefore,
    openedOn,
    openedExpiresOn,
    addedOn,
    fridgeId,
    ownerId,
    onServer,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('product_category')) {
      context.handle(
        _productCategoryMeta,
        productCategory.isAcceptableOrUnknown(
          data['product_category']!,
          _productCategoryMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_productCategoryMeta);
    }
    if (data.containsKey('product_type')) {
      context.handle(
        _productTypeMeta,
        productType.isAcceptableOrUnknown(
          data['product_type']!,
          _productTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_productTypeMeta);
    }
    if (data.containsKey('subcategory')) {
      context.handle(
        _subcategoryMeta,
        subcategory.isAcceptableOrUnknown(
          data['subcategory']!,
          _subcategoryMeta,
        ),
      );
    }
    if (data.containsKey('best_before')) {
      context.handle(
        _bestBeforeMeta,
        bestBefore.isAcceptableOrUnknown(data['best_before']!, _bestBeforeMeta),
      );
    } else if (isInserting) {
      context.missing(_bestBeforeMeta);
    }
    if (data.containsKey('opened_on')) {
      context.handle(
        _openedOnMeta,
        openedOn.isAcceptableOrUnknown(data['opened_on']!, _openedOnMeta),
      );
    }
    if (data.containsKey('opened_expires_on')) {
      context.handle(
        _openedExpiresOnMeta,
        openedExpiresOn.isAcceptableOrUnknown(
          data['opened_expires_on']!,
          _openedExpiresOnMeta,
        ),
      );
    }
    if (data.containsKey('added_on')) {
      context.handle(
        _addedOnMeta,
        addedOn.isAcceptableOrUnknown(data['added_on']!, _addedOnMeta),
      );
    }
    if (data.containsKey('fridge_id')) {
      context.handle(
        _fridgeIdMeta,
        fridgeId.isAcceptableOrUnknown(data['fridge_id']!, _fridgeIdMeta),
      );
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    }
    if (data.containsKey('on_server')) {
      context.handle(
        _onServerMeta,
        onServer.isAcceptableOrUnknown(data['on_server']!, _onServerMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}amount'],
      )!,
      category: $FoodItemsTable.$convertercategory.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}category'],
        )!,
      ),
      productCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_category'],
      )!,
      productType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_type'],
      )!,
      subcategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subcategory'],
      ),
      storage: $FoodItemsTable.$converterstorage.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}storage'],
        )!,
      ),
      bestBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}best_before'],
      )!,
      openedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}opened_on'],
      ),
      openedExpiresOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}opened_expires_on'],
      ),
      addedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_on'],
      ),
      fridgeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fridge_id'],
      ),
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      ),
      onServer: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}on_server'],
      )!,
    );
  }

  @override
  $FoodItemsTable createAlias(String alias) {
    return $FoodItemsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<FoodCategory, String, String> $convertercategory =
      const EnumNameConverter<FoodCategory>(FoodCategory.values);
  static JsonTypeConverter2<StorageLocation, String, String> $converterstorage =
      const EnumNameConverter<StorageLocation>(StorageLocation.values);
}

class FoodItemRow extends DataClass implements Insertable<FoodItemRow> {
  final String id;
  final String name;
  final String amount;
  final FoodCategory category;
  final String productCategory;
  final String productType;
  final String? subcategory;
  final StorageLocation storage;
  final DateTime bestBefore;
  final DateTime? openedOn;
  final DateTime? openedExpiresOn;
  final DateTime? addedOn;

  /// The fridge the item is in. Not filled in yet: the sync keeps one fridge
  /// in step (`selectedFridgeProvider`).
  final String? fridgeId;

  /// The account whose food this is, or null for a guest's: added without an
  /// account, and kept on the phone until one takes it.
  final String? ownerId;

  /// Whether the backend has this item, so removing it needs a request.
  final bool onServer;
  const FoodItemRow({
    required this.id,
    required this.name,
    required this.amount,
    required this.category,
    required this.productCategory,
    required this.productType,
    this.subcategory,
    required this.storage,
    required this.bestBefore,
    this.openedOn,
    this.openedExpiresOn,
    this.addedOn,
    this.fridgeId,
    this.ownerId,
    required this.onServer,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['amount'] = Variable<String>(amount);
    {
      map['category'] = Variable<String>(
        $FoodItemsTable.$convertercategory.toSql(category),
      );
    }
    map['product_category'] = Variable<String>(productCategory);
    map['product_type'] = Variable<String>(productType);
    if (!nullToAbsent || subcategory != null) {
      map['subcategory'] = Variable<String>(subcategory);
    }
    {
      map['storage'] = Variable<String>(
        $FoodItemsTable.$converterstorage.toSql(storage),
      );
    }
    map['best_before'] = Variable<DateTime>(bestBefore);
    if (!nullToAbsent || openedOn != null) {
      map['opened_on'] = Variable<DateTime>(openedOn);
    }
    if (!nullToAbsent || openedExpiresOn != null) {
      map['opened_expires_on'] = Variable<DateTime>(openedExpiresOn);
    }
    if (!nullToAbsent || addedOn != null) {
      map['added_on'] = Variable<DateTime>(addedOn);
    }
    if (!nullToAbsent || fridgeId != null) {
      map['fridge_id'] = Variable<String>(fridgeId);
    }
    if (!nullToAbsent || ownerId != null) {
      map['owner_id'] = Variable<String>(ownerId);
    }
    map['on_server'] = Variable<bool>(onServer);
    return map;
  }

  FoodItemsCompanion toCompanion(bool nullToAbsent) {
    return FoodItemsCompanion(
      id: Value(id),
      name: Value(name),
      amount: Value(amount),
      category: Value(category),
      productCategory: Value(productCategory),
      productType: Value(productType),
      subcategory: subcategory == null && nullToAbsent
          ? const Value.absent()
          : Value(subcategory),
      storage: Value(storage),
      bestBefore: Value(bestBefore),
      openedOn: openedOn == null && nullToAbsent
          ? const Value.absent()
          : Value(openedOn),
      openedExpiresOn: openedExpiresOn == null && nullToAbsent
          ? const Value.absent()
          : Value(openedExpiresOn),
      addedOn: addedOn == null && nullToAbsent
          ? const Value.absent()
          : Value(addedOn),
      fridgeId: fridgeId == null && nullToAbsent
          ? const Value.absent()
          : Value(fridgeId),
      ownerId: ownerId == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerId),
      onServer: Value(onServer),
    );
  }

  factory FoodItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodItemRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      amount: serializer.fromJson<String>(json['amount']),
      category: $FoodItemsTable.$convertercategory.fromJson(
        serializer.fromJson<String>(json['category']),
      ),
      productCategory: serializer.fromJson<String>(json['productCategory']),
      productType: serializer.fromJson<String>(json['productType']),
      subcategory: serializer.fromJson<String?>(json['subcategory']),
      storage: $FoodItemsTable.$converterstorage.fromJson(
        serializer.fromJson<String>(json['storage']),
      ),
      bestBefore: serializer.fromJson<DateTime>(json['bestBefore']),
      openedOn: serializer.fromJson<DateTime?>(json['openedOn']),
      openedExpiresOn: serializer.fromJson<DateTime?>(json['openedExpiresOn']),
      addedOn: serializer.fromJson<DateTime?>(json['addedOn']),
      fridgeId: serializer.fromJson<String?>(json['fridgeId']),
      ownerId: serializer.fromJson<String?>(json['ownerId']),
      onServer: serializer.fromJson<bool>(json['onServer']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'amount': serializer.toJson<String>(amount),
      'category': serializer.toJson<String>(
        $FoodItemsTable.$convertercategory.toJson(category),
      ),
      'productCategory': serializer.toJson<String>(productCategory),
      'productType': serializer.toJson<String>(productType),
      'subcategory': serializer.toJson<String?>(subcategory),
      'storage': serializer.toJson<String>(
        $FoodItemsTable.$converterstorage.toJson(storage),
      ),
      'bestBefore': serializer.toJson<DateTime>(bestBefore),
      'openedOn': serializer.toJson<DateTime?>(openedOn),
      'openedExpiresOn': serializer.toJson<DateTime?>(openedExpiresOn),
      'addedOn': serializer.toJson<DateTime?>(addedOn),
      'fridgeId': serializer.toJson<String?>(fridgeId),
      'ownerId': serializer.toJson<String?>(ownerId),
      'onServer': serializer.toJson<bool>(onServer),
    };
  }

  FoodItemRow copyWith({
    String? id,
    String? name,
    String? amount,
    FoodCategory? category,
    String? productCategory,
    String? productType,
    Value<String?> subcategory = const Value.absent(),
    StorageLocation? storage,
    DateTime? bestBefore,
    Value<DateTime?> openedOn = const Value.absent(),
    Value<DateTime?> openedExpiresOn = const Value.absent(),
    Value<DateTime?> addedOn = const Value.absent(),
    Value<String?> fridgeId = const Value.absent(),
    Value<String?> ownerId = const Value.absent(),
    bool? onServer,
  }) => FoodItemRow(
    id: id ?? this.id,
    name: name ?? this.name,
    amount: amount ?? this.amount,
    category: category ?? this.category,
    productCategory: productCategory ?? this.productCategory,
    productType: productType ?? this.productType,
    subcategory: subcategory.present ? subcategory.value : this.subcategory,
    storage: storage ?? this.storage,
    bestBefore: bestBefore ?? this.bestBefore,
    openedOn: openedOn.present ? openedOn.value : this.openedOn,
    openedExpiresOn: openedExpiresOn.present
        ? openedExpiresOn.value
        : this.openedExpiresOn,
    addedOn: addedOn.present ? addedOn.value : this.addedOn,
    fridgeId: fridgeId.present ? fridgeId.value : this.fridgeId,
    ownerId: ownerId.present ? ownerId.value : this.ownerId,
    onServer: onServer ?? this.onServer,
  );
  FoodItemRow copyWithCompanion(FoodItemsCompanion data) {
    return FoodItemRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      amount: data.amount.present ? data.amount.value : this.amount,
      category: data.category.present ? data.category.value : this.category,
      productCategory: data.productCategory.present
          ? data.productCategory.value
          : this.productCategory,
      productType: data.productType.present
          ? data.productType.value
          : this.productType,
      subcategory: data.subcategory.present
          ? data.subcategory.value
          : this.subcategory,
      storage: data.storage.present ? data.storage.value : this.storage,
      bestBefore: data.bestBefore.present
          ? data.bestBefore.value
          : this.bestBefore,
      openedOn: data.openedOn.present ? data.openedOn.value : this.openedOn,
      openedExpiresOn: data.openedExpiresOn.present
          ? data.openedExpiresOn.value
          : this.openedExpiresOn,
      addedOn: data.addedOn.present ? data.addedOn.value : this.addedOn,
      fridgeId: data.fridgeId.present ? data.fridgeId.value : this.fridgeId,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      onServer: data.onServer.present ? data.onServer.value : this.onServer,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodItemRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('category: $category, ')
          ..write('productCategory: $productCategory, ')
          ..write('productType: $productType, ')
          ..write('subcategory: $subcategory, ')
          ..write('storage: $storage, ')
          ..write('bestBefore: $bestBefore, ')
          ..write('openedOn: $openedOn, ')
          ..write('openedExpiresOn: $openedExpiresOn, ')
          ..write('addedOn: $addedOn, ')
          ..write('fridgeId: $fridgeId, ')
          ..write('ownerId: $ownerId, ')
          ..write('onServer: $onServer')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    amount,
    category,
    productCategory,
    productType,
    subcategory,
    storage,
    bestBefore,
    openedOn,
    openedExpiresOn,
    addedOn,
    fridgeId,
    ownerId,
    onServer,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodItemRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.amount == this.amount &&
          other.category == this.category &&
          other.productCategory == this.productCategory &&
          other.productType == this.productType &&
          other.subcategory == this.subcategory &&
          other.storage == this.storage &&
          other.bestBefore == this.bestBefore &&
          other.openedOn == this.openedOn &&
          other.openedExpiresOn == this.openedExpiresOn &&
          other.addedOn == this.addedOn &&
          other.fridgeId == this.fridgeId &&
          other.ownerId == this.ownerId &&
          other.onServer == this.onServer);
}

class FoodItemsCompanion extends UpdateCompanion<FoodItemRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> amount;
  final Value<FoodCategory> category;
  final Value<String> productCategory;
  final Value<String> productType;
  final Value<String?> subcategory;
  final Value<StorageLocation> storage;
  final Value<DateTime> bestBefore;
  final Value<DateTime?> openedOn;
  final Value<DateTime?> openedExpiresOn;
  final Value<DateTime?> addedOn;
  final Value<String?> fridgeId;
  final Value<String?> ownerId;
  final Value<bool> onServer;
  final Value<int> rowid;
  const FoodItemsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.amount = const Value.absent(),
    this.category = const Value.absent(),
    this.productCategory = const Value.absent(),
    this.productType = const Value.absent(),
    this.subcategory = const Value.absent(),
    this.storage = const Value.absent(),
    this.bestBefore = const Value.absent(),
    this.openedOn = const Value.absent(),
    this.openedExpiresOn = const Value.absent(),
    this.addedOn = const Value.absent(),
    this.fridgeId = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.onServer = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FoodItemsCompanion.insert({
    required String id,
    required String name,
    required String amount,
    required FoodCategory category,
    required String productCategory,
    required String productType,
    this.subcategory = const Value.absent(),
    required StorageLocation storage,
    required DateTime bestBefore,
    this.openedOn = const Value.absent(),
    this.openedExpiresOn = const Value.absent(),
    this.addedOn = const Value.absent(),
    this.fridgeId = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.onServer = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       amount = Value(amount),
       category = Value(category),
       productCategory = Value(productCategory),
       productType = Value(productType),
       storage = Value(storage),
       bestBefore = Value(bestBefore);
  static Insertable<FoodItemRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? amount,
    Expression<String>? category,
    Expression<String>? productCategory,
    Expression<String>? productType,
    Expression<String>? subcategory,
    Expression<String>? storage,
    Expression<DateTime>? bestBefore,
    Expression<DateTime>? openedOn,
    Expression<DateTime>? openedExpiresOn,
    Expression<DateTime>? addedOn,
    Expression<String>? fridgeId,
    Expression<String>? ownerId,
    Expression<bool>? onServer,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (amount != null) 'amount': amount,
      if (category != null) 'category': category,
      if (productCategory != null) 'product_category': productCategory,
      if (productType != null) 'product_type': productType,
      if (subcategory != null) 'subcategory': subcategory,
      if (storage != null) 'storage': storage,
      if (bestBefore != null) 'best_before': bestBefore,
      if (openedOn != null) 'opened_on': openedOn,
      if (openedExpiresOn != null) 'opened_expires_on': openedExpiresOn,
      if (addedOn != null) 'added_on': addedOn,
      if (fridgeId != null) 'fridge_id': fridgeId,
      if (ownerId != null) 'owner_id': ownerId,
      if (onServer != null) 'on_server': onServer,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FoodItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? amount,
    Value<FoodCategory>? category,
    Value<String>? productCategory,
    Value<String>? productType,
    Value<String?>? subcategory,
    Value<StorageLocation>? storage,
    Value<DateTime>? bestBefore,
    Value<DateTime?>? openedOn,
    Value<DateTime?>? openedExpiresOn,
    Value<DateTime?>? addedOn,
    Value<String?>? fridgeId,
    Value<String?>? ownerId,
    Value<bool>? onServer,
    Value<int>? rowid,
  }) {
    return FoodItemsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      productCategory: productCategory ?? this.productCategory,
      productType: productType ?? this.productType,
      subcategory: subcategory ?? this.subcategory,
      storage: storage ?? this.storage,
      bestBefore: bestBefore ?? this.bestBefore,
      openedOn: openedOn ?? this.openedOn,
      openedExpiresOn: openedExpiresOn ?? this.openedExpiresOn,
      addedOn: addedOn ?? this.addedOn,
      fridgeId: fridgeId ?? this.fridgeId,
      ownerId: ownerId ?? this.ownerId,
      onServer: onServer ?? this.onServer,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (amount.present) {
      map['amount'] = Variable<String>(amount.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(
        $FoodItemsTable.$convertercategory.toSql(category.value),
      );
    }
    if (productCategory.present) {
      map['product_category'] = Variable<String>(productCategory.value);
    }
    if (productType.present) {
      map['product_type'] = Variable<String>(productType.value);
    }
    if (subcategory.present) {
      map['subcategory'] = Variable<String>(subcategory.value);
    }
    if (storage.present) {
      map['storage'] = Variable<String>(
        $FoodItemsTable.$converterstorage.toSql(storage.value),
      );
    }
    if (bestBefore.present) {
      map['best_before'] = Variable<DateTime>(bestBefore.value);
    }
    if (openedOn.present) {
      map['opened_on'] = Variable<DateTime>(openedOn.value);
    }
    if (openedExpiresOn.present) {
      map['opened_expires_on'] = Variable<DateTime>(openedExpiresOn.value);
    }
    if (addedOn.present) {
      map['added_on'] = Variable<DateTime>(addedOn.value);
    }
    if (fridgeId.present) {
      map['fridge_id'] = Variable<String>(fridgeId.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (onServer.present) {
      map['on_server'] = Variable<bool>(onServer.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodItemsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('category: $category, ')
          ..write('productCategory: $productCategory, ')
          ..write('productType: $productType, ')
          ..write('subcategory: $subcategory, ')
          ..write('storage: $storage, ')
          ..write('bestBefore: $bestBefore, ')
          ..write('openedOn: $openedOn, ')
          ..write('openedExpiresOn: $openedExpiresOn, ')
          ..write('addedOn: $addedOn, ')
          ..write('fridgeId: $fridgeId, ')
          ..write('ownerId: $ownerId, ')
          ..write('onServer: $onServer, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PendingChangesTable extends PendingChanges
    with TableInfo<$PendingChangesTable, PendingChange> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingChangesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<ChangeKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ChangeKind>($PendingChangesTable.$converterkind);
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<DateTime> changedAt = GeneratedColumn<DateTime>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  @override
  late final GeneratedColumn<String> ownerId = GeneratedColumn<String>(
    'owner_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fridgeIdMeta = const VerificationMeta(
    'fridgeId',
  );
  @override
  late final GeneratedColumn<String> fridgeId = GeneratedColumn<String>(
    'fridge_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    seq,
    itemId,
    kind,
    changedAt,
    ownerId,
    fridgeId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_changes';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingChange> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_changedAtMeta);
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    }
    if (data.containsKey('fridge_id')) {
      context.handle(
        _fridgeIdMeta,
        fridgeId.isAcceptableOrUnknown(data['fridge_id']!, _fridgeIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {seq};
  @override
  PendingChange map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingChange(
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      kind: $PendingChangesTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}changed_at'],
      )!,
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      ),
      fridgeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fridge_id'],
      ),
    );
  }

  @override
  $PendingChangesTable createAlias(String alias) {
    return $PendingChangesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ChangeKind, String, String> $converterkind =
      const EnumNameConverter<ChangeKind>(ChangeKind.values);
}

class PendingChange extends DataClass implements Insertable<PendingChange> {
  final int seq;
  final String itemId;
  final ChangeKind kind;

  /// When the user made the change, which decides who wins when someone else
  /// changed the same item meanwhile.
  final DateTime changedAt;

  /// Whose change it is, as a removed item has no row to say: only that
  /// account's sync sends it, and never a guest's ([FoodItems.ownerId]).
  final String? ownerId;

  /// The fridge to send it to ([FoodItems.fridgeId]). Not filled in yet.
  final String? fridgeId;
  const PendingChange({
    required this.seq,
    required this.itemId,
    required this.kind,
    required this.changedAt,
    this.ownerId,
    this.fridgeId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['seq'] = Variable<int>(seq);
    map['item_id'] = Variable<String>(itemId);
    {
      map['kind'] = Variable<String>(
        $PendingChangesTable.$converterkind.toSql(kind),
      );
    }
    map['changed_at'] = Variable<DateTime>(changedAt);
    if (!nullToAbsent || ownerId != null) {
      map['owner_id'] = Variable<String>(ownerId);
    }
    if (!nullToAbsent || fridgeId != null) {
      map['fridge_id'] = Variable<String>(fridgeId);
    }
    return map;
  }

  PendingChangesCompanion toCompanion(bool nullToAbsent) {
    return PendingChangesCompanion(
      seq: Value(seq),
      itemId: Value(itemId),
      kind: Value(kind),
      changedAt: Value(changedAt),
      ownerId: ownerId == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerId),
      fridgeId: fridgeId == null && nullToAbsent
          ? const Value.absent()
          : Value(fridgeId),
    );
  }

  factory PendingChange.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingChange(
      seq: serializer.fromJson<int>(json['seq']),
      itemId: serializer.fromJson<String>(json['itemId']),
      kind: $PendingChangesTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
      changedAt: serializer.fromJson<DateTime>(json['changedAt']),
      ownerId: serializer.fromJson<String?>(json['ownerId']),
      fridgeId: serializer.fromJson<String?>(json['fridgeId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'seq': serializer.toJson<int>(seq),
      'itemId': serializer.toJson<String>(itemId),
      'kind': serializer.toJson<String>(
        $PendingChangesTable.$converterkind.toJson(kind),
      ),
      'changedAt': serializer.toJson<DateTime>(changedAt),
      'ownerId': serializer.toJson<String?>(ownerId),
      'fridgeId': serializer.toJson<String?>(fridgeId),
    };
  }

  PendingChange copyWith({
    int? seq,
    String? itemId,
    ChangeKind? kind,
    DateTime? changedAt,
    Value<String?> ownerId = const Value.absent(),
    Value<String?> fridgeId = const Value.absent(),
  }) => PendingChange(
    seq: seq ?? this.seq,
    itemId: itemId ?? this.itemId,
    kind: kind ?? this.kind,
    changedAt: changedAt ?? this.changedAt,
    ownerId: ownerId.present ? ownerId.value : this.ownerId,
    fridgeId: fridgeId.present ? fridgeId.value : this.fridgeId,
  );
  PendingChange copyWithCompanion(PendingChangesCompanion data) {
    return PendingChange(
      seq: data.seq.present ? data.seq.value : this.seq,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      kind: data.kind.present ? data.kind.value : this.kind,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      fridgeId: data.fridgeId.present ? data.fridgeId.value : this.fridgeId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingChange(')
          ..write('seq: $seq, ')
          ..write('itemId: $itemId, ')
          ..write('kind: $kind, ')
          ..write('changedAt: $changedAt, ')
          ..write('ownerId: $ownerId, ')
          ..write('fridgeId: $fridgeId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(seq, itemId, kind, changedAt, ownerId, fridgeId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingChange &&
          other.seq == this.seq &&
          other.itemId == this.itemId &&
          other.kind == this.kind &&
          other.changedAt == this.changedAt &&
          other.ownerId == this.ownerId &&
          other.fridgeId == this.fridgeId);
}

class PendingChangesCompanion extends UpdateCompanion<PendingChange> {
  final Value<int> seq;
  final Value<String> itemId;
  final Value<ChangeKind> kind;
  final Value<DateTime> changedAt;
  final Value<String?> ownerId;
  final Value<String?> fridgeId;
  const PendingChangesCompanion({
    this.seq = const Value.absent(),
    this.itemId = const Value.absent(),
    this.kind = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.fridgeId = const Value.absent(),
  });
  PendingChangesCompanion.insert({
    this.seq = const Value.absent(),
    required String itemId,
    required ChangeKind kind,
    required DateTime changedAt,
    this.ownerId = const Value.absent(),
    this.fridgeId = const Value.absent(),
  }) : itemId = Value(itemId),
       kind = Value(kind),
       changedAt = Value(changedAt);
  static Insertable<PendingChange> custom({
    Expression<int>? seq,
    Expression<String>? itemId,
    Expression<String>? kind,
    Expression<DateTime>? changedAt,
    Expression<String>? ownerId,
    Expression<String>? fridgeId,
  }) {
    return RawValuesInsertable({
      if (seq != null) 'seq': seq,
      if (itemId != null) 'item_id': itemId,
      if (kind != null) 'kind': kind,
      if (changedAt != null) 'changed_at': changedAt,
      if (ownerId != null) 'owner_id': ownerId,
      if (fridgeId != null) 'fridge_id': fridgeId,
    });
  }

  PendingChangesCompanion copyWith({
    Value<int>? seq,
    Value<String>? itemId,
    Value<ChangeKind>? kind,
    Value<DateTime>? changedAt,
    Value<String?>? ownerId,
    Value<String?>? fridgeId,
  }) {
    return PendingChangesCompanion(
      seq: seq ?? this.seq,
      itemId: itemId ?? this.itemId,
      kind: kind ?? this.kind,
      changedAt: changedAt ?? this.changedAt,
      ownerId: ownerId ?? this.ownerId,
      fridgeId: fridgeId ?? this.fridgeId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $PendingChangesTable.$converterkind.toSql(kind.value),
      );
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<DateTime>(changedAt.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (fridgeId.present) {
      map['fridge_id'] = Variable<String>(fridgeId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingChangesCompanion(')
          ..write('seq: $seq, ')
          ..write('itemId: $itemId, ')
          ..write('kind: $kind, ')
          ..write('changedAt: $changedAt, ')
          ..write('ownerId: $ownerId, ')
          ..write('fridgeId: $fridgeId')
          ..write(')'))
        .toString();
  }
}

class $ProductTypesTable extends ProductTypes
    with TableInfo<$ProductTypesTable, ProductTypeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductTypesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _defaultExpiryDaysMeta = const VerificationMeta(
    'defaultExpiryDays',
  );
  @override
  late final GeneratedColumn<int> defaultExpiryDays = GeneratedColumn<int>(
    'default_expiry_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pantryExpiryDaysMeta = const VerificationMeta(
    'pantryExpiryDays',
  );
  @override
  late final GeneratedColumn<int> pantryExpiryDays = GeneratedColumn<int>(
    'pantry_expiry_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fridgeExpiryDaysMeta = const VerificationMeta(
    'fridgeExpiryDays',
  );
  @override
  late final GeneratedColumn<int> fridgeExpiryDays = GeneratedColumn<int>(
    'fridge_expiry_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _freezerExpiryDaysMeta = const VerificationMeta(
    'freezerExpiryDays',
  );
  @override
  late final GeneratedColumn<int> freezerExpiryDays = GeneratedColumn<int>(
    'freezer_expiry_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    category,
    name,
    defaultExpiryDays,
    pantryExpiryDays,
    fridgeExpiryDays,
    freezerExpiryDays,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'product_types';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductTypeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('default_expiry_days')) {
      context.handle(
        _defaultExpiryDaysMeta,
        defaultExpiryDays.isAcceptableOrUnknown(
          data['default_expiry_days']!,
          _defaultExpiryDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_defaultExpiryDaysMeta);
    }
    if (data.containsKey('pantry_expiry_days')) {
      context.handle(
        _pantryExpiryDaysMeta,
        pantryExpiryDays.isAcceptableOrUnknown(
          data['pantry_expiry_days']!,
          _pantryExpiryDaysMeta,
        ),
      );
    }
    if (data.containsKey('fridge_expiry_days')) {
      context.handle(
        _fridgeExpiryDaysMeta,
        fridgeExpiryDays.isAcceptableOrUnknown(
          data['fridge_expiry_days']!,
          _fridgeExpiryDaysMeta,
        ),
      );
    }
    if (data.containsKey('freezer_expiry_days')) {
      context.handle(
        _freezerExpiryDaysMeta,
        freezerExpiryDays.isAcceptableOrUnknown(
          data['freezer_expiry_days']!,
          _freezerExpiryDaysMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  ProductTypeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductTypeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      defaultExpiryDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_expiry_days'],
      )!,
      pantryExpiryDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pantry_expiry_days'],
      ),
      fridgeExpiryDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fridge_expiry_days'],
      ),
      freezerExpiryDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}freezer_expiry_days'],
      ),
    );
  }

  @override
  $ProductTypesTable createAlias(String alias) {
    return $ProductTypesTable(attachedDatabase, alias);
  }
}

class ProductTypeRow extends DataClass implements Insertable<ProductTypeRow> {
  /// The backend's id; null in the bundled catalogue, as the backend makes its
  /// own.
  final String? id;
  final String category;
  final String name;
  final int defaultExpiryDays;
  final int? pantryExpiryDays;
  final int? fridgeExpiryDays;
  final int? freezerExpiryDays;
  const ProductTypeRow({
    this.id,
    required this.category,
    required this.name,
    required this.defaultExpiryDays,
    this.pantryExpiryDays,
    this.fridgeExpiryDays,
    this.freezerExpiryDays,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['category'] = Variable<String>(category);
    map['name'] = Variable<String>(name);
    map['default_expiry_days'] = Variable<int>(defaultExpiryDays);
    if (!nullToAbsent || pantryExpiryDays != null) {
      map['pantry_expiry_days'] = Variable<int>(pantryExpiryDays);
    }
    if (!nullToAbsent || fridgeExpiryDays != null) {
      map['fridge_expiry_days'] = Variable<int>(fridgeExpiryDays);
    }
    if (!nullToAbsent || freezerExpiryDays != null) {
      map['freezer_expiry_days'] = Variable<int>(freezerExpiryDays);
    }
    return map;
  }

  ProductTypesCompanion toCompanion(bool nullToAbsent) {
    return ProductTypesCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      category: Value(category),
      name: Value(name),
      defaultExpiryDays: Value(defaultExpiryDays),
      pantryExpiryDays: pantryExpiryDays == null && nullToAbsent
          ? const Value.absent()
          : Value(pantryExpiryDays),
      fridgeExpiryDays: fridgeExpiryDays == null && nullToAbsent
          ? const Value.absent()
          : Value(fridgeExpiryDays),
      freezerExpiryDays: freezerExpiryDays == null && nullToAbsent
          ? const Value.absent()
          : Value(freezerExpiryDays),
    );
  }

  factory ProductTypeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductTypeRow(
      id: serializer.fromJson<String?>(json['id']),
      category: serializer.fromJson<String>(json['category']),
      name: serializer.fromJson<String>(json['name']),
      defaultExpiryDays: serializer.fromJson<int>(json['defaultExpiryDays']),
      pantryExpiryDays: serializer.fromJson<int?>(json['pantryExpiryDays']),
      fridgeExpiryDays: serializer.fromJson<int?>(json['fridgeExpiryDays']),
      freezerExpiryDays: serializer.fromJson<int?>(json['freezerExpiryDays']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'category': serializer.toJson<String>(category),
      'name': serializer.toJson<String>(name),
      'defaultExpiryDays': serializer.toJson<int>(defaultExpiryDays),
      'pantryExpiryDays': serializer.toJson<int?>(pantryExpiryDays),
      'fridgeExpiryDays': serializer.toJson<int?>(fridgeExpiryDays),
      'freezerExpiryDays': serializer.toJson<int?>(freezerExpiryDays),
    };
  }

  ProductTypeRow copyWith({
    Value<String?> id = const Value.absent(),
    String? category,
    String? name,
    int? defaultExpiryDays,
    Value<int?> pantryExpiryDays = const Value.absent(),
    Value<int?> fridgeExpiryDays = const Value.absent(),
    Value<int?> freezerExpiryDays = const Value.absent(),
  }) => ProductTypeRow(
    id: id.present ? id.value : this.id,
    category: category ?? this.category,
    name: name ?? this.name,
    defaultExpiryDays: defaultExpiryDays ?? this.defaultExpiryDays,
    pantryExpiryDays: pantryExpiryDays.present
        ? pantryExpiryDays.value
        : this.pantryExpiryDays,
    fridgeExpiryDays: fridgeExpiryDays.present
        ? fridgeExpiryDays.value
        : this.fridgeExpiryDays,
    freezerExpiryDays: freezerExpiryDays.present
        ? freezerExpiryDays.value
        : this.freezerExpiryDays,
  );
  ProductTypeRow copyWithCompanion(ProductTypesCompanion data) {
    return ProductTypeRow(
      id: data.id.present ? data.id.value : this.id,
      category: data.category.present ? data.category.value : this.category,
      name: data.name.present ? data.name.value : this.name,
      defaultExpiryDays: data.defaultExpiryDays.present
          ? data.defaultExpiryDays.value
          : this.defaultExpiryDays,
      pantryExpiryDays: data.pantryExpiryDays.present
          ? data.pantryExpiryDays.value
          : this.pantryExpiryDays,
      fridgeExpiryDays: data.fridgeExpiryDays.present
          ? data.fridgeExpiryDays.value
          : this.fridgeExpiryDays,
      freezerExpiryDays: data.freezerExpiryDays.present
          ? data.freezerExpiryDays.value
          : this.freezerExpiryDays,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductTypeRow(')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('name: $name, ')
          ..write('defaultExpiryDays: $defaultExpiryDays, ')
          ..write('pantryExpiryDays: $pantryExpiryDays, ')
          ..write('fridgeExpiryDays: $fridgeExpiryDays, ')
          ..write('freezerExpiryDays: $freezerExpiryDays')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    category,
    name,
    defaultExpiryDays,
    pantryExpiryDays,
    fridgeExpiryDays,
    freezerExpiryDays,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductTypeRow &&
          other.id == this.id &&
          other.category == this.category &&
          other.name == this.name &&
          other.defaultExpiryDays == this.defaultExpiryDays &&
          other.pantryExpiryDays == this.pantryExpiryDays &&
          other.fridgeExpiryDays == this.fridgeExpiryDays &&
          other.freezerExpiryDays == this.freezerExpiryDays);
}

class ProductTypesCompanion extends UpdateCompanion<ProductTypeRow> {
  final Value<String?> id;
  final Value<String> category;
  final Value<String> name;
  final Value<int> defaultExpiryDays;
  final Value<int?> pantryExpiryDays;
  final Value<int?> fridgeExpiryDays;
  final Value<int?> freezerExpiryDays;
  final Value<int> rowid;
  const ProductTypesCompanion({
    this.id = const Value.absent(),
    this.category = const Value.absent(),
    this.name = const Value.absent(),
    this.defaultExpiryDays = const Value.absent(),
    this.pantryExpiryDays = const Value.absent(),
    this.fridgeExpiryDays = const Value.absent(),
    this.freezerExpiryDays = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductTypesCompanion.insert({
    this.id = const Value.absent(),
    required String category,
    required String name,
    required int defaultExpiryDays,
    this.pantryExpiryDays = const Value.absent(),
    this.fridgeExpiryDays = const Value.absent(),
    this.freezerExpiryDays = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : category = Value(category),
       name = Value(name),
       defaultExpiryDays = Value(defaultExpiryDays);
  static Insertable<ProductTypeRow> custom({
    Expression<String>? id,
    Expression<String>? category,
    Expression<String>? name,
    Expression<int>? defaultExpiryDays,
    Expression<int>? pantryExpiryDays,
    Expression<int>? fridgeExpiryDays,
    Expression<int>? freezerExpiryDays,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (category != null) 'category': category,
      if (name != null) 'name': name,
      if (defaultExpiryDays != null) 'default_expiry_days': defaultExpiryDays,
      if (pantryExpiryDays != null) 'pantry_expiry_days': pantryExpiryDays,
      if (fridgeExpiryDays != null) 'fridge_expiry_days': fridgeExpiryDays,
      if (freezerExpiryDays != null) 'freezer_expiry_days': freezerExpiryDays,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductTypesCompanion copyWith({
    Value<String?>? id,
    Value<String>? category,
    Value<String>? name,
    Value<int>? defaultExpiryDays,
    Value<int?>? pantryExpiryDays,
    Value<int?>? fridgeExpiryDays,
    Value<int?>? freezerExpiryDays,
    Value<int>? rowid,
  }) {
    return ProductTypesCompanion(
      id: id ?? this.id,
      category: category ?? this.category,
      name: name ?? this.name,
      defaultExpiryDays: defaultExpiryDays ?? this.defaultExpiryDays,
      pantryExpiryDays: pantryExpiryDays ?? this.pantryExpiryDays,
      fridgeExpiryDays: fridgeExpiryDays ?? this.fridgeExpiryDays,
      freezerExpiryDays: freezerExpiryDays ?? this.freezerExpiryDays,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (defaultExpiryDays.present) {
      map['default_expiry_days'] = Variable<int>(defaultExpiryDays.value);
    }
    if (pantryExpiryDays.present) {
      map['pantry_expiry_days'] = Variable<int>(pantryExpiryDays.value);
    }
    if (fridgeExpiryDays.present) {
      map['fridge_expiry_days'] = Variable<int>(fridgeExpiryDays.value);
    }
    if (freezerExpiryDays.present) {
      map['freezer_expiry_days'] = Variable<int>(freezerExpiryDays.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductTypesCompanion(')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('name: $name, ')
          ..write('defaultExpiryDays: $defaultExpiryDays, ')
          ..write('pantryExpiryDays: $pantryExpiryDays, ')
          ..write('fridgeExpiryDays: $fridgeExpiryDays, ')
          ..write('freezerExpiryDays: $freezerExpiryDays, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppMetaTable extends AppMeta with TableInfo<$AppMetaTable, AppMetaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppMetaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppMetaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppMetaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppMetaData(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppMetaTable createAlias(String alias) {
    return $AppMetaTable(attachedDatabase, alias);
  }
}

class AppMetaData extends DataClass implements Insertable<AppMetaData> {
  final String key;
  final String value;
  const AppMetaData({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppMetaCompanion toCompanion(bool nullToAbsent) {
    return AppMetaCompanion(key: Value(key), value: Value(value));
  }

  factory AppMetaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppMetaData(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppMetaData copyWith({String? key, String? value}) =>
      AppMetaData(key: key ?? this.key, value: value ?? this.value);
  AppMetaData copyWithCompanion(AppMetaCompanion data) {
    return AppMetaData(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppMetaData(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppMetaData &&
          other.key == this.key &&
          other.value == this.value);
}

class AppMetaCompanion extends UpdateCompanion<AppMetaData> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppMetaCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppMetaCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppMetaData> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppMetaCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppMetaCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppMetaCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FoodItemsTable foodItems = $FoodItemsTable(this);
  late final $PendingChangesTable pendingChanges = $PendingChangesTable(this);
  late final $ProductTypesTable productTypes = $ProductTypesTable(this);
  late final $AppMetaTable appMeta = $AppMetaTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    foodItems,
    pendingChanges,
    productTypes,
    appMeta,
  ];
}

typedef $$FoodItemsTableCreateCompanionBuilder = FoodItemsCompanion Function({
  required String id,
  required String name,
  required String amount,
  required FoodCategory category,
  required String productCategory,
  required String productType,
  Value<String?> subcategory,
  required StorageLocation storage,
  required DateTime bestBefore,
  Value<DateTime?> openedOn,
  Value<DateTime?> openedExpiresOn,
  Value<DateTime?> addedOn,
  Value<String?> fridgeId,
  Value<String?> ownerId,
  Value<bool> onServer,
  Value<int> rowid,
});
typedef $$FoodItemsTableUpdateCompanionBuilder = FoodItemsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> amount,
  Value<FoodCategory> category,
  Value<String> productCategory,
  Value<String> productType,
  Value<String?> subcategory,
  Value<StorageLocation> storage,
  Value<DateTime> bestBefore,
  Value<DateTime?> openedOn,
  Value<DateTime?> openedExpiresOn,
  Value<DateTime?> addedOn,
  Value<String?> fridgeId,
  Value<String?> ownerId,
  Value<bool> onServer,
  Value<int> rowid,
});

class $$FoodItemsTableFilterComposer
    extends Composer<_$AppDatabase, $FoodItemsTable> {
  $$FoodItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<FoodCategory, FoodCategory, String>
  get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get productCategory => $composableBuilder(
    column: $table.productCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get productType => $composableBuilder(
    column: $table.productType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subcategory => $composableBuilder(
    column: $table.subcategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<StorageLocation, StorageLocation, String>
  get storage => $composableBuilder(
    column: $table.storage,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get bestBefore => $composableBuilder(
    column: $table.bestBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get openedOn => $composableBuilder(
    column: $table.openedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get openedExpiresOn => $composableBuilder(
    column: $table.openedExpiresOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedOn => $composableBuilder(
    column: $table.addedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fridgeId => $composableBuilder(
    column: $table.fridgeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onServer => $composableBuilder(
    column: $table.onServer,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FoodItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodItemsTable> {
  $$FoodItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get productCategory => $composableBuilder(
    column: $table.productCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get productType => $composableBuilder(
    column: $table.productType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subcategory => $composableBuilder(
    column: $table.subcategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storage => $composableBuilder(
    column: $table.storage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get bestBefore => $composableBuilder(
    column: $table.bestBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get openedOn => $composableBuilder(
    column: $table.openedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get openedExpiresOn => $composableBuilder(
    column: $table.openedExpiresOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedOn => $composableBuilder(
    column: $table.addedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fridgeId => $composableBuilder(
    column: $table.fridgeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onServer => $composableBuilder(
    column: $table.onServer,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FoodItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodItemsTable> {
  $$FoodItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FoodCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get productCategory => $composableBuilder(
    column: $table.productCategory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get productType => $composableBuilder(
    column: $table.productType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get subcategory => $composableBuilder(
    column: $table.subcategory,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<StorageLocation, String> get storage =>
      $composableBuilder(column: $table.storage, builder: (column) => column);

  GeneratedColumn<DateTime> get bestBefore => $composableBuilder(
    column: $table.bestBefore,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get openedOn =>
      $composableBuilder(column: $table.openedOn, builder: (column) => column);

  GeneratedColumn<DateTime> get openedExpiresOn => $composableBuilder(
    column: $table.openedExpiresOn,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get addedOn =>
      $composableBuilder(column: $table.addedOn, builder: (column) => column);

  GeneratedColumn<String> get fridgeId =>
      $composableBuilder(column: $table.fridgeId, builder: (column) => column);

  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<bool> get onServer =>
      $composableBuilder(column: $table.onServer, builder: (column) => column);
}

class $$FoodItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodItemsTable,
          FoodItemRow,
          $$FoodItemsTableFilterComposer,
          $$FoodItemsTableOrderingComposer,
          $$FoodItemsTableAnnotationComposer,
          $$FoodItemsTableCreateCompanionBuilder,
          $$FoodItemsTableUpdateCompanionBuilder,
          (
            FoodItemRow,
            BaseReferences<_$AppDatabase, $FoodItemsTable, FoodItemRow>,
          ),
          FoodItemRow,
          PrefetchHooks Function()
        > {
  $$FoodItemsTableTableManager(_$AppDatabase db, $FoodItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> amount = const Value.absent(),
                Value<FoodCategory> category = const Value.absent(),
                Value<String> productCategory = const Value.absent(),
                Value<String> productType = const Value.absent(),
                Value<String?> subcategory = const Value.absent(),
                Value<StorageLocation> storage = const Value.absent(),
                Value<DateTime> bestBefore = const Value.absent(),
                Value<DateTime?> openedOn = const Value.absent(),
                Value<DateTime?> openedExpiresOn = const Value.absent(),
                Value<DateTime?> addedOn = const Value.absent(),
                Value<String?> fridgeId = const Value.absent(),
                Value<String?> ownerId = const Value.absent(),
                Value<bool> onServer = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodItemsCompanion(
                id: id,
                name: name,
                amount: amount,
                category: category,
                productCategory: productCategory,
                productType: productType,
                subcategory: subcategory,
                storage: storage,
                bestBefore: bestBefore,
                openedOn: openedOn,
                openedExpiresOn: openedExpiresOn,
                addedOn: addedOn,
                fridgeId: fridgeId,
                ownerId: ownerId,
                onServer: onServer,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String amount,
                required FoodCategory category,
                required String productCategory,
                required String productType,
                Value<String?> subcategory = const Value.absent(),
                required StorageLocation storage,
                required DateTime bestBefore,
                Value<DateTime?> openedOn = const Value.absent(),
                Value<DateTime?> openedExpiresOn = const Value.absent(),
                Value<DateTime?> addedOn = const Value.absent(),
                Value<String?> fridgeId = const Value.absent(),
                Value<String?> ownerId = const Value.absent(),
                Value<bool> onServer = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodItemsCompanion.insert(
                id: id,
                name: name,
                amount: amount,
                category: category,
                productCategory: productCategory,
                productType: productType,
                subcategory: subcategory,
                storage: storage,
                bestBefore: bestBefore,
                openedOn: openedOn,
                openedExpiresOn: openedExpiresOn,
                addedOn: addedOn,
                fridgeId: fridgeId,
                ownerId: ownerId,
                onServer: onServer,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FoodItemsTable, FoodItemRow>(table),
                  BaseReferences<_$AppDatabase, $FoodItemsTable, FoodItemRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FoodItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodItemsTable,
      FoodItemRow,
      $$FoodItemsTableFilterComposer,
      $$FoodItemsTableOrderingComposer,
      $$FoodItemsTableAnnotationComposer,
      $$FoodItemsTableCreateCompanionBuilder,
      $$FoodItemsTableUpdateCompanionBuilder,
      (
        FoodItemRow,
        BaseReferences<_$AppDatabase, $FoodItemsTable, FoodItemRow>,
      ),
      FoodItemRow,
      PrefetchHooks Function()
    >;
typedef $$PendingChangesTableCreateCompanionBuilder =
    PendingChangesCompanion Function({
      Value<int> seq,
      required String itemId,
      required ChangeKind kind,
      required DateTime changedAt,
      Value<String?> ownerId,
      Value<String?> fridgeId,
    });
typedef $$PendingChangesTableUpdateCompanionBuilder =
    PendingChangesCompanion Function({
      Value<int> seq,
      Value<String> itemId,
      Value<ChangeKind> kind,
      Value<DateTime> changedAt,
      Value<String?> ownerId,
      Value<String?> fridgeId,
    });

class $$PendingChangesTableFilterComposer
    extends Composer<_$AppDatabase, $PendingChangesTable> {
  $$PendingChangesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ChangeKind, ChangeKind, String> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fridgeId => $composableBuilder(
    column: $table.fridgeId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PendingChangesTableOrderingComposer
    extends Composer<_$AppDatabase, $PendingChangesTable> {
  $$PendingChangesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fridgeId => $composableBuilder(
    column: $table.fridgeId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PendingChangesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PendingChangesTable> {
  $$PendingChangesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ChangeKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<DateTime> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<String> get fridgeId =>
      $composableBuilder(column: $table.fridgeId, builder: (column) => column);
}

class $$PendingChangesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PendingChangesTable,
          PendingChange,
          $$PendingChangesTableFilterComposer,
          $$PendingChangesTableOrderingComposer,
          $$PendingChangesTableAnnotationComposer,
          $$PendingChangesTableCreateCompanionBuilder,
          $$PendingChangesTableUpdateCompanionBuilder,
          (
            PendingChange,
            BaseReferences<_$AppDatabase, $PendingChangesTable, PendingChange>,
          ),
          PendingChange,
          PrefetchHooks Function()
        > {
  $$PendingChangesTableTableManager(
    _$AppDatabase db,
    $PendingChangesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingChangesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PendingChangesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PendingChangesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> seq = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<ChangeKind> kind = const Value.absent(),
                Value<DateTime> changedAt = const Value.absent(),
                Value<String?> ownerId = const Value.absent(),
                Value<String?> fridgeId = const Value.absent(),
              }) => PendingChangesCompanion(
                seq: seq,
                itemId: itemId,
                kind: kind,
                changedAt: changedAt,
                ownerId: ownerId,
                fridgeId: fridgeId,
              ),
          createCompanionCallback:
              ({
                Value<int> seq = const Value.absent(),
                required String itemId,
                required ChangeKind kind,
                required DateTime changedAt,
                Value<String?> ownerId = const Value.absent(),
                Value<String?> fridgeId = const Value.absent(),
              }) => PendingChangesCompanion.insert(
                seq: seq,
                itemId: itemId,
                kind: kind,
                changedAt: changedAt,
                ownerId: ownerId,
                fridgeId: fridgeId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PendingChangesTable, PendingChange>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PendingChangesTable,
                    PendingChange
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PendingChangesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PendingChangesTable,
      PendingChange,
      $$PendingChangesTableFilterComposer,
      $$PendingChangesTableOrderingComposer,
      $$PendingChangesTableAnnotationComposer,
      $$PendingChangesTableCreateCompanionBuilder,
      $$PendingChangesTableUpdateCompanionBuilder,
      (
        PendingChange,
        BaseReferences<_$AppDatabase, $PendingChangesTable, PendingChange>,
      ),
      PendingChange,
      PrefetchHooks Function()
    >;
typedef $$ProductTypesTableCreateCompanionBuilder =
    ProductTypesCompanion Function({
      Value<String?> id,
      required String category,
      required String name,
      required int defaultExpiryDays,
      Value<int?> pantryExpiryDays,
      Value<int?> fridgeExpiryDays,
      Value<int?> freezerExpiryDays,
      Value<int> rowid,
    });
typedef $$ProductTypesTableUpdateCompanionBuilder =
    ProductTypesCompanion Function({
      Value<String?> id,
      Value<String> category,
      Value<String> name,
      Value<int> defaultExpiryDays,
      Value<int?> pantryExpiryDays,
      Value<int?> fridgeExpiryDays,
      Value<int?> freezerExpiryDays,
      Value<int> rowid,
    });

class $$ProductTypesTableFilterComposer
    extends Composer<_$AppDatabase, $ProductTypesTable> {
  $$ProductTypesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultExpiryDays => $composableBuilder(
    column: $table.defaultExpiryDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pantryExpiryDays => $composableBuilder(
    column: $table.pantryExpiryDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fridgeExpiryDays => $composableBuilder(
    column: $table.fridgeExpiryDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get freezerExpiryDays => $composableBuilder(
    column: $table.freezerExpiryDays,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProductTypesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductTypesTable> {
  $$ProductTypesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultExpiryDays => $composableBuilder(
    column: $table.defaultExpiryDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pantryExpiryDays => $composableBuilder(
    column: $table.pantryExpiryDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fridgeExpiryDays => $composableBuilder(
    column: $table.fridgeExpiryDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get freezerExpiryDays => $composableBuilder(
    column: $table.freezerExpiryDays,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProductTypesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductTypesTable> {
  $$ProductTypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get defaultExpiryDays => $composableBuilder(
    column: $table.defaultExpiryDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pantryExpiryDays => $composableBuilder(
    column: $table.pantryExpiryDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fridgeExpiryDays => $composableBuilder(
    column: $table.fridgeExpiryDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get freezerExpiryDays => $composableBuilder(
    column: $table.freezerExpiryDays,
    builder: (column) => column,
  );
}

class $$ProductTypesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductTypesTable,
          ProductTypeRow,
          $$ProductTypesTableFilterComposer,
          $$ProductTypesTableOrderingComposer,
          $$ProductTypesTableAnnotationComposer,
          $$ProductTypesTableCreateCompanionBuilder,
          $$ProductTypesTableUpdateCompanionBuilder,
          (
            ProductTypeRow,
            BaseReferences<_$AppDatabase, $ProductTypesTable, ProductTypeRow>,
          ),
          ProductTypeRow,
          PrefetchHooks Function()
        > {
  $$ProductTypesTableTableManager(_$AppDatabase db, $ProductTypesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductTypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductTypesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductTypesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> defaultExpiryDays = const Value.absent(),
                Value<int?> pantryExpiryDays = const Value.absent(),
                Value<int?> fridgeExpiryDays = const Value.absent(),
                Value<int?> freezerExpiryDays = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductTypesCompanion(
                id: id,
                category: category,
                name: name,
                defaultExpiryDays: defaultExpiryDays,
                pantryExpiryDays: pantryExpiryDays,
                fridgeExpiryDays: fridgeExpiryDays,
                freezerExpiryDays: freezerExpiryDays,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required String category,
                required String name,
                required int defaultExpiryDays,
                Value<int?> pantryExpiryDays = const Value.absent(),
                Value<int?> fridgeExpiryDays = const Value.absent(),
                Value<int?> freezerExpiryDays = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductTypesCompanion.insert(
                id: id,
                category: category,
                name: name,
                defaultExpiryDays: defaultExpiryDays,
                pantryExpiryDays: pantryExpiryDays,
                fridgeExpiryDays: fridgeExpiryDays,
                freezerExpiryDays: freezerExpiryDays,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductTypesTable, ProductTypeRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ProductTypesTable,
                    ProductTypeRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProductTypesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductTypesTable,
      ProductTypeRow,
      $$ProductTypesTableFilterComposer,
      $$ProductTypesTableOrderingComposer,
      $$ProductTypesTableAnnotationComposer,
      $$ProductTypesTableCreateCompanionBuilder,
      $$ProductTypesTableUpdateCompanionBuilder,
      (
        ProductTypeRow,
        BaseReferences<_$AppDatabase, $ProductTypesTable, ProductTypeRow>,
      ),
      ProductTypeRow,
      PrefetchHooks Function()
    >;
typedef $$AppMetaTableCreateCompanionBuilder = AppMetaCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$AppMetaTableUpdateCompanionBuilder = AppMetaCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$AppMetaTableFilterComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppMetaTableOrderingComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppMetaTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppMetaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppMetaTable,
          AppMetaData,
          $$AppMetaTableFilterComposer,
          $$AppMetaTableOrderingComposer,
          $$AppMetaTableAnnotationComposer,
          $$AppMetaTableCreateCompanionBuilder,
          $$AppMetaTableUpdateCompanionBuilder,
          (
            AppMetaData,
            BaseReferences<_$AppDatabase, $AppMetaTable, AppMetaData>,
          ),
          AppMetaData,
          PrefetchHooks Function()
        > {
  $$AppMetaTableTableManager(_$AppDatabase db, $AppMetaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => AppMetaCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) => AppMetaCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppMetaTable, AppMetaData>(table),
                  BaseReferences<_$AppDatabase, $AppMetaTable, AppMetaData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppMetaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppMetaTable,
      AppMetaData,
      $$AppMetaTableFilterComposer,
      $$AppMetaTableOrderingComposer,
      $$AppMetaTableAnnotationComposer,
      $$AppMetaTableCreateCompanionBuilder,
      $$AppMetaTableUpdateCompanionBuilder,
      (AppMetaData, BaseReferences<_$AppDatabase, $AppMetaTable, AppMetaData>),
      AppMetaData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FoodItemsTableTableManager get foodItems =>
      $$FoodItemsTableTableManager(_db, _db.foodItems);
  $$PendingChangesTableTableManager get pendingChanges =>
      $$PendingChangesTableTableManager(_db, _db.pendingChanges);
  $$ProductTypesTableTableManager get productTypes =>
      $$ProductTypesTableTableManager(_db, _db.productTypes);
  $$AppMetaTableTableManager get appMeta =>
      $$AppMetaTableTableManager(_db, _db.appMeta);
}
