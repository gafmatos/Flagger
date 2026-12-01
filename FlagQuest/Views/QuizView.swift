import SwiftUI

struct QuizView: View {
    @State private var countries: [Country] = []
    @State private var options: [Country] = []
    @State private var answer: Country?
    @State private var selected: Country?
    @State private var score = 0
    @State private var questionNumber = 1

    var body: some View {
        VStack(spacing: 20) {
            Text("Question \(questionNumber) · Score: \(score)")
                .font(.headline)

            if let answer {
                AsyncImage(url: URL(string: answer.flag.url_png)) { image in
                    image.resizable().scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(height: 150)

                Text("Which country is this?")
                    .font(.title2)
                    .bold()

                ForEach(options) { option in
                    Button {
                        choose(option)
                    } label: {
                        Text(option.names.common)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(color(for: option))
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .disabled(selected != nil)
                }

                if selected != nil {
                    Button("Next Question") {
                        questionNumber += 1
                        newQuestion()
                    }
                    .buttonStyle(.borderedProminent)
                }
            } else {
                ProgressView("Loading...")
            }
        }
        .padding()
        .task {
            do {
                countries = try await CountryService.getAllCountries()
                newQuestion()
            } catch {
                print(error)
            }
        }
    }

    func newQuestion() {
        options = Array(countries.shuffled().prefix(4))
        answer = options.randomElement()
        selected = nil
    }

    func choose(_ option: Country) {
        selected = option
        if option.id == answer?.id {
            score += 1
        }
    }

    func color(for option: Country) -> Color {
        guard selected != nil else { return .blue }
        if option.id == answer?.id { return .green }
        if option.id == selected?.id { return .red }
        return .gray
    }
}
