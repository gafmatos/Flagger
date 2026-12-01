import SwiftUI

struct CountryRowView: View {
    let country: Country

    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: URL(string: country.flag.url_png)) { image in
                image.resizable().scaledToFit()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 48, height: 32)
            .clipShape(RoundedRectangle(cornerRadius: 4))

            VStack(alignment: .leading) {
                Text(country.names.common)
                    .font(.headline)
                Text("\(country.capitals.first?.name ?? "No capital") · \(country.region)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
