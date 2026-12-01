import SwiftUI

struct QuizView: View {
    
    func newQuestion() {
        options = Array(countries.shuffled().prefix(4))
        answer = options.randomElement()
        selected = nil
    }

    func color(option: Country) -> Color {
        guard selected != nil else { return .white }
        if option.id == answer?.id { return .fqCorrect }
        if option.id == selected?.id { return .fqWrong }
        return .fqBorder
    }

    func textColor(option: Country) -> Color {
        guard selected != nil else { return .fqInk }
        if option.id == answer?.id || option.id == selected?.id { return .white }
        return .fqMuted
    }
    
    
    @State private var countries: [Country] = []
    @State private var options: [Country] = []
    @State private var answer: Country?
    @State private var selected: Country?
    @State private var score = 0
    @State private var questionNumber = 1

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Question \(questionNumber)")
                    .font(.headline)
                    .foregroundStyle(Color.fqMuted)
                Spacer()
                Text("Score: \(score)")
                    .font(.headline)
                    .foregroundStyle(Color.fqAccent)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 6)
                    .background(Color.fqAccentSoft)
                    .clipShape(Capsule())
            }

            if let answer {
                VStack(spacing: 16) {
                    AsyncImage(url: URL(string: answer.flag.url_png)) { image in
                        image.resizable().scaledToFit()
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .shadow(radius: 4)
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(height: 130)

                    Text("Which country is this?")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundStyle(Color.fqInk)
                }
                .padding(24)
                .frame(maxWidth: .infinity)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 24))

                ForEach(options) { option in
                    Button {
                        selected = option
                        if option.id == answer.id {
                            score += 1
                        }
                    } label: {
                        Text(option.names.common)
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(color(option: option))
                            .foregroundStyle(textColor(option: option))
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .disabled(selected != nil)
                }

                Spacer()

                if let selected {
                    Text(selected.id == answer.id ? "Correct!" : "Not quite. It's \(answer.names.common).")
                        .font(.headline)
                        .foregroundStyle(selected.id == answer.id ? Color.fqCorrect : Color.fqWrong)

                    Button {
                        questionNumber += 1
                        newQuestion()
                    } label: {
                        Text("Next Question")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.fqInk)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                }
            } else {
                Spacer()
                ProgressView("Loading...")
                Spacer()
            }
        }
        .padding()
        .background(Color.fqBackground)
        .task {
            do {
                countries = try await CountryService.getAllCountries()
                newQuestion()
            } catch {
                print(error)
            }
        }
    }


}
