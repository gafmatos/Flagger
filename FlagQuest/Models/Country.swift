
import Foundation


struct CountryResponse: Codable {
    let data: CountryData
}

struct CountryData: Codable {
    let objects: [Country]
}

struct Country: Codable, Identifiable {
    let uuid: String
    let names: CountryNames
    let capitals: [Capital]
    let flag: Flag
    let region: String
    let subregion: String?

    var id: String { uuid }
}

struct CountryNames: Codable {
    let common: String
    let official: String
}

struct Capital: Codable {
    let name: String
}

struct Flag: Codable {
    let url_png: String
    let description: String
}


