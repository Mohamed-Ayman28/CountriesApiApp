class CountryModel {
  Name? name;
  List<String>? capital;
  int? population;
  bool? independent;
  String? status;
  List<String>? continents;
  Languages? languages;
  Flags? flags;
  double? area;
  String? fifa;

  CountryModel({
    this.name,
    this.capital,
    this.population,
    this.independent,
    this.status,
    this.continents,
    this.languages,
    this.flags,
    this.area,
    this.fifa,
  });

  CountryModel.fromJson(Map<String, dynamic> json) {
    name = json['name'] != null ? Name.fromJson(json['name']) : null;

    if (json['capital'] != null &&
        json['capital'] is List &&
        (json['capital'] as List).isNotEmpty) {
      capital = (json['capital'] as List).map((e) => e.toString()).toList();
    } else {
      capital = null;
    }

    population = json['population'];
    independent = json['independent'];
    status = json['status'];

    if (json['continents'] != null &&
        json['continents'] is List &&
        (json['continents'] as List).isNotEmpty) {
      continents = (json['continents'] as List)
          .map((e) => e.toString())
          .toList();
    } else {
      continents = null;
    }

    languages = json['languages'] != null
        ? Languages.fromJson(json['languages'])
        : null;

    flags = json['flags'] != null ? Flags.fromJson(json['flags']) : null;

    if (json['area'] != null) {
      area = (json['area'] is int)
          ? (json['area'] as int).toDouble()
          : json['area'] as double?;
    } else {
      area = null;
    }

    fifa = (json['fifa'] != null && json['fifa'].toString().isNotEmpty)
        ? json['fifa'].toString()
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (name != null) data['name'] = name!.toJson();
    data['capital'] = capital;
    data['population'] = population;
    data['independent'] = independent;
    data['status'] = status;
    data['continents'] = continents;
    if (languages != null) data['languages'] = languages!.toJson();
    if (flags != null) data['flags'] = flags!.toJson();
    data['area'] = area;
    data['fifa'] = fifa;
    return data;
  }
}

class Name {
  String? common;
  String? official;

  Name({this.common, this.official});

  Name.fromJson(Map<String, dynamic> json) {
    common = json['common']?.toString();
    official = json['official']?.toString();
  }

  Map<String, dynamic> toJson() {
    return {'common': common, 'official': official};
  }
}

class Languages {
  Map<String, String>? allLanguages;

  Languages({this.allLanguages});

  Languages.fromJson(Map<String, dynamic> json) {
    if (json.isNotEmpty) {
      allLanguages = json.map((key, value) => MapEntry(key, value.toString()));
    } else {
      allLanguages = {};
    }
  }

  Map<String, dynamic> toJson() {
    return allLanguages ?? {};
  }
}

class Flags {
  String? png;
  String? svg;
  String? alt;

  Flags({this.png, this.svg, this.alt});

  Flags.fromJson(Map<String, dynamic> json) {
    png = json['png']?.toString();
    svg = json['svg']?.toString();
    alt = json['alt']?.toString();
  }

  Map<String, dynamic> toJson() {
    return {'png': png, 'svg': svg, 'alt': alt};
  }
}
