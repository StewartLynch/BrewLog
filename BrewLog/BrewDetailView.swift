//
//----------------------------------------------
// Original project: BrewLog
//
// Follow me on Mastodon: https://iosdev.space/@StewartLynch
// Follow me on Threads: https://www.threads.net/@stewartlynch
// Follow me on Bluesky: https://bsky.app/profile/stewartlynch.bsky.social
// Follow me on X: https://x.com/StewartLynch
// Follow me on LinkedIn: https://linkedin.com/in/StewartLynch
// Email: slynch@createchsol.com
// Subscribe on YouTube: https://youTube.com/@StewartLynch
// Buy me a ko-fi:  https://ko-fi.com/StewartLynch
//----------------------------------------------
// Copyright © 2026 CreaTECH Solutions (Stewart Lynch). All rights reserved.



import SwiftUI

struct BrewDetailView: View {
    let brew: Brew
    let isFavorite: Bool
    private var doseText: String {
        Measurement(value: brew.doseGrams, unit: UnitMass.grams)
            .formatted(.measurement(width: .abbreviated, usage: .asProvided))
    }

    private var waterText: String {
        Measurement(value: brew.waterMl, unit: UnitVolume.milliliters)
            .formatted(.measurement(width: .abbreviated, usage: .asProvided))
    }

    private var temperatureText: String {
        Measurement(value: brew.temperatureC, unit: UnitTemperature.celsius)
            .formatted(.measurement(width: .abbreviated, usage: .weather))
    }
    private var timeText: String {
        Duration.seconds(brew.brewSeconds).formatted(.units(allowed: [.hours, .minutes,.seconds], width: .abbreviated))
    }

    private var shareMessage: String {
        String(localized:"Just brewed \(brew.beanName)!", comment: "Text shared with friends. The placeholder is the name of a coffee bean.")
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Image(systemName: brew.method.symbol)
                    .font(.system(size: 64))
                    .foregroundStyle(.tint)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical)

                Text(brew.method.blurb)

                Text("^[\(brew.rating) star](inflect: true)", comment: "Star rating of a brew. The number is how many stars out of 5")
                Text("^[\(brew.cups) cup](inflect: true)", comment: "How many cups of coffee the brew makes. The number is the count of cups")
                Text("Dose: \(doseText)", comment: "Weight of coffee used. The placeholder is a formatted weight such a 18 g")
                Text("Water: \(waterText)", comment: "Amount of water used. The placeholder is a formated volume such as 300ml")
                Text("Temperature: \(temperatureText)", comment: "Water temperature, The placeholder is a formatted temperature such as 96 °C")
                Text("Time: \(timeText)",comment: "How long the brew took. The placeholder is a formatted duration such as 3 min, 30 seconds")
                Text("Bag price: \(brew.bagPrice.formatted(.currency(code: "USD")))", comment: "Price paid for the bag of beans.  The placeholder is a formatted price")
                Text("Brewed \(brew.brewedAt.formatted(date: .abbreviated, time: .shortened))", comment: "When the brew was made.  The placeholder is a formatted date and time")

                HStack {
                    Text("Grind", comment: "Brewing step 1: grind the coffee beans. A verb")
                    Text("Bloom", comment: "Brewing step 2: wet the grounds with a little hot wter so they release gas. A coffee term not a flower")
                    Text("Pour", comment: "Brewing step 3. pour the rest of the hot water over the grounds: A verb.")
                }
                .font(.caption)
                .padding(.vertical, 6)
                .padding(.horizontal, 12)
                .background(.thinMaterial, in: Capsule())

                if isFavorite {
                    Label {
                        Text("One of your favorites", comment: "Shown on a brew that the use has marked as a favorite")
                    } icon: {
                        Image(systemName: "star.fill")
                    }
                }

                HStack {
                    ShareLink(item: shareMessage) {
                        Label {
                            Text("Share", comment: "Button that shares this view with other people. A verb")
                                .minimumScaleFactor(0.75)
                        } icon: {
                            Image(systemName: "square.and.arrow.up")
                        }
                    }
                    .buttonStyle(.borderedProminent)

                    Link(destination: URL(string: "https://example.com")!) {
                        HStack {
                            Text("Visit Roaster", comment: "Button that opens the roaster's website")
                                .lineLimit(1)
                                .minimumScaleFactor(0.75)
                            Image(systemName: "arrow.forward")
                        }
                    }
                    .buttonStyle(.bordered)
                }
            }
            .padding()
        }
        .navigationTitle(brew.beanName)
    }
}

#Preview {
    NavigationStack {
        BrewDetailView(brew: Brew.samples[0], isFavorite: true)
    }
}
