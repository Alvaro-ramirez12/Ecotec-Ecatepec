enum CenterType {
  metals,
  recycling,
  cardboard,
  electronicWaste,
  collectionPoint,
  
}
 
class RecyclingCenter {

  final String id;

  final String name;

  final String area;

  final CenterType type;
 
  final String mapsUrl;

  final String schedule;

  final String phone;
 
  final bool? acceptsElectronicWaste;

  final List<String> acceptedWaste;
 
  final bool locationVerified;

  final bool electronicWasteVerified;
 
  final String verificationMethod;

  final String notes;
 
  const RecyclingCenter({

    required this.id,

    required this.name,

    required this.area,

    required this.type,

    required this.mapsUrl,

    required this.schedule,

    required this.phone,

    required this.acceptsElectronicWaste,

    required this.acceptedWaste,

    required this.locationVerified,

    required this.electronicWasteVerified,

    required this.verificationMethod,

    required this.notes,

  });

}
 