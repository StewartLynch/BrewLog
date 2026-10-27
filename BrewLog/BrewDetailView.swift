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

    private var brewedText: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/dd/yyyy"
        return "Brewed " + formatter.string(from: brew.brewedAt)
    }

    private var ratingText: String {
        let word = brew.rating == 1 ? "star" : "stars"
        return "\(brew.rating) \(word)"
    }

    private var cupsText: String {
        let word = brew.cups == 1 ? "cup" : "cups"
        return "Makes \(brew.cups) \(word)"
    }

    private var timeText: String {
        "\(brew.brewSeconds / 60):" + String(format: "%02d", brew.brewSeconds % 60)
    }

    private var shareMessage: String {
        "Just brewed " + brew.beanName + "!"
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

                Text(ratingText)
                Text(cupsText)
                Text("Dose: \(String(format: "%.0f", brew.doseGrams)) g")
                Text("Water: \(String(format: "%.0f", brew.waterMl)) ml")
                Text("Temperature: \(String(format: "%.0f", brew.temperatureC))°C")
                Text("Time: " + timeText)
                Text("Bag price: $\(String(format: "%.2f", brew.bagPrice))")
                Text(brewedText)

                HStack {
                    Text("Grind")
                    Text("Bloom")
                    Text("Pour")
                }
                .font(.caption)
                .padding(.vertical, 6)
                .padding(.horizontal, 12)
                .background(.thinMaterial, in: Capsule())

                if isFavorite {
                    Label("One of your favorites", systemImage: "star.fill")
                        .foregroundStyle(.yellow)
                }

                HStack {
                    ShareLink(item: shareMessage) {
                        Label("Share", systemImage: "square.and.arrow.up")
                    }
                    .buttonStyle(.borderedProminent)

                    Link(destination: URL(string: "https://example.com")!) {
                        HStack {
                            Text("Visit Roaster")
                                .lineLimit(1)
                            Image(systemName: "arrow.right")
                        }
                        .frame(width: 130)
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
