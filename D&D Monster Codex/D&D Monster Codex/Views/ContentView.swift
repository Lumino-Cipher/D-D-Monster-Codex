//
//  ContentView.swift
//  D&D Monster Codex
//
//  Created by Andrew Cameron on 11/30/26.
//

import SwiftUI

struct ContentView: View {
    @State private var monsters: [Monster] = []
    @State private var searchText: String = ""
    
    // Theme colors
    let deepCharcoal = Color(red: 23/255, green: 27/255, blue: 34/255)
    let slateCharcoal = Color(red: 37/255, green: 44/255, blue: 54/255)
    let mutedGold = Color(red: 197/255, green: 166/255, blue: 106/255)
    let sageTeal = Color(red: 128/255, green: 169/255, blue: 161/255)
    let warmIvory = Color(red: 229/255, green: 225/255, blue: 216/255)
    let mutedSilver = Color(red: 156/255, green: 165/255, blue: 177/255)
    
    let darkBlue = Color(red: 21/255, green: 34/255, blue: 56/255)
    
    var body: some View {
        ScrollView {
            
            VStack {
                HStack {
                    Image(systemName: "magnifyingglass")
                    TextField("Search...", text: $searchText)
                }
                .font(.title2)
                .foregroundStyle(mutedGold)
                .padding()
                
                if !monsters.isEmpty {
                    let len = min(monsters.count, 20)
                    ForEach(0..<len, id: \.self) {index in
                        MonsterCard(monster: monsters[index])
                    }
                } else {
                    Text("Not all those who wander are lost.")
                        .foregroundStyle(mutedGold)
                }
            }
        }
            
        .task (id: searchText) {
            try? await Task.sleep(for: .milliseconds(500))
            do {
                let service = MonsterService()
                let response = try await service.getMonsters(search: searchText)
                monsters = response.results
            } catch {
                print("Error: ", error)
            }
        }
        .background(deepCharcoal)
    }
}

#Preview {
    ContentView()
}
