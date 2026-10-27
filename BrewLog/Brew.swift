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



import Foundation

enum BrewMethod: String, CaseIterable {
    case pourOver = "Pour Over"
    case frenchPress = "French Press"
    case aeroPress = "AeroPress"
    case espresso = "Espresso"
    case coldBrew = "Cold Brew"

    var blurb: String {
        switch self {
        case .pourOver: "Clean and bright. Pour slowly in small circles."
        case .frenchPress: "Full-bodied and rich. Steep, then press gently."
        case .aeroPress: "Smooth and fast. Stir, then press steadily."
        case .espresso: "Short and intense. Pull a shot under pressure."
        case .coldBrew: "Mellow and sweet. Steep slowly in cold water."
        }
    }

    var symbol: String {
        switch self {
        case .pourOver: "drop"
        case .frenchPress: "cup.and.saucer"
        case .aeroPress: "arrow.down.circle"
        case .espresso: "bolt"
        case .coldBrew: "snowflake"
        }
    }
}

struct Brew: Identifiable {
    let id = UUID()
    let beanName: String
    let roaster: String
    let method: BrewMethod
    let doseGrams: Double
    let waterMl: Double
    let temperatureC: Double
    let brewSeconds: Int
    let cups: Int
    let rating: Int
    let bagPrice: Double
    let brewedAt: Date

    static func date(_ year: Int, _ month: Int, _ day: Int, _ hour: Int, _ minute: Int) -> Date {
        Calendar.current.date(from: DateComponents(year: year, month: month, day: day, hour: hour, minute: minute)) ?? .now
    }

    static let samples: [Brew] = [
        Brew(
            beanName: "Ethiopia Guji",
            roaster: "North Dock Coffee Roasters",
            method: .pourOver,
            doseGrams: 18,
            waterMl: 300,
            temperatureC: 96,
            brewSeconds: 210,
            cups: 2,
            rating: 5,
            bagPrice: 21.5,
            brewedAt: date(2026, 10, 18, 7, 45)
        ),
        Brew(
            beanName: "Colombia Huila",
            roaster: "Lantern & Co.",
            method: .frenchPress,
            doseGrams: 30,
            waterMl: 500,
            temperatureC: 93,
            brewSeconds: 240,
            cups: 3,
            rating: 4,
            bagPrice: 18,
            brewedAt: date(2026, 10, 19, 8, 10)
        ),
        Brew(
            beanName: "Sumatra Mandheling",
            roaster: "Harbour Street Roastery",
            method: .espresso,
            doseGrams: 18,
            waterMl: 36,
            temperatureC: 94,
            brewSeconds: 28,
            cups: 1,
            rating: 1,
            bagPrice: 16.75,
            brewedAt: date(2026, 10, 20, 6, 30)
        ),
        Brew(
            beanName: "Kenya AA",
            roaster: "North Dock Coffee Roasters",
            method: .coldBrew,
            doseGrams: 100,
            waterMl: 1000,
            temperatureC: 4,
            brewSeconds: 43_200,
            cups: 4,
            rating: 3,
            bagPrice: 24,
            brewedAt: date(2026, 10, 21, 20, 0)
        )
    ]
}
