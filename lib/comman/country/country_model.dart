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
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    exeTime = json['exeTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['statusText'] = this.statusText;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['exeTime'] = this.exeTime;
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
        dataDetail!.add(new DataDetail.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.dataDetail != null) {
      data['data'] = this.dataDetail!.map((v) => v.toJson()).toList();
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
        ? new Translations.fromJson(json['translations'])
        : null;
    if (json['timezones'] != null) {
      timezones = <Timezones>[];
      json['timezones'].forEach((v) {
        timezones!.add(new Timezones.fromJson(v));
      });
    }
    isActive = json['is_active'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['region'] = this.region;
    data['subregion'] = this.subregion;
    data['native'] = this.native;
    data['tld'] = this.tld;
    data['currency_symbol'] = this.currencySymbol;
    data['currency_name'] = this.currencyName;
    data['currency'] = this.currency;
    data['capital'] = this.capital;
    data['numeric_code'] = this.numericCode;
    data['iso2'] = this.iso2;
    data['iso3'] = this.iso3;
    data['emojiU'] = this.emojiU;
    data['id'] = this.id;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['emoji'] = this.emoji;
    data['phone_code'] = this.phoneCode;
    if (this.translations != null) {
      data['translations'] = this.translations!.toJson();
    }
    if (this.timezones != null) {
      data['timezones'] = this.timezones!.map((v) => v.toJson()).toList();
    }
    data['is_active'] = this.isActive;
    data['_id'] = this.sId;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['kr'] = this.kr;
    data['pt-BR'] = this.ptBR;
    data['pt'] = this.pt;
    data['nl'] = this.nl;
    data['hr'] = this.hr;
    data['fa'] = this.fa;
    data['de'] = this.de;
    data['es'] = this.es;
    data['fr'] = this.fr;
    data['ja'] = this.ja;
    data['it'] = this.it;
    data['cn'] = this.cn;
    data['tr'] = this.tr;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['zoneName'] = this.zoneName;
    data['gmtOffset'] = this.gmtOffset;
    data['gmtOffsetName'] = this.gmtOffsetName;
    data['abbreviation'] = this.abbreviation;
    data['tzName'] = this.tzName;
    return data;
  }
}
