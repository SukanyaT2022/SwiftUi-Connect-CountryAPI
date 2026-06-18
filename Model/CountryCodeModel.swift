import Foundation

struct CountryResponse: Codable {
    let data: CountryData
}

struct CountryData: Codable {
    let objects: [Country]
}

struct Country: Codable, Identifiable {
    let id = UUID()

    let names: Names
    let flag: Flag
    let callingCodes: [String]

    enum CodingKeys: String, CodingKey {
        case names
        case flag
        case callingCodes = "calling_codes"
    }

    var countryName: String {
        names.common
    }

    var dialCode: String {
        "+\(callingCodes.first ?? "")"
    }

    var flagEmoji: String {
        flag.emoji
    }
}

struct Names: Codable {
    let common: String
}

struct Flag: Codable {
    let emoji: String
}

