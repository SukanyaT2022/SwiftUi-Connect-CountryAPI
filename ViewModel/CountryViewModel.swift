import Combine
import SwiftUI
import Foundation

class CountryViewModel: ObservableObject {
//    @Published var countries: [String] = []
    @Published var countryCode: [[String: String]] = []
    @Published var selectedCountryVar: String = ""
    //start
    func getCountryNames() async throws -> [[String: String]] {

        guard let url = URL(string: "https://api.restcountries.com/countries/v5") else {
            return []
        }

        let token = "rc_live_e18ef60982494815850f65909e01ba67"

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            return []
        }

        print("Status Code:", httpResponse.statusCode)

        guard
            let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
            let dataDict = json["data"] as? [String: Any],
            let objects = dataDict["objects"] as? [[String: Any]]
        else {
            return []
        }

        var countryNames: [[String:String]] = []

        for item in objects {
            // Extract common name
            var name: String?
            if let names = item["names"] as? [String: Any],
               let common = names["common"] as? String, !common.isEmpty {
                name = common
            }

            // Extract first calling code (string)
            var code: String?
            if let callingCodes = item["calling_codes"] as? [String],
               let first = callingCodes.first, !first.isEmpty {
                code = first
            }

            // Only add if both are available
            if let code = code, let name = name {
                countryNames.append([code: name])
            }
        }

        return countryNames
    }
    
    
    //end
}
