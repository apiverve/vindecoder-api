/// Response models for the VIN Decoder API.

/// API Response wrapper.
class VindecoderResponse {
  final String status;
  final dynamic error;
  final VindecoderData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  VindecoderResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory VindecoderResponse.fromJson(Map<String, dynamic> json) => VindecoderResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? VindecoderData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the VIN Decoder API.

class VindecoderData {
  String? vin;
  bool? valid;
  bool? decoded;
  String? vehicleDescriptor;
  String? make;
  String? model;
  num? year;
  String? trim;
  dynamic trim2;
  dynamic series;
  dynamic series2;
  String? manufacturer;
  String? vehicleType;
  String? bodyClass;
  VindecoderDataPlant? plant;
  VindecoderDataEngine? engine;
  VindecoderDataFeatures? features;
  VindecoderDataValidation? validation;
  VindecoderDataRecalls? recalls;
  VindecoderDataSafetyrating? safetyRating;
  VindecoderDataFueleconomy? fuelEconomy;

  VindecoderData({
    this.vin,
    this.valid,
    this.decoded,
    this.vehicleDescriptor,
    this.make,
    this.model,
    this.year,
    this.trim,
    this.trim2,
    this.series,
    this.series2,
    this.manufacturer,
    this.vehicleType,
    this.bodyClass,
    this.plant,
    this.engine,
    this.features,
    this.validation,
    this.recalls,
    this.safetyRating,
    this.fuelEconomy,
  });

  factory VindecoderData.fromJson(Map<String, dynamic> json) => VindecoderData(
      vin: json['vin'],
      valid: json['valid'],
      decoded: json['decoded'],
      vehicleDescriptor: json['vehicleDescriptor'],
      make: json['make'],
      model: json['model'],
      year: json['year'],
      trim: json['trim'],
      trim2: json['trim2'],
      series: json['series'],
      series2: json['series2'],
      manufacturer: json['manufacturer'],
      vehicleType: json['vehicleType'],
      bodyClass: json['bodyClass'],
      plant: json['plant'] != null ? VindecoderDataPlant.fromJson(json['plant']) : null,
      engine: json['engine'] != null ? VindecoderDataEngine.fromJson(json['engine']) : null,
      features: json['features'] != null ? VindecoderDataFeatures.fromJson(json['features']) : null,
      validation: json['validation'] != null ? VindecoderDataValidation.fromJson(json['validation']) : null,
      recalls: json['recalls'] != null ? VindecoderDataRecalls.fromJson(json['recalls']) : null,
      safetyRating: json['safetyRating'] != null ? VindecoderDataSafetyrating.fromJson(json['safetyRating']) : null,
      fuelEconomy: json['fuelEconomy'] != null ? VindecoderDataFueleconomy.fromJson(json['fuelEconomy']) : null,
    );
}

class VindecoderDataPlant {
  String? state;
  String? country;
  String? city;

  VindecoderDataPlant({
    this.state,
    this.country,
    this.city,
  });

  factory VindecoderDataPlant.fromJson(Map<String, dynamic> json) => VindecoderDataPlant(
      state: json['state'],
      country: json['country'],
      city: json['city'],
    );
}

class VindecoderDataEngine {
  String? displacementL;
  String? displacementCc;
  String? engineNumberOfCylinders;
  String? engineModel;
  String? engineConfiguration;
  String? engineBrakeHpFrom;
  String? displacementCi;
  String? fuelTypePrimary;
  String? valveTrainDesign;

  VindecoderDataEngine({
    this.displacementL,
    this.displacementCc,
    this.engineNumberOfCylinders,
    this.engineModel,
    this.engineConfiguration,
    this.engineBrakeHpFrom,
    this.displacementCi,
    this.fuelTypePrimary,
    this.valveTrainDesign,
  });

