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

enum BrewMethod: CaseIterable {
    case pourOver
    case frenchPress
    case aeroPress
    case espresso
    case coldBrew
    
    var displayName: LocalizedStringResource {
            switch self {
            case .pourOver: LocalizedStringResource("Pour Over", comment: "Brew method: hot water poured slowly over coffee grounds in a filter")
            case .frenchPress: LocalizedStringResource("French Press", comment: "Brew method: coffee steeped in a plunger pot, then pressed")
            case .aeroPress: LocalizedStringResource("AeroPress", comment: "Brew method: brewed in an AeroPress. AeroPress is a brand name and may stay untranslated")
            case .espresso: LocalizedStringResource("Espresso", comment: "Brew method: a short, intense shot of coffee made under pressure")
            case .coldBrew: LocalizedStringResource("Cold Brew", comment: "Brew method: coffee steeped in cold water for many hours")
            }
    }

    var blurb: LocalizedStringResource {
        switch self {
        case .pourOver: LocalizedStringResource("Clean and bright. Pour slowly in small circles.", comment: "Short description of the pour over method")
        case .frenchPress: LocalizedStringResource("Full-bodied and rich. Steep, then press gently.", comment: "Short description of the French press method")
        case .aeroPress: LocalizedStringResource("Smooth and fast. Stir, then press steadily.", comment: "Short description of the AeroPress method")
        case .espresso: LocalizedStringResource("Short and intense. Pull a shot under pressure.", comment: "Short description of the espresso method. Pull a shot is barista slang for making espresso")
        case .coldBrew: LocalizedStringResource("Mellow and sweet. Steep slowly in cold water.", comment: "Short description of the cold brew method")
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
    // Bean and roaster names are proper names, so they stay plain strings and are never translated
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
