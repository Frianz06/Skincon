export const CAVITE_PROVINCE = 'Cavite'

export const CAVITE_CITIES = {
  'Alfonso': '4123',
  'Amadeo': '4119',
  'Bacoor': '4102',
  'Carmona': '4116',
  'Cavite City': '4100',
  'Dasmariñas': '4114',
  'General Emilio Aguinaldo': '4124',
  'General Mariano Alvarez': '4117',
  'General Trias': '4107',
  'Imus': '4103',
  'Indang': '4122',
  'Kawit': '4104',
  'Magallanes': '4113',
  'Maragondon': '4112',
  'Mendez': '4121',
  'Naic': '4110',
  'Noveleta': '4105',
  'Rosario': '4106',
  'Silang': '4118',
  'Tagaytay': '4120',
  'Tanza': '4108',
  'Ternate': '4111',
  'Trece Martires': '4109',
}

export const CAVITE_CITY_OPTIONS = Object.keys(CAVITE_CITIES).sort((a, b) =>
  a.localeCompare(b, 'en')
)

export const CAVITE_CENTER = { lat: 14.2456, lng: 120.8786 }
export const CAVITE_DEFAULT_ZOOM = 10

export function getCavitePostalCode(city) {
  return CAVITE_CITIES[city] || ''
}

export function isCaviteCity(city) {
  return Object.prototype.hasOwnProperty.call(CAVITE_CITIES, city)
}