  factory VindecoderDataEngine.fromJson(Map<String, dynamic> json) => VindecoderDataEngine(
      displacementL: json['displacementL'],
      displacementCc: json['displacementCc'],
      engineNumberOfCylinders: json['engineNumberOfCylinders'],
      engineModel: json['engineModel'],
      engineConfiguration: json['engineConfiguration'],
      engineBrakeHpFrom: json['engineBrakeHpFrom'],
      displacementCi: json['displacementCi'],
      fuelTypePrimary: json['fuelTypePrimary'],
      valveTrainDesign: json['valveTrainDesign'],
    );
}

class VindecoderDataFeatures {
  VindecoderDataFeaturesPassivesafetysystem? passiveSafetySystem;
  VindecoderDataFeaturesExterior? exterior;
  VindecoderDataFeaturesMechanical? mechanical;

  VindecoderDataFeatures({
    this.passiveSafetySystem,
    this.exterior,
    this.mechanical,
  });

  factory VindecoderDataFeatures.fromJson(Map<String, dynamic> json) => VindecoderDataFeatures(
      passiveSafetySystem: json['passiveSafetySystem'] != null ? VindecoderDataFeaturesPassivesafetysystem.fromJson(json['passiveSafetySystem']) : null,
      exterior: json['exterior'] != null ? VindecoderDataFeaturesExterior.fromJson(json['exterior']) : null,
      mechanical: json['mechanical'] != null ? VindecoderDataFeaturesMechanical.fromJson(json['mechanical']) : null,
    );
}

class VindecoderDataFeaturesPassivesafetysystem {
  String? otherRestraintSystemInfo;
  String? seatBeltType;
  String? sideAirBagLocations;
  String? curtainAirBagLocations;
  String? frontAirBagLocations;

  VindecoderDataFeaturesPassivesafetysystem({
    this.otherRestraintSystemInfo,
    this.seatBeltType,
    this.sideAirBagLocations,
    this.curtainAirBagLocations,
    this.frontAirBagLocations,
  });

  factory VindecoderDataFeaturesPassivesafetysystem.fromJson(Map<String, dynamic> json) => VindecoderDataFeaturesPassivesafetysystem(
      otherRestraintSystemInfo: json['otherRestraintSystemInfo'],
      seatBeltType: json['seatBeltType'],
      sideAirBagLocations: json['sideAirBagLocations'],
      curtainAirBagLocations: json['curtainAirBagLocations'],
      frontAirBagLocations: json['frontAirBagLocations'],
    );
}

class VindecoderDataFeaturesExterior {
  String? grossVehicleWeightRatingFrom;
  String? grossVehicleWeightRatingTo;
  String? doors;

  VindecoderDataFeaturesExterior({
    this.grossVehicleWeightRatingFrom,
    this.grossVehicleWeightRatingTo,
    this.doors,
  });

  factory VindecoderDataFeaturesExterior.fromJson(Map<String, dynamic> json) => VindecoderDataFeaturesExterior(
      grossVehicleWeightRatingFrom: json['grossVehicleWeightRatingFrom'],
      grossVehicleWeightRatingTo: json['grossVehicleWeightRatingTo'],
      doors: json['doors'],
    );
}

class VindecoderDataFeaturesMechanical {
  String? transmissionStyle;
  String? transmissionSpeeds;

  VindecoderDataFeaturesMechanical({
    this.transmissionStyle,
    this.transmissionSpeeds,
  });

  factory VindecoderDataFeaturesMechanical.fromJson(Map<String, dynamic> json) => VindecoderDataFeaturesMechanical(
      transmissionStyle: json['transmissionStyle'],
      transmissionSpeeds: json['transmissionSpeeds'],
    );
}

class VindecoderDataValidation {
  String? errorText;
  String? errorCode;
  List<String>? errorCodes;

  VindecoderDataValidation({
    this.errorText,
    this.errorCode,
    this.errorCodes,
  });

  factory VindecoderDataValidation.fromJson(Map<String, dynamic> json) => VindecoderDataValidation(
      errorText: json['errorText'],
      errorCode: json['errorCode'],
      errorCodes: (json['errorCodes'] as List?)?.cast<String>(),
    );
}

class VindecoderDataRecalls {
  num? count;
  bool? doNotDrive;
  bool? parkOutside;
  VindecoderDataRecallsByseverity? bySeverity;
  String? latestReportedOn;
  List<VindecoderDataRecallsItemsItem>? items;

