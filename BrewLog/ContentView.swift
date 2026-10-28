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

    private let screenTitle = LocalizedStringResource("Brews", comment: "Navigation title of the main list of brews")
    private let removeString = LocalizedStringResource("Remove Favorite", comment: "Swipe action that removes a brew from favorites")
    private let addString = LocalizedStringResource("Add Favorite", comment: "Swipe action that adds a brew to favorites")
    private let tipString = LocalizedStringResource("Tips", comment: "Toolbar button that shows a usage tip")
    private let tipTitleString = LocalizedStringResource("Tip", comment: "Title of the alert that shows a usage tip")
    private let okString = LocalizedStringResource("OK", comment: "Button that dismisses the tip alert")
    private let cuTitleString = LocalizedStringResource("Select a brew", comment: "Title of the ContentUnavailable View if no brew is selected")

    var body: some View {
        NavigationSplitView {
            List(selection: $selectedID) {
                Section {
                    ForEach(Brew.samples) { brew in
                        BrewRow(brew: brew, isFavorite: favorites.contains(brew.id))
                            .tag(brew.id)
                        .swipeActions {
                            Button(favorites.contains(brew.id) ? removeString : addString) {
                                toggle(brew)
                            }
                            .tint(.yellow)
                        }
                    }
                } header: {
                    Text(LocalizedStringResource("Good morning, coffee lover!", comment: "Greeting shown above the list of views"))
                }
            }
            .navigationTitle(screenTitle)
            .toolbar {
                Button(tipString, systemImage: "lightbulb") { showingTip = true }
            }
            .alert(tipTitleString, isPresented: $showingTip) {
                Button(okString, role: .cancel) { }
            } message: {
                Text(LocalizedStringResource("Swipe a brew to mark it as a favorite.", comment:"Body of the usage tip alert"))
            }
        } detail:  {
            if let brew = Brew.samples.first(where: {$0.id == selectedID}) {
                BrewDetailView(brew: brew, isFavorite: favorites.contains(brew.id))
            } else {
                ContentUnavailableView(
                    cuTitleString,
                    systemImage: "cup.and.heat.waves",
                    description: Text(LocalizedStringResource("Choose a brew from the list to see its details.", comment:"Instructions to tap on a brew from the list"))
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
            }
            Spacer()
            Text(brew.method.displayName)
                .font(.caption)
                .lineLimit(1)
                .minimumScaleFactor(0.75)
            if isFavorite {
                Image(systemName: "star.fill")
                    .foregroundStyle(.yellow)
                    .accessibilityLabel(Text(LocalizedStringResource("Favorite", comment: "VoiceOver label for the star shown next to a favorite brew")))
            }
        }
    }
}

#Preview {
    ContentView()
}
