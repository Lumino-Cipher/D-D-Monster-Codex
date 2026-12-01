//
//  Monster.swift
//  D&D Monster Codex
//
//  Created by Andrew Cameron.
//

import Foundation

struct Monster: Codable, Identifiable {
    let key: String
    let name: String
    let type: MonsterType
    let size: MonsterSize
    let challengeRating: Double
    let armorClass: Int
    let hitPoints: Int
    let alignment: String
    let illustration: Illustration?
    
    var id: String {
        key
    }
}

struct MonsterType: Codable {
    let name: String
    let key: String
}

struct MonsterSize: Codable {
    let name: String
    let key: String
}

struct Illustration: Codable {
    let name: String
    let fileUrl: String
}

struct MonsterResponse: Codable {
    let count: Int
    let next: String?
    let previous: String?
    let results: [Monster]
}