  VindecoderDataRecalls({
    this.count,
    this.doNotDrive,
    this.parkOutside,
    this.bySeverity,
    this.latestReportedOn,
    this.items,
  });

  factory VindecoderDataRecalls.fromJson(Map<String, dynamic> json) => VindecoderDataRecalls(
      count: json['count'],
      doNotDrive: json['doNotDrive'],
      parkOutside: json['parkOutside'],
      bySeverity: json['bySeverity'] != null ? VindecoderDataRecallsByseverity.fromJson(json['bySeverity']) : null,
      latestReportedOn: json['latestReportedOn'],
      items: (json['items'] as List?)?.map((e) => VindecoderDataRecallsItemsItem.fromJson(e)).toList(),
    );
}

class VindecoderDataRecallsByseverity {
  num? critical;
  num? high;
  num? medium;
  num? low;

  VindecoderDataRecallsByseverity({
    this.critical,
    this.high,
    this.medium,
    this.low,
  });

  factory VindecoderDataRecallsByseverity.fromJson(Map<String, dynamic> json) => VindecoderDataRecallsByseverity(
      critical: json['critical'],
      high: json['high'],
      medium: json['medium'],
      low: json['low'],
    );
}

class VindecoderDataRecallsItemsItem {
  String? id;
  String? manufacturerRecallId;
  String? manufacturer;
  String? reportedOn;
  String? ownersNotifiedOn;
  String? initiatedBy;
  List<VindecoderDataRecallsItemsItemComponentsItem>? components;
  String? summary;
  String? consequence;
  List<String>? hazards;
  bool? doNotDrive;
  bool? parkOutside;
  VindecoderDataRecallsItemsItemRemedy? remedy;
  num? unitsAffected;
  VindecoderDataRecallsItemsItemManufactured? manufactured;
  VindecoderDataRecallsItemsItemScope? scope;
  String? url;
  String? severity;
  String? match;
  String? listedAs;

  VindecoderDataRecallsItemsItem({
    this.id,
    this.manufacturerRecallId,
    this.manufacturer,
    this.reportedOn,
    this.ownersNotifiedOn,
    this.initiatedBy,
    this.components,
    this.summary,
    this.consequence,
    this.hazards,
    this.doNotDrive,
    this.parkOutside,
    this.remedy,
    this.unitsAffected,
    this.manufactured,
    this.scope,
    this.url,
    this.severity,
    this.match,
    this.listedAs,
  });

  factory VindecoderDataRecallsItemsItem.fromJson(Map<String, dynamic> json) => VindecoderDataRecallsItemsItem(
      id: json['id'],
      manufacturerRecallId: json['manufacturerRecallId'],
      manufacturer: json['manufacturer'],
      reportedOn: json['reportedOn'],
      ownersNotifiedOn: json['ownersNotifiedOn'],
      initiatedBy: json['initiatedBy'],
      components: (json['components'] as List?)?.map((e) => VindecoderDataRecallsItemsItemComponentsItem.fromJson(e)).toList(),
      summary: json['summary'],
      consequence: json['consequence'],
      hazards: (json['hazards'] as List?)?.cast<String>(),
      doNotDrive: json['doNotDrive'],
      parkOutside: json['parkOutside'],
      remedy: json['remedy'] != null ? VindecoderDataRecallsItemsItemRemedy.fromJson(json['remedy']) : null,
      unitsAffected: json['unitsAffected'],
      manufactured: json['manufactured'] != null ? VindecoderDataRecallsItemsItemManufactured.fromJson(json['manufactured']) : null,
      scope: json['scope'] != null ? VindecoderDataRecallsItemsItemScope.fromJson(json['scope']) : null,
      url: json['url'],
      severity: json['severity'],
      match: json['match'],
      listedAs: json['listedAs'],
    );
}

class VindecoderDataRecallsItemsItemComponentsItem {
  String? system;
  String? detail;

  VindecoderDataRecallsItemsItemComponentsItem({
    this.system,
    this.detail,
  });

