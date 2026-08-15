import '../models/center.dart';
 
const List<RecyclingCenter> centersData = [
  RecyclingCenter(
    id: 'centro_001',
    name: 'Centro de compra de metales Jardines de Santa Clara',
    area: 'Jardines de Santa Clara, Ecatepec de Morelos',
    type: CenterType.metals,
    mapsUrl: 'https://maps.app.goo.gl/qR7LXm41ANZSVNVQ7',
    schedule: 'Pendiente de verificar',
    phone: 'Pendiente de verificar',
    acceptsElectronicWaste: null,
    acceptedWaste: [],
    locationVerified: true,
    electronicWasteVerified: false,
    verificationMethod: 'Encuesta realizada al encargado',
    notes:
        'Establecimiento incluido como parte de la investigación de campo. '
        'La recepción de residuos tecnológicos aún no ha sido confirmada.',
  ),
 
  RecyclingCenter(
    id: 'centro_002',
    name: 'Centro de compra de metales Río de Luz',
    area: 'Río de Luz, Ecatepec de Morelos',
    type: CenterType.metals,
    mapsUrl: 'https://maps.app.goo.gl/7hBNrnVGcH6ubfPG6',
    schedule: 'Pendiente de verificar',
    phone: 'Pendiente de verificar',
    acceptsElectronicWaste: null,
    acceptedWaste: [],
    locationVerified: true,
    electronicWasteVerified: false,
    verificationMethod: 'Encuesta realizada a empleado',
    notes:
        'Establecimiento incluido como parte de la investigación de campo. '
        'La recepción de residuos tecnológicos aún no ha sido confirmada.',
  ),
 
  RecyclingCenter(
    id: 'centro_003',
    name: 'Expendio de cartón Jardines de Cerro Gordo',
    area: 'Jardines de Cerro Gordo, Ecatepec de Morelos',
    type: CenterType.cardboard,
    mapsUrl: 'https://maps.app.goo.gl/bFUJTCEamCzermhj9',
    schedule: 'Pendiente de verificar',
    phone: 'Pendiente de verificar',
    acceptsElectronicWaste: null,
    acceptedWaste: [],
    locationVerified: true,
    electronicWasteVerified: false,
    verificationMethod: 'Encuesta realizada a empleado',
    notes:
        'Punto incluido como parte de la investigación de campo. '
        'No existe todavía confirmación de recepción de residuos tecnológicos.',
  ),
];