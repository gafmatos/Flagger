import SwiftUI

struct CountryDetailView: View {
    let country: Country

    var body: some View {
        VStack(spacing: 16) {
            AsyncImage(url: URL(string: country.flag.url_png)) { image in
                image.resizable().scaledToFit()
            } placeholder: {
                ProgressView()
            }
            .frame(height: 160)

            Text(country.names.common)
                .font(.largeTitle)
                .bold()
            Text(country.names.official)
                .foregroundStyle(.secondary)

            Text("Capital: \(country.capitals.first?.name ?? "None")")
            Text("Region: \(country.region)")
            Text("Subregion: \(country.subregion ?? "None")")

            Text(country.flag.description)
                .font(.footnote)
                .foregroundStyle(.secondary)

            Spacer()
        }
        .padding()
    }
}