  factory VindecoderDataRecallsItemsItemComponentsItem.fromJson(Map<String, dynamic> json) => VindecoderDataRecallsItemsItemComponentsItem(
      system: json['system'],
      detail: json['detail'],
    );
}

class VindecoderDataRecallsItemsItemRemedy {
  String? description;
  String? status;
  bool? overTheAir;
  bool? freeOfCharge;

  VindecoderDataRecallsItemsItemRemedy({
    this.description,
    this.status,
    this.overTheAir,
    this.freeOfCharge,
  });

  factory VindecoderDataRecallsItemsItemRemedy.fromJson(Map<String, dynamic> json) => VindecoderDataRecallsItemsItemRemedy(
      description: json['description'],
      status: json['status'],
      overTheAir: json['overTheAir'],
      freeOfCharge: json['freeOfCharge'],
    );
}

class VindecoderDataRecallsItemsItemManufactured {
  String? from;
  String? to;

  VindecoderDataRecallsItemsItemManufactured({
    this.from,
    this.to,
  });

  factory VindecoderDataRecallsItemsItemManufactured.fromJson(Map<String, dynamic> json) => VindecoderDataRecallsItemsItemManufactured(
      from: json['from'],
      to: json['to'],
    );
}

class VindecoderDataRecallsItemsItemScope {
  num? makes;
  num? models;
  VindecoderDataRecallsItemsItemScopeModelyears? modelYears;

  VindecoderDataRecallsItemsItemScope({
    this.makes,
    this.models,
    this.modelYears,
  });

  factory VindecoderDataRecallsItemsItemScope.fromJson(Map<String, dynamic> json) => VindecoderDataRecallsItemsItemScope(
      makes: json['makes'],
      models: json['models'],
      modelYears: json['modelYears'] != null ? VindecoderDataRecallsItemsItemScopeModelyears.fromJson(json['modelYears']) : null,
    );
}

class VindecoderDataRecallsItemsItemScopeModelyears {
  num? from;
  num? to;

  VindecoderDataRecallsItemsItemScopeModelyears({
    this.from,
    this.to,
  });

  factory VindecoderDataRecallsItemsItemScopeModelyears.fromJson(Map<String, dynamic> json) => VindecoderDataRecallsItemsItemScopeModelyears(
      from: json['from'],
      to: json['to'],
    );
}

class VindecoderDataSafetyrating {
  String? testedVehicle;
  String? match;
  num? variantsTested;
  dynamic overall;
  VindecoderDataSafetyratingFrontal? frontal;
  VindecoderDataSafetyratingSide? side;
  VindecoderDataSafetyratingRollover? rollover;
  VindecoderDataSafetyratingDriverassist? driverAssist;

  VindecoderDataSafetyrating({
    this.testedVehicle,
    this.match,
    this.variantsTested,
    this.overall,
    this.frontal,
    this.side,
    this.rollover,
    this.driverAssist,
  });

  factory VindecoderDataSafetyrating.fromJson(Map<String, dynamic> json) => VindecoderDataSafetyrating(
      testedVehicle: json['testedVehicle'],
      match: json['match'],
      variantsTested: json['variantsTested'],
      overall: json['overall'],
      frontal: json['frontal'] != null ? VindecoderDataSafetyratingFrontal.fromJson(json['frontal']) : null,
      side: json['side'] != null ? VindecoderDataSafetyratingSide.fromJson(json['side']) : null,
      rollover: json['rollover'] != null ? VindecoderDataSafetyratingRollover.fromJson(json['rollover']) : null,
      driverAssist: json['driverAssist'] != null ? VindecoderDataSafetyratingDriverassist.fromJson(json['driverAssist']) : null,
    );
}

class VindecoderDataSafetyratingFrontal {
  dynamic overall;
  num? driver;
  num? passenger;

  VindecoderDataSafetyratingFrontal({
    this.overall,
    this.driver,
    this.passenger,
  });

