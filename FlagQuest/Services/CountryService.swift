//
//  CountryService.swift
//  FlagQuest
//
//  Created by Gabriel Matos on 29/11/26.
//

import Foundation

class CountryService {
    
    static func getCountry(name: String) async throws -> Country {
        let endpoint = "https://api.restcountries.com/countries/v5/names.common/\(name)"
        
        guard let url = URL(string: endpoint) else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.setValue("Bearer \(Secrets.apiKey)", forHTTPHeaderField: "Authorization")
        
        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            let country = try JSONDecoder().decode(Country.self, from: data)
            return country
        } catch {
            print(error)
            throw error
        }
    }
    
    
    static func getAllCountries() async throws -> [Country] {
        let endpoint = "https://api.restcountries.com/countries/v5?limit=100"
        
        guard let url = URL(string: endpoint) else {
            throw URLError(.badURL)
        }
        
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
