import '../data/centers_data.dart';

import '../models/center.dart';
 
class CenterService {

  const CenterService();
 
  List<RecyclingCenter> getAllCenters() {

    return centersData;

  }
 
  RecyclingCenter? getCenterById(String id) {

    for (final RecyclingCenter center in centersData) {

      if (center.id == id) {

        return center;

      }

    }
 
    return null;

  }
 
  List<RecyclingCenter> getVerifiedElectronicWasteCenters() {

    return centersData.where((RecyclingCenter center) {

      return center.electronicWasteVerified &&

          center.acceptsElectronicWaste == true;

    }).toList();

  }
 
  List<RecyclingCenter> getResearchLocations() {

    return centersData.where((RecyclingCenter center) {

      return center.locationVerified;

    }).toList();

  }
 
  List<RecyclingCenter> searchCenters(String query) {

    final String text = query.trim().toLowerCase();
 
    if (text.isEmpty) {

      return centersData;

    }
 
    return centersData.where((RecyclingCenter center) {

      return center.name.toLowerCase().contains(text) ||

          center.area.toLowerCase().contains(text);

    }).toList();

  }

}
 