  factory VindecoderDataSafetyratingFrontal.fromJson(Map<String, dynamic> json) => VindecoderDataSafetyratingFrontal(
      overall: json['overall'],
      driver: json['driver'],
      passenger: json['passenger'],
    );
}

class VindecoderDataSafetyratingSide {
  dynamic overall;
  dynamic driver;
  dynamic passenger;
  dynamic barrier;
  dynamic pole;
  dynamic frontSeat;
  dynamic rearSeat;

  VindecoderDataSafetyratingSide({
    this.overall,
    this.driver,
    this.passenger,
    this.barrier,
    this.pole,
    this.frontSeat,
    this.rearSeat,
  });

  factory VindecoderDataSafetyratingSide.fromJson(Map<String, dynamic> json) => VindecoderDataSafetyratingSide(
      overall: json['overall'],
      driver: json['driver'],
      passenger: json['passenger'],
      barrier: json['barrier'],
      pole: json['pole'],
      frontSeat: json['frontSeat'],
      rearSeat: json['rearSeat'],
    );
}

class VindecoderDataSafetyratingRollover {
  num? rating;
  dynamic riskPercent;
  dynamic tipped;

  VindecoderDataSafetyratingRollover({
    this.rating,
    this.riskPercent,
    this.tipped,
  });

  factory VindecoderDataSafetyratingRollover.fromJson(Map<String, dynamic> json) => VindecoderDataSafetyratingRollover(
      rating: json['rating'],
      riskPercent: json['riskPercent'],
      tipped: json['tipped'],
    );
}

class VindecoderDataSafetyratingDriverassist {
  String? electronicStabilityControl;
  String? forwardCollisionWarning;
  String? laneDepartureWarning;

  VindecoderDataSafetyratingDriverassist({
    this.electronicStabilityControl,
    this.forwardCollisionWarning,
    this.laneDepartureWarning,
  });

  factory VindecoderDataSafetyratingDriverassist.fromJson(Map<String, dynamic> json) => VindecoderDataSafetyratingDriverassist(
      electronicStabilityControl: json['electronicStabilityControl'],
      forwardCollisionWarning: json['forwardCollisionWarning'],
      laneDepartureWarning: json['laneDepartureWarning'],
    );
}

class VindecoderDataFueleconomy {
  String? unit;
  VindecoderDataFueleconomyCity? city;
  VindecoderDataFueleconomyHighway? highway;
  VindecoderDataFueleconomyCombined? combined;
  bool? exact;
  num? variantsMatched;
  dynamic electricRangeMiles;
  VindecoderDataFueleconomyCo2gramspermile? co2GramsPerMile;
  VindecoderDataFueleconomyAnnualfuelcostusd? annualFuelCostUsd;
  List<VindecoderDataFueleconomyVariantsItem>? variants;

  VindecoderDataFueleconomy({
    this.unit,
    this.city,
    this.highway,
    this.combined,
    this.exact,
    this.variantsMatched,
    this.electricRangeMiles,
    this.co2GramsPerMile,
    this.annualFuelCostUsd,
    this.variants,
  });

  factory VindecoderDataFueleconomy.fromJson(Map<String, dynamic> json) => VindecoderDataFueleconomy(
      unit: json['unit'],
      city: json['city'] != null ? VindecoderDataFueleconomyCity.fromJson(json['city']) : null,
      highway: json['highway'] != null ? VindecoderDataFueleconomyHighway.fromJson(json['highway']) : null,
      combined: json['combined'] != null ? VindecoderDataFueleconomyCombined.fromJson(json['combined']) : null,
      exact: json['exact'],
      variantsMatched: json['variantsMatched'],
      electricRangeMiles: json['electricRangeMiles'],
      co2GramsPerMile: json['co2GramsPerMile'] != null ? VindecoderDataFueleconomyCo2gramspermile.fromJson(json['co2GramsPerMile']) : null,
      annualFuelCostUsd: json['annualFuelCostUsd'] != null ? VindecoderDataFueleconomyAnnualfuelcostusd.fromJson(json['annualFuelCostUsd']) : null,
      variants: (json['variants'] as List?)?.map((e) => VindecoderDataFueleconomyVariantsItem.fromJson(e)).toList(),
    );
}

class VindecoderDataFueleconomyCity {
  num? min;
  num? max;
  num? value;

