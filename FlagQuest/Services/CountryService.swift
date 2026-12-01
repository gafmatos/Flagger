

import Foundation

class CountryService {
    
    static func getAllCountries() async throws -> [Country] {
        guard let url = URL(string: "https://api.restcountries.com/countries/v5?limit=100") else{ throw URLError(.badURL)}
        
        
        var request = URLRequest(url: url)
        request.setValue("Bearer \(Secrets.apiKey)", forHTTPHeaderField: "Authorization")
        
        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            let response = try JSONDecoder().decode(CountryResponse.self, from: data)
            let countries = response.data.objects.filter { !$0.flag.url_png.isEmpty }
            return countries
        } catch {
            print(error)
            throw error
        }
    }
}
