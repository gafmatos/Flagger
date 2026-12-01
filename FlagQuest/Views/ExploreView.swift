import SwiftUI

struct ExploreView: View {
    @State private var countries: [Country] = []
    @State private var searchText = ""
    @State private var selectedRegion = "All"

    let regions = ["All", "Africa", "Americas", "Asia", "Europe", "Oceania"]

    var filteredCountries: [Country] {
        countries.filter { country in
            let matchesSearch = searchText.isEmpty || country.names.common.localizedCaseInsensitiveContains(searchText)
            let matchesRegion = selectedRegion == "All" || country.region == selectedRegion
            return matchesSearch && matchesRegion
        }
    }

    var body: some View {
        NavigationStack {
            VStack {
                TextField("Search countries", text: $searchText)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)

                Picker("Region", selection: $selectedRegion) {
                    ForEach(regions, id: \.self) { region in
                        Text(region)
                    }
                }
                .pickerStyle(.menu)

                List {
                    ForEach(filteredCountries) { country in
                        NavigationLink {
                            CountryDetailView(country: country)
                        } label: {
                            CountryRowView(country: country)
                        }
                    }
                }
            }
            .navigationTitle("Explore")
            .task {
                do {
                    countries = try await CountryService.getAllCountries()
                } catch {
                    print(error)
                }
            }
        }
    }
}
