//
//  MonsterCard.swift
//  D&D Monster Codex
//
//  Created by Andrew Cameron on 11/30/26.
//

import SwiftUI

struct MonsterCard: View {
    let monster: Monster
    
    // Theme colors
    let deepCharcoal = Color(red: 23/255, green: 27/255, blue: 34/255)
    let slateCharcoal = Color(red: 37/255, green: 44/255, blue: 54/255)
    let mutedGold = Color(red: 197/255, green: 166/255, blue: 106/255)
    let sageTeal = Color(red: 128/255, green: 169/255, blue: 161/255)
    let warmIvory = Color(red: 229/255, green: 225/255, blue: 216/255)
    let mutedSilver = Color(red: 156/255, green: 165/255, blue: 177/255)
    
    var body: some View {
        VStack (spacing: 0) {
            Text(monster.name)
                .font(.system(size: 20))
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(mutedGold)
            Divider()
                .overlay(.gray)
            HStack {
                VStack (alignment: .leading) {
                    VStack (alignment: .leading) {
                        Text("\(monster.size.name) \(monster.type.name)".lowercased())
                        Text(monster.alignment)
                    }
                    .foregroundStyle(sageTeal)
                    .padding(.vertical, 5)
                    .italic()
                    
                    HStack {
                        Spacer()
                        VStack {
                            Text("CR")
                                .foregroundStyle(warmIvory)
                            Text("\(Int(monster.challengeRating))")
                                .foregroundStyle(mutedSilver)
                                .font(.system(size: 20))
                        }
                        Spacer()
                        VStack {
                            Text("HP")
                                .foregroundStyle(warmIvory)
                            Text("\(monster.hitPoints)")
                                .foregroundStyle(mutedSilver)
                                .font(.system(size: 20))
                        }
                        Spacer()
                        VStack {
                            Text("AC")
                                .foregroundStyle(warmIvory)
                            Text("\(monster.armorClass)")
                                .foregroundStyle(mutedSilver)
                                .font(.system(size: 20))
                        }
                        Spacer()
                    }
                }
                if let illustration = monster.illustration {
                    AsyncImage(url: URL(string: "https://api.open5e.com" + illustration.fileURL)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: 90, height: 90)
                            .border(.blue, width: 2)
                            .clipped()
                            .padding()
                    } placeholder: {
                        ProgressView()
                    }
                } else {
                    Image("\(monster.type.key)")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 90, height: 90)
                        .border(.blue, width: 2)
                        .clipped()
                        .padding()
                }
                
            }
        }
        .padding()
        .background(slateCharcoal)
        .padding(.horizontal)
    }
}

#Preview {
    MonsterCard(
        monster: Monster(
            key: "ancient-red-dragon",
            name: "Ancient Red Dragon",
            type: MonsterType(
                name: "Dragon",
                key: "dragon"
            ),
            size: MonsterSize(
                name: "Gargantuan",
                key: "gargantuan"
            ),
            challengeRating: 24,
            armorClass: 22,
            hitPoints: 546,
            alignment: "Chaotic Evil",
            illustration: nil
        )
    )
}
