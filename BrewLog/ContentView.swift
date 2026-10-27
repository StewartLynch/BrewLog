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

struct ContentView: View {
    @State private var favorites: Set<UUID> = []
    @State private var showingTip = false
    @State private var selectedID: Brew.ID?

    private let screenTitle = "Brews"

    var body: some View {
        NavigationSplitView {
            List(selection: $selectedID) {
                Section {
                    ForEach(Brew.samples) { brew in
                        BrewRow(brew: brew, isFavorite: favorites.contains(brew.id))
                            .tag(brew.id)
                        .swipeActions {
                            Button(favorites.contains(brew.id) ? "Remove Favorite" : "Add Favourite") {
                                toggle(brew)
                            }
                            .tint(.yellow)
                        }
                    }
                } header: {
                    Text("Good morning, coffee lover!")
                }
            }
            .navigationTitle(screenTitle)
            .toolbar {
                Button("Tips", systemImage: "lightbulb") { showingTip = true }
            }
            .alert("Tip", isPresented: $showingTip) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Swipe a brew to mark it as a favorite.")
            }
        } detail:  {
            if let brew = Brew.samples.first(where: {$0.id == selectedID}) {
                BrewDetailView(brew: brew, isFavorite: favorites.contains(brew.id))
            } else {
                ContentUnavailableView(
                    "Select a Brew",
                    systemImage: "cup.and.heat.waves",
                    description: Text("Choose a brew from the list to see its details.")
                )
            }
        }
    }

    private func toggle(_ brew: Brew) {
        if favorites.contains(brew.id) {
            favorites.remove(brew.id)
        } else {
            favorites.insert(brew.id)
        }
    }
}

struct BrewRow: View {
    let brew: Brew
    let isFavorite: Bool

    var body: some View {
        HStack {
            Image(systemName: brew.method.symbol)
                .frame(width: 32)
                .foregroundStyle(.tint)
            VStack(alignment: .leading) {
                Text(brew.beanName)
                    .font(.headline)
                Text(brew.roaster)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            Spacer()
            Text(brew.method.rawValue)
                .font(.caption)
                .lineLimit(1)
                .frame(width: 70)
            if isFavorite {
                Image(systemName: "star.fill")
                    .foregroundStyle(.yellow)
                    .accessibilityLabel("Favorite")
            }
        }
    }
}

#Preview {
    ContentView()
}
