//
//  MonsterTypePicker.swift
//  D&D Monster Codex
//
//  Created by Andrew Cameron.
//

import SwiftUI

struct MonsterTypePicker: View {
    @Binding var selectedMonsterType: String
    let monsterTypes: [String]
    
    var body: some View {
        Picker("Creature Type", selection: $selectedMonsterType) {
            ForEach(monsterTypes, id: \.self) { monsterType in
                Text(monsterType).tag(monsterType)
            }
        }
        .foregroundStyle(Color(red: 156/255, green: 165/255, blue: 177/255))
        .padding()
    }
}

#Preview {
    @Previewable @State var selectedMonsterType = ""
    let monsterTypes: [String] = [""]
    MonsterTypePicker(selectedMonsterType: $selectedMonsterType, monsterTypes: monsterTypes)
}
