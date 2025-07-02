class CountryModel {
  int? status;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  CountryModel(
      {this.status, this.statusText, this.message, this.data, this.exeTime});

  CountryModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusText = json['statusText'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    exeTime = json['exeTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['statusText'] = statusText;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['exeTime'] = exeTime;
    return data;
  }
}

class Data {
  List<DataDetail>? dataDetail;

  Data({this.dataDetail});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      dataDetail = <DataDetail>[];
      json['data'].forEach((v) {
        dataDetail!.add(DataDetail.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (dataDetail != null) {
      data['data'] = dataDetail!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DataDetail {
  late final String name;
  String? region;
  String? subregion;
  String? native;
  String? tld;
  String? currencySymbol;
  String? currencyName;
  String? currency;
  String? capital;
  String? numericCode;
  String? iso2;
  String? iso3;
  String? emojiU;
  int? id;
  dynamic latitude;
  dynamic longitude;
  String? emoji;
  String? phoneCode;
  Translations? translations;
  List<Timezones>? timezones;
  bool? isActive;
  String? sId;

  DataDetail(
      {required this.name,
        this.region,
        this.subregion,
        this.native,
        this.tld,
        this.currencySymbol,
        this.currencyName,
        this.currency,
        this.capital,
        this.numericCode,
        this.iso2,
        this.iso3,
        this.emojiU,
        this.id,
        this.latitude,
        this.longitude,
        this.emoji,
        this.phoneCode,
        this.translations,
        this.timezones,
        this.isActive,
        this.sId});

  DataDetail.fromJson(Map<String, dynamic> json) {
    name = json['name'] ?? "Null";
    region = json['region'];
    subregion = json['subregion'];
    native = json['native'];
    tld = json['tld'];
    currencySymbol = json['currency_symbol'];
    currencyName = json['currency_name'];
    currency = json['currency'];
    capital = json['capital'];
    numericCode = json['numeric_code'];
    iso2 = json['iso2'];
    iso3 = json['iso3'];
    emojiU = json['emojiU'];
    id = json['id'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    emoji = json['emoji'];
    phoneCode = json['phone_code'];
    translations = json['translations'] != null
        ? Translations.fromJson(json['translations'])
        : null;
    if (json['timezones'] != null) {
      timezones = <Timezones>[];
      json['timezones'].forEach((v) {
        timezones!.add(Timezones.fromJson(v));
      });
    }
    isActive = json['is_active'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['region'] = region;
    data['subregion'] = subregion;
    data['native'] = native;
    data['tld'] = tld;
    data['currency_symbol'] = currencySymbol;
    data['currency_name'] = currencyName;
    data['currency'] = currency;
    data['capital'] = capital;
    data['numeric_code'] = numericCode;
    data['iso2'] = iso2;
    data['iso3'] = iso3;
    data['emojiU'] = emojiU;
    data['id'] = id;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['emoji'] = emoji;
    data['phone_code'] = phoneCode;
    if (translations != null) {
      data['translations'] = translations!.toJson();
    }
    if (timezones != null) {
      data['timezones'] = timezones!.map((v) => v.toJson()).toList();
    }
    data['is_active'] = isActive;
    data['_id'] = sId;
    return data;
  }
}

class Translations {
  String? kr;
  String? ptBR;
  String? pt;
  String? nl;
  String? hr;
  String? fa;
  String? de;
  String? es;
  String? fr;
  String? ja;
  String? it;
  String? cn;
  String? tr;

  Translations(
      {this.kr,
        this.ptBR,
        this.pt,
        this.nl,
        this.hr,
        this.fa,
        this.de,
        this.es,
        this.fr,
        this.ja,
        this.it,
        this.cn,
        this.tr});

  Translations.fromJson(Map<String, dynamic> json) {
    kr = json['kr'];
    ptBR = json['pt-BR'];
    pt = json['pt'];
    nl = json['nl'];
    hr = json['hr'];
    fa = json['fa'];
    de = json['de'];
    es = json['es'];
    fr = json['fr'];
    ja = json['ja'];
    it = json['it'];
    cn = json['cn'];
    tr = json['tr'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['kr'] = kr;
    data['pt-BR'] = ptBR;
    data['pt'] = pt;
    data['nl'] = nl;
    data['hr'] = hr;
    data['fa'] = fa;
    data['de'] = de;
    data['es'] = es;
    data['fr'] = fr;
    data['ja'] = ja;
    data['it'] = it;
    data['cn'] = cn;
    data['tr'] = tr;
    return data;
  }
}

class Timezones {
  String? zoneName;
  int? gmtOffset;
  String? gmtOffsetName;
  String? abbreviation;
  String? tzName;

  Timezones(
      {this.zoneName,
        this.gmtOffset,
        this.gmtOffsetName,
        this.abbreviation,
        this.tzName});

  Timezones.fromJson(Map<String, dynamic> json) {
    zoneName = json['zoneName'];
    gmtOffset = json['gmtOffset'];
    gmtOffsetName = json['gmtOffsetName'];
    abbreviation = json['abbreviation'];
    tzName = json['tzName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['zoneName'] = zoneName;
    data['gmtOffset'] = gmtOffset;
    data['gmtOffsetName'] = gmtOffsetName;
    data['abbreviation'] = abbreviation;
    data['tzName'] = tzName;
    return data;
  }
}