  VindecoderDataFueleconomyCity({
    this.min,
    this.max,
    this.value,
  });

  factory VindecoderDataFueleconomyCity.fromJson(Map<String, dynamic> json) => VindecoderDataFueleconomyCity(
      min: json['min'],
      max: json['max'],
      value: json['value'],
    );
}

class VindecoderDataFueleconomyHighway {
  num? min;
  num? max;
  num? value;

  VindecoderDataFueleconomyHighway({
    this.min,
    this.max,
    this.value,
  });

  factory VindecoderDataFueleconomyHighway.fromJson(Map<String, dynamic> json) => VindecoderDataFueleconomyHighway(
      min: json['min'],
      max: json['max'],
      value: json['value'],
    );
}

class VindecoderDataFueleconomyCombined {
  num? min;
  num? max;
  num? value;

  VindecoderDataFueleconomyCombined({
    this.min,
    this.max,
    this.value,
  });

  factory VindecoderDataFueleconomyCombined.fromJson(Map<String, dynamic> json) => VindecoderDataFueleconomyCombined(
      min: json['min'],
      max: json['max'],
      value: json['value'],
    );
}

class VindecoderDataFueleconomyCo2gramspermile {
  num? min;
  num? max;
  num? value;

  VindecoderDataFueleconomyCo2gramspermile({
    this.min,
    this.max,
    this.value,
  });

  factory VindecoderDataFueleconomyCo2gramspermile.fromJson(Map<String, dynamic> json) => VindecoderDataFueleconomyCo2gramspermile(
      min: json['min'],
      max: json['max'],
      value: json['value'],
    );
}

class VindecoderDataFueleconomyAnnualfuelcostusd {
  num? min;
  num? max;
  num? value;

  VindecoderDataFueleconomyAnnualfuelcostusd({
    this.min,
    this.max,
    this.value,
  });

  factory VindecoderDataFueleconomyAnnualfuelcostusd.fromJson(Map<String, dynamic> json) => VindecoderDataFueleconomyAnnualfuelcostusd(
      min: json['min'],
      max: json['max'],
      value: json['value'],
    );
}

class VindecoderDataFueleconomyVariantsItem {
  num? epaId;
  String? model;
  String? vehicleClass;
  String? powertrain;
  String? fuelType;
  num? displacementL;
  num? cylinders;
  String? drive;
  String? transmission;
  num? cityMpg;
  num? highwayMpg;
  num? combinedMpg;
  dynamic electricRangeMiles;

  VindecoderDataFueleconomyVariantsItem({
    this.epaId,
    this.model,
    this.vehicleClass,
    this.powertrain,
    this.fuelType,
    this.displacementL,
    this.cylinders,
    this.drive,
    this.transmission,
    this.cityMpg,
    this.highwayMpg,
    this.combinedMpg,
    this.electricRangeMiles,
  });

  factory VindecoderDataFueleconomyVariantsItem.fromJson(Map<String, dynamic> json) => VindecoderDataFueleconomyVariantsItem(
      epaId: json['epaId'],
      model: json['model'],
      vehicleClass: json['vehicleClass'],
      powertrain: json['powertrain'],
      fuelType: json['fuelType'],
      displacementL: json['displacementL'],
      cylinders: json['cylinders'],
      drive: json['drive'],
      transmission: json['transmission'],
      cityMpg: json['cityMpg'],
      highwayMpg: json['highwayMpg'],
      combinedMpg: json['combinedMpg'],
      electricRangeMiles: json['electricRangeMiles'],
    );
}

class VindecoderRequest {
  String vin;
  bool? recalls;
  bool? safetyRating;
  bool? fuelEconomy;

  VindecoderRequest({
    required this.vin,
    this.recalls,
    this.safetyRating,
    this.fuelEconomy,
  });

  Map<String, dynamic> toJson() => {
      'vin': vin,
      if (recalls != null) 'recalls': recalls,
      if (safetyRating != null) 'safetyRating': safetyRating,
      if (fuelEconomy != null) 'fuelEconomy': fuelEconomy,
    };
}